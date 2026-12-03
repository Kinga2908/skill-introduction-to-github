%% Jitter, Shimmer i F0 - grupa kontrolna (norma) vs grupa badawcza (patologia)
%  Wymaga pliku jitt_shimm_f0.m w tym samym folderze (lub na ścieżce MATLAB-a).
%
%  GRUPA BADAWCZA - struktura jak w bazie z zajęć:
%     mowa_patologiczna_zajecia\  (może być dowolnie dużo podfolderów wyżej)
%        B1 - przewlekły przerostowy nieżyt ...\
%           02\  20140108_11_1.wav ... 20140108_14_3.wav
%           53\  ...
%        B2 - obrzęk fałdów głosowych\ ...
%        C - Nowotwor (Rak krtani)\ ...
%     nazwa pliku: <data>_<kod samogłoski>_<nr powtórzenia>.wav
%     kod: 11 = /a/, 12 = /e/, 13 = /i/, 14 = /u/
%
%  GRUPA KONTROLNA - jeden folder na osobę:
%     norma\
%        osoba01\  A1.wav ... U3.wav   (albo w formacie <data>_11_1.wav)
%        osoba02\  ...
clear; close all; clc;

%% ===== USTAWIENIA - wpisz swoje ścieżki =====
sciezka_patologia = 'C:\Users\pogod\Downloads\mowa_patologiczna_zajecia';
sciezka_norma     = 'C:\Users\pogod\Downloads\norma';

kody = containers.Map({'11','12','13','14'}, {'a','e','i','u'});   % kod -> samogłoska

%% ===== Wczytanie i obliczenia =====
grupy_def = {'patologia', sciezka_patologia; 'norma', sciezka_norma};
rek = {};
pominiete = {};
for g = 1:size(grupy_def,1)
    korzen = grupy_def{g,2};
    if ~isfolder(korzen)
        warning('Brak folderu: %s', korzen); continue;
    end
    d0 = dir(korzen); korzen = d0(1).folder;               % pełna ścieżka
    pliki = dir(fullfile(korzen, '**', '*.wav'));
    fprintf('%s: znaleziono %d plików\n', grupy_def{g,1}, numel(pliki));

    for i = 1:numel(pliki)
        wzgl   = erase(fullfile(pliki(i).folder, pliki(i).name), [korzen filesep]);
        czesci = strsplit(wzgl, filesep);     % {choroba, pacjent, plik} lub {osoba, plik}
        [~, nazwa] = fileparts(pliki(i).name);

        % --- samogłoska i numer powtórzenia z nazwy pliku ---
        t = regexp(nazwa, '_(\d{2})_(\d+)$', 'tokens', 'once');      % 20140108_11_1
        if ~isempty(t) && isKey(kody, t{1})
            samogl = kody(t{1}); nr = str2double(t{2});
        else
            % samogłoska tuż przed numerem na końcu nazwy:
            % A1, i2, a_1, SmolenPatrycja_aaa_1, Nazwisko-u-3, Ewa_iii 2
            t = regexp(nazwa, '([aeiuAEIU])+[_\s-]*(\d+)$', 'tokens', 'once');
            if isempty(t), pominiete{end+1} = wzgl; continue; end %#ok<SAGROW>
            samogl = lower(t{1}); nr = str2double(t{2});
        end

        % --- jednostka chorobowa i osoba z nazw folderów ---
        % ...\<choroba>\<osoba>\<plik>  - liczba folderów wyżej nie ma znaczenia
        osoba = czesci{end-1};
        if strcmp(grupy_def{g,1}, 'patologia') && numel(czesci) >= 3
            choroba = czesci{end-2};
            kod = strtrim(extractBefore([choroba ' - '], ' - '));   % "B3", "C"
        else
            choroba = 'norma'; kod = 'N';
        end
        % jeśli w folderze pacjenta są nagrania innej osoby (np. 22_11_1.wav w folderze 56),
        % numer pacjenta bierzemy z prefiksu nazwy pliku
        prefiks = regexp(nazwa, '^(\d{1,3})_\d{2}_\d+$', 'tokens', 'once');
        if ~isempty(prefiks) && str2double(prefiks{1}) ~= str2double(osoba)
            osoba = prefiks{1};
        end
        id = sprintf('%s_%s', kod, osoba);                           % unikalny identyfikator

        [x, fs] = audioread(fullfile(pliki(i).folder, pliki(i).name));
        [J, S, F0] = jitt_shimm_f0(x, fs);
        rek(end+1,:) = {grupy_def{g,1}, kod, choroba, id, samogl, nr, J, S, F0, wzgl}; %#ok<SAGROW>
    end
end
if ~isempty(pominiete)
    warning('Pominięto %d plików (nie rozpoznano nazwy):', numel(pominiete));
    disp(pominiete');
end

if isempty(rek)
    error('Nie wczytano żadnego pliku - sprawdź ścieżki sciezka_patologia i sciezka_norma na początku skryptu.');
end
W = cell2table(rek, 'VariableNames', ...
    {'Grupa','Kod','Choroba','Osoba','Samogloska','Nr','Jitt','Shimm','F0','Plik'});
W.Grupa      = categorical(W.Grupa, {'norma','patologia'});
W.Kod        = categorical(W.Kod);
W.Choroba    = string(W.Choroba);
W.Osoba      = string(W.Osoba);
W.Samogloska = categorical(W.Samogloska, {'a','e','i','u'});
W.Plik       = string(W.Plik);
W = sortrows(W, {'Grupa','Kod','Osoba','Samogloska','Nr'});
disp(W);

% kontrola kompletności: każda osoba powinna mieć 12 nagrań (4 samogłoski x 3)
lic = groupsummary(W, 'Osoba');
if any(lic.GroupCount ~= 12)
    warning('Osoby z liczbą nagrań różną od 12:'); disp(lic(lic.GroupCount ~= 12,:));
end
fprintf('Rekordów: %d, osób: %d, nieudanych obliczeń: %d\n', ...
    height(W), numel(unique(W.Osoba)), sum(isnan(W.Jitt)));

writetable(W, 'wyniki_jitt_shimm.xlsx');

%% ===== Statystyki =====
disp('--- grupa ---');
disp(groupsummary(W, 'Grupa', {'mean','std','median'}, {'Jitt','Shimm','F0'}));
disp('--- grupa x samogłoska ---');
disp(groupsummary(W, {'Grupa','Samogloska'}, {'mean','std'}, {'Jitt','Shimm','F0'}));
disp('--- jednostka chorobowa ---');
disp(groupsummary(W, 'Kod', {'mean','std'}, {'Jitt','Shimm','F0'}));

%% ===== Wykres 2D: Jitt-Shimm (norma vs patologia, kształt = samogłoska) =====
grupy = categories(W.Grupa);
kol   = [0 0.45 0.74; 0.85 0.33 0.10];
zn    = {'o','s','^','d'};
samg  = categories(W.Samogloska);

figure('Name','Jitt-Shimm'); hold on; grid on; box on;
h = gobjects(0); opis = {};
for g = numel(grupy):-1:1   % norma rysowana na wierzchu
    for s = 1:numel(samg)
        idx = W.Grupa == grupy{g} & W.Samogloska == samg{s};
        if ~any(idx), continue; end
        h(end+1) = scatter(W.Jitt(idx), W.Shimm(idx), 40, kol(g,:), zn{s}, ...
            'filled', 'MarkerFaceAlpha', 0.6); %#ok<SAGROW>
        opis{end+1} = sprintf('%s /%s/', grupy{g}, samg{s}); %#ok<SAGROW>
    end
end
xlabel('Jitt [%]'); ylabel('Shimm [%]'); title('Jitt - Shimm');
legend(h, opis, 'Location', 'bestoutside');

%% ===== Wykres 3D: Jitt-Shimm-F0 =====
figure('Name','Jitt-Shimm-F0'); hold on; grid on; box on;
h = gobjects(0); opis = {};
for g = numel(grupy):-1:1   % norma rysowana na wierzchu
    for s = 1:numel(samg)
        idx = W.Grupa == grupy{g} & W.Samogloska == samg{s};
        if ~any(idx), continue; end
        h(end+1) = scatter3(W.Jitt(idx), W.Shimm(idx), W.F0(idx), 40, kol(g,:), zn{s}, ...
            'filled', 'MarkerFaceAlpha', 0.6); %#ok<SAGROW>
        opis{end+1} = sprintf('%s /%s/', grupy{g}, samg{s}); %#ok<SAGROW>
    end
end
xlabel('Jitt [%]'); ylabel('Shimm [%]'); zlabel('F0 [Hz]');
title('Jitt - Shimm - F0'); view(45, 25);
legend(h, opis, 'Location', 'bestoutside');

%% ===== Wykres 2D wg jednostki chorobowej =====
kody_ch = categories(W.Kod);
kol2 = lines(numel(kody_ch));
figure('Name','Jitt-Shimm wg jednostki'); hold on; grid on; box on;
for k = 1:numel(kody_ch)
    idx = W.Kod == kody_ch{k};
    scatter(W.Jitt(idx), W.Shimm(idx), 40, kol2(k,:), 'filled', 'MarkerFaceAlpha', 0.6);
end
xlabel('Jitt [%]'); ylabel('Shimm [%]'); title('Jitt - Shimm wg jednostki chorobowej');
legend(kody_ch, 'Location', 'bestoutside');   % N = norma

%% ===== Wykresy pudełkowe =====
figure('Name','Boxploty');
param = {'Jitt','Shimm','F0'}; jedn = {'[%]','[%]','[Hz]'};
for p = 1:3
    subplot(1,3,p);
    boxchart(W.Samogloska, W.(param{p}), 'GroupByColor', W.Grupa);
    ylabel([param{p} ' ' jedn{p}]); grid on; title(param{p});
    if p == 3, legend('Location','best'); end
end

%% ===== Test Manna-Whitneya: norma vs patologia (Statistics Toolbox) =====
fprintf('\nnorma vs patologia (mediany, test Manna-Whitneya):\n');
for p = 1:3
    a = W.(param{p})(W.Grupa == 'norma');
    b = W.(param{p})(W.Grupa == 'patologia');
    if isempty(a) || isempty(b), continue; end
    try, pval = ranksum(a, b); catch, pval = NaN; end
    fprintf('  %-6s %8.2f vs %8.2f   p = %.4g\n', param{p}, ...
        median(a,'omitnan'), median(b,'omitnan'), pval);
end

%% ===== Porównanie na poziomie osób (1 średnia na osobę) =====
O = groupsummary(W, {'Grupa','Kod','Osoba'}, 'mean', {'Jitt','Shimm','F0'});
disp(O);
disp(groupsummary(O, 'Kod'));      % liczba osób w każdej jednostce
fprintf('\nnorma vs patologia - średnie na osobę (n = %d vs %d):\n', ...
    sum(O.Grupa=='norma'), sum(O.Grupa=='patologia'));
for p = {'Jitt','Shimm','F0'}
    a = O.(['mean_' p{1}])(O.Grupa=='norma');
    b = O.(['mean_' p{1}])(O.Grupa=='patologia');
    try, pval = ranksum(a,b); catch, pval = NaN; end
    fprintf('  %-6s mediana %7.2f vs %7.2f   p = %.4g\n', p{1}, ...
        median(a,'omitnan'), median(b,'omitnan'), pval);
end
