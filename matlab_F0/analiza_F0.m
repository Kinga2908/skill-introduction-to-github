%% Analiza tonu podstawowego F0 - sygnał akustyczny i EGG
%  Pliki: A1..A3, E1..E3, i1..i3, U1..U3 (.wav, stereo, 48 kHz)
%  kanał 1 = mikrofon (akustyczny), kanał 2 = elektroglottograf (EGG)
clear; close all; clc;

folder = '.';   % <- ścieżka do folderu moje_dźwięki
samogloski = {'A','E','i','U'};
nagrania   = 1:3;

%% (c) Projekt filtru dolnoprzepustowego FIR
fs_ref = 48000;        % częstotliwość próbkowania nagrań
fc     = 300;          % częstotliwość odcięcia [Hz] (> F0, < 2*F0 dla F0~200 Hz)
N      = 2000;         % rząd filtru (2001 współczynników)
b = fir1(N, fc/(fs_ref/2), 'low', hamming(N+1));

figure('Name','Charakterystyka filtru FIR');
[H,f] = freqz(b,1,2^16,fs_ref);
subplot(2,1,1); plot(f,20*log10(abs(H))); grid on; xlim([0 2000]);
xlabel('f [Hz]'); ylabel('|H| [dB]'); title(sprintf('FIR LP, N=%d, f_c=%d Hz',N,fc));
subplot(2,1,2); stem(b,'.'); grid on; title('Odpowiedź impulsowa');

%% (d)-(f) Filtracja i estymacja F0 metodą przejść przez zero
wyniki = table();
for s = 1:numel(samogloski)
    for k = nagrania
        plik = fullfile(folder, sprintf('%s%d.wav', samogloski{s}, k));
        if ~isfile(plik), warning('Brak pliku %s', plik); continue; end
        [x, fs] = audioread(plik);
        if fs ~= fs_ref
            b_ = fir1(N, fc/(fs/2), 'low', hamming(N+1));
        else
            b_ = b;
        end

        ak  = x(:,1);  egg = x(:,2);
        % (d) filtracja zerofazowa (brak opóźnienia)
        ak_f  = filtfilt(b_, 1, ak);
        egg_f = filtfilt(b_, 1, egg);

        F0_ak  = f0_zero_crossing(ak_f,  fs);
        F0_egg = f0_zero_crossing(egg_f, fs);

        wyniki = [wyniki; table(string(samogloski{s}), k, F0_ak, F0_egg, ...
            'VariableNames', {'Samogloska','Nr','F0_akust','F0_EGG'})]; %#ok<AGROW>

        % wykres przykładowego fragmentu (50 ms)
        if k == 1
            t  = (0:numel(ak)-1)/fs;
            i0 = round(numel(ak)/2); idx = i0:i0+round(0.05*fs);
            figure('Name',['Samogłoska /' lower(samogloski{s}) '/']);
            subplot(2,1,1); plot(t(idx),ak(idx),':',t(idx),ak_f(idx),'LineWidth',1.2);
            grid on; legend('oryginał','po filtracji'); title('Sygnał akustyczny');
            subplot(2,1,2); plot(t(idx),egg(idx),':',t(idx),egg_f(idx),'LineWidth',1.2);
            grid on; legend('oryginał','po filtracji'); title('Sygnał EGG'); xlabel('t [s]');
        end
    end
end

%% (g) Porównanie metod
wyniki.Roznica_Hz  = wyniki.F0_akust - wyniki.F0_EGG;
wyniki.Roznica_pct = 100*wyniki.Roznica_Hz ./ wyniki.F0_EGG;
disp(wyniki);

srednie = groupsummary(wyniki, 'Samogloska', 'mean', {'F0_akust','F0_EGG'});
disp(srednie);

F0_ak_all  = mean(wyniki.F0_akust, 'omitnan');
F0_egg_all = mean(wyniki.F0_EGG,   'omitnan');
fprintf('\nŚrednie F0 (akustyczne) = %.1f Hz\n', F0_ak_all);
fprintf('Średnie F0 (EGG)        = %.1f Hz\n', F0_egg_all);

figure('Name','Porównanie F0');
bar(categorical(srednie.Samogloska), [srednie.mean_F0_akust srednie.mean_F0_EGG]);
legend('akustyczna','EGG'); ylabel('F0 [Hz]'); grid on;
ylim([0.9 1.1]*mean([F0_ak_all F0_egg_all]));

%% (h) Klasyfikacja głosu wg Tab. 1
F0 = F0_egg_all; if isnan(F0), F0 = F0_ak_all; end
glosy  = {'bas','baryton','tenor','alt','mezzosopran','sopran'};
zakres = [80 320; 100 400; 120 480; 160 640; 200 800; 240 960];
pasuje = glosy(F0 >= zakres(:,1) & F0 <= zakres(:,2));
fprintf('F0 = %.1f Hz mieści się w zakresach: %s\n', F0, strjoin(pasuje, ', '));
% głos mówiony leży przy dolnej granicy zakresu -> wybieramy głos
% o najbliższej dolnej granicy (nie większej niż F0)
d = F0 - zakres(:,1); d(d < 0) = inf;
[~, iG] = min(d);
fprintf('Klasyfikacja mówcy: %s\n', glosy{iG});

%% ------------------------------------------------------------------------
function F0 = f0_zero_crossing(y, fs)
% Średnia F0 metodą przejść przez zero (zbocze narastające)
    n = numel(y);
    y = y(round(0.2*n):round(0.8*n));   % środkowa, stabilna część fonacji
    y = y - mean(y);
    if max(abs(y)) < 1e-4, F0 = NaN; return; end   % pusty kanał
    z = find(y(1:end-1) < 0 & y(2:end) >= 0);
    if numel(z) < 3, F0 = NaN; return; end
    % interpolacja liniowa położenia przejścia przez zero
    zf = z + (-y(z)) ./ (y(z+1) - y(z));
    Fi = fs ./ diff(zf);
    Fi = Fi(Fi > 60 & Fi < 1000);           % zakres fizjologiczny
    m  = median(Fi);
    Fi = Fi(abs(Fi - m) < 0.2*m);           % odrzucenie fałszywych przejść
    F0 = mean(Fi);
end
