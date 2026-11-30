%% Jitter, Shimmer i F0 - mowa prawidłowa vs patologiczna
%  Wymaga pliku jitt_shimm_f0.m w tym samym folderze.
%
%  Oczekiwana struktura folderów (nazwy osób dowolne):
%
%   baza\
%     norma\
%       osoba01\  A1.wav A2.wav A3.wav E1.wav ... U3.wav
%       osoba02\  ...
%     patologia\
%       osoba01\  ...
%
%  - grupa  = nazwa folderu pierwszego poziomu (norma / patologia)
%  - osoba  = nazwa folderu, w którym leży plik
%  - samogłoska i numer = z nazwy pliku (pierwsza litera a/e/i/u + cyfra),
%    np. A1.wav, a_1.wav, osoba3_u2.wav
clear; close all; clc;

baza = 'baza';                      % <- ścieżka do folderu z bazą nagrań

%% Wczytanie listy wszystkich plików (rekurencyjnie)
d0 = dir(baza); baza_abs = d0(1).folder;      % pełna ścieżka do bazy
pliki = dir(fullfile(baza, '**', '*.wav'));
fprintf('Znaleziono %d plików .wav\n', numel(pliki));

rek = cell(numel(pliki), 8);
pominiete = {};
for i = 1:numel(pliki)
    sciezka = fullfile(pliki(i).folder, pliki(i).name);
    wzgl = erase(sciezka, [baza_abs filesep]);   % ścieżka względna, np. norma\osoba01\A1.wav
    czesci = strsplit(wzgl, filesep);
    grupa = lower(czesci{1});
    [~, osoba] = fileparts(pliki(i).folder);
    [~, nazwa] = fileparts(pliki(i).name);

    tok = regexp(nazwa, '([aeiuAEIU])[^0-9]*(\d+)\s*$', 'tokens', 'once');
    if isempty(tok) || numel(czesci) < 2
        pominiete{end+1} = wzgl; %#ok<SAGROW>
        continue;
    end
    samogl = lower(tok{1});
    nr     = str2double(tok{2});

    [x, fs] = audioread(sciezka);
    [J, S, F0] = jitt_shimm_f0(x, fs);
    rek(i,:) = {string(grupa), string(osoba), string(samogl), nr, J, S, F0, string(wzgl)};
end
rek = rek(~cellfun(@isempty, rek(:,1)), :);
if ~isempty(pominiete)
    warning('Pominięto %d plików (nie rozpoznano nazwy):', numel(pominiete));
    disp(pominiete');
end

W = cell2table(rek, 'VariableNames', ...
    {'Grupa','Osoba','Samogloska','Nr','Jitt','Shimm','F0','Plik'});
W.Grupa      = categorical(W.Grupa);
W.Samogloska = categorical(W.Samogloska, {'a','e','i','u'});
W = sortrows(W, {'Grupa','Osoba','Samogloska','Nr'});
disp(W);
fprintf('Liczba rekordów: %d (nieudane obliczenia: %d)\n', height(W), sum(isnan(W.Jitt)));

writetable(W, 'wyniki_jitt_shimm.xlsx');          % pełne wyniki do Excela

%% Statystyki: grupa x samogłoska
stat = groupsummary(W, {'Grupa','Samogloska'}, {'mean','std'}, {'Jitt','Shimm','F0'});
disp(stat);
statG = groupsummary(W, 'Grupa', {'mean','std','median'}, {'Jitt','Shimm','F0'});
disp(statG);

%% Wykres 2D: Jitt - Shimm
grupy  = categories(W.Grupa);
kolory = lines(numel(grupy));
znaczniki = {'o','s','^','d'};          % a e i u
samg = categories(W.Samogloska);

figure('Name','Jitt-Shimm'); hold on; grid on; box on;
h = gobjects(0); opis = {};
for g = 1:numel(grupy)
    for s = 1:numel(samg)
        idx = W.Grupa == grupy{g} & W.Samogloska == samg{s};
        if ~any(idx), continue; end
        h(end+1) = scatter(W.Jitt(idx), W.Shimm(idx), 40, kolory(g,:), ...
            znaczniki{s}, 'filled', 'MarkerFaceAlpha', 0.6); %#ok<SAGROW>
        opis{end+1} = sprintf('%s /%s/', grupy{g}, samg{s}); %#ok<SAGROW>
    end
end
xlabel('Jitt [%]'); ylabel('Shimm [%]');
title('Parametry zaburzeń fonacji: Jitt - Shimm');
legend(h, opis, 'Location', 'bestoutside');

%% Wykres 3D: Jitt - Shimm - F0
figure('Name','Jitt-Shimm-F0'); hold on; grid on; box on;
h = gobjects(0); opis = {};
for g = 1:numel(grupy)
    for s = 1:numel(samg)
        idx = W.Grupa == grupy{g} & W.Samogloska == samg{s};
        if ~any(idx), continue; end
        h(end+1) = scatter3(W.Jitt(idx), W.Shimm(idx), W.F0(idx), 40, kolory(g,:), ...
            znaczniki{s}, 'filled', 'MarkerFaceAlpha', 0.6); %#ok<SAGROW>
        opis{end+1} = sprintf('%s /%s/', grupy{g}, samg{s}); %#ok<SAGROW>
    end
end
xlabel('Jitt [%]'); ylabel('Shimm [%]'); zlabel('F0 [Hz]');
title('Jitt - Shimm - F0'); view(45, 25);
legend(h, opis, 'Location', 'bestoutside');

%% Wykresy pudełkowe (pomocniczo do analizy)
figure('Name','Boxploty');
param = {'Jitt','Shimm','F0'}; jedn = {'[%]','[%]','[Hz]'};
for p = 1:3
    subplot(1,3,p);
    boxchart(W.Samogloska, W.(param{p}), 'GroupByColor', W.Grupa);
    ylabel([param{p} ' ' jedn{p}]); grid on; title(param{p});
    if p == 3, legend('Location','best'); end
end

%% Prosta ocena: test Manna-Whitneya norma vs patologia (Statistics Toolbox)
if numel(grupy) == 2
    fprintf('\nTest Manna-Whitneya (%s vs %s):\n', grupy{1}, grupy{2});
    for p = 1:3
        a = W.(param{p})(W.Grupa == grupy{1});
        b = W.(param{p})(W.Grupa == grupy{2});
        try
            pval = ranksum(a, b);
            fprintf('  %-6s mediana: %8.2f vs %8.2f   p = %.4g\n', ...
                param{p}, median(a,'omitnan'), median(b,'omitnan'), pval);
        catch
            fprintf('  %-6s mediana: %8.2f vs %8.2f\n', ...
                param{p}, median(a,'omitnan'), median(b,'omitnan'));
        end
    end
end
