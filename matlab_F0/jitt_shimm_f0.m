function [Jitt, Shimm, F0, info] = jitt_shimm_f0(x, fs)
%JITT_SHIMM_F0  Parametry Jitt [%], Shimm [%] i średnia F0 [Hz] sygnału akustycznego.
%
%   [Jitt, Shimm, F0] = jitt_shimm_f0(x, fs)
%   [Jitt, Shimm, F0, info] = jitt_shimm_f0(x, fs)
%
%   x  - sygnał akustyczny samogłoski o przedłużonej fonacji (jeśli stereo -> kanał 1)
%   fs - częstotliwość próbkowania [Hz]
%
%   Jitt  = (1/(N-1)) * sum|T(i) - T(i+1)|  /  ((1/N) * sum T(i))  * 100%
%   Shimm = (1/(N-1)) * sum|A(i) - A(i+1)|  /  ((1/N) * sum A(i))  * 100%
%   F0    = 1 / mean(T)
%   T(i) - długość i-tego okresu, A(i) - amplituda międzyszczytowa i-tego okresu.
%
%   Algorytm:
%   1. środkowa część nagrania (20-80%) - stabilna fonacja,
%   2. wstępne F0 z autokorelacji -> dobór częstotliwości odcięcia filtru,
%   3. filtr FIR LP fc = 1.5*F0 -> przejścia przez zero wyznaczają granice okresów,
%   4. w każdym okresie szukane jest maksimum sygnału (filtr LP 1500 Hz usuwa szum),
%      położenie maksimum doprecyzowane interpolacją paraboliczną,
%   5. T(i) = odstępy między kolejnymi maksimami, A(i) = max - min w okresie,
%   6. odrzucenie okresów odbiegających o >30% od mediany (błędne detekcje).

    x = x(:,1);
    x = x(:) - mean(x);
    n = numel(x);
    y = x(max(1,round(0.2*n)):round(0.8*n));
    y = y - mean(y);

    Jitt = NaN; Shimm = NaN; F0 = NaN; info = struct();
    if max(abs(y)) < 1e-4 || numel(y) < 0.2*fs
        return;                                   % pusty / za krótki sygnał
    end

    % --- 2. wstępne F0 (autokorelacja, zakres 60-500 Hz) ---
    seg  = y(1:min(end, round(0.5*fs)));
    r    = xcorr(seg, 'coeff');  r = r(numel(seg):end);
    lo   = round(fs/500); hi = round(fs/60);
    [~, k] = max(r(lo+1:hi+1));
    F0c  = fs/(lo + k - 1);

    % --- 3. filtr LP do wyznaczania granic okresów ---
    N1 = 2*round(fs/48);                          % rząd ~2000 dla 48 kHz
    b1 = fir1(N1, min(1.5*F0c, 0.45*fs)/(fs/2));
    yf = filtfilt(b1, 1, y);

    % --- 4. filtr LP 1500 Hz do detekcji maksimów ---
    N2 = 2*round(fs/480);                         % rząd ~200 dla 48 kHz
    b2 = fir1(N2, min(1500, 0.45*fs)/(fs/2));
    yl = filtfilt(b2, 1, y);

    z = find(yf(1:end-1) < 0 & yf(2:end) >= 0);   % przejścia przez zero (zbocze narastające)
    if numel(z) < 5, return; end

    P = zeros(numel(z)-1,1); A = P;
    for i = 1:numel(z)-1
        c = yl(z(i):z(i+1));
        [cmax, kk] = max(c);
        K = z(i) + kk - 1;
        d = 0;
        if K > 1 && K < numel(yl)
            den = yl(K-1) - 2*yl(K) + yl(K+1);
            if den ~= 0, d = 0.5*(yl(K-1) - yl(K+1))/den; end
        end
        P(i) = K + d;                             % położenie maksimum (próbki)
        A(i) = cmax - min(c);                     % amplituda międzyszczytowa
    end

    T = diff(P)/fs;
    A = A(1:end-1);
    m = median(T);
    ok = abs(T - m) < 0.3*m;
    T = T(ok); A = A(ok);
    if numel(T) < 5, return; end

    % --- 5. parametry ---
    Jitt  = mean(abs(diff(T))) / mean(T) * 100;
    Shimm = mean(abs(diff(A))) / mean(A) * 100;
    F0    = 1/mean(T);

    info.T = T; info.A = A; info.F0_wstepne = F0c; info.liczba_okresow = numel(T);
end
