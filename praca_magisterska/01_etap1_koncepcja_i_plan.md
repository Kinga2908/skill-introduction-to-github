# Praca magisterska – Etap 1: ocena koncepcji, plan pracy, protokół, literatura

> Dokument roboczy od promotora-asystenta. Wersja 1 (grudzień 2026).
> Konwencja: **[FAKT]** = twierdzenie oparte na literaturze (ze źródłem), **[PROPOZYCJA]** = moja rekomendacja metodologiczna, **[DO SPRAWDZENIA]** = rzecz, którą musisz potwierdzić u siebie (w sprzęcie, licencji albo regulaminie uczelni).

---

## 0. Najważniejsze wnioski na start (TL;DR)

1. **Temat jest dobry i wykonalny, ale tytuł trzeba poprawić.** Termin „model perceptualistyczny obrazu” nie funkcjonuje w literaturze. Recenzent zapyta o definicję, a Ty jej nie znajdziesz w żadnym źródle. Proponuję mówić o **strategii eksploracji wzrokowej sceny** (*visual exploration strategy / scanpath strategy*).
2. **Największe ryzyko metodologiczne to układ „przed–po” bez warunku kontrolnego.** W takim układzie zmęczenie miesza się z upływem czasu, znajomością sceny, nudą, porą dnia i spadkiem motywacji. Klasyfikator może rozpoznawać po prostu „drugi pomiar”, a nie zmęczenie. To trzeba rozwiązać już w projekcie badania (rozdz. 5).
3. **Normalizacja względem pomiaru bazowego, w obecnym brzmieniu, powoduje wyciek danych.** Jeśli próbki „przed” normalizujesz ich własną średnią, mają wartości ≈0 i klasyfikator rozpozna je trywialnie. Rozwiązanie: osobny blok kalibracyjny (rozdz. 7.3).
4. **Dwa z trzech wskaźników wymagają przedefiniowania:**
   - *IOR*: w swobodnym oglądaniu scen powroty wzroku zdarzają się **częściej**, niż wynikałoby z przypadku (*facilitation of return*). Odsetek powrotów nie mierzy więc IOR wprost. Lepsza nazwa to **wskaźnik refiksacji**, liczony względem rozkładu losowego.
   - *Global-to-Local*: lepiej oprzeć go na dobrze opisanym przejściu **ambient → focal** (amplitudy sakad i czasy fiksacji w czasie, współczynnik K) niż na paradygmacie Navona, który nie dotyczy ruchów oczu.
   - *Tunel uwagi*: wskaźnik centrum/peryferia jest silnie zaburzony przez znany **efekt centralny** (*central fixation bias*). Trzeba go liczyć względem warunku bazowego i tego samego obrazu oraz uzupełnić o miary rozproszenia spojrzenia.
5. **Klasyfikacja:** binarna (przed vs po), walidacja **leave-one-subject-out** z zagnieżdżonym strojeniem, test permutacyjny. Do tego model porównawczy (regresja logistyczna). Spodziewaj się realistycznych wyników AUC rzędu 0,6–0,75. Wyniki >0,9 przy N≈30 powinny wzbudzić podejrzenia, a nie radość.

---

## 1. Krytyczna ocena tematu i koncepcji

### 1.1 Co jest mocne

- **Interdyscyplinarność pasująca do inżynierii biomedycznej:** pomiar biosygnału (okulografia), przetwarzanie sygnału (detekcja fiksacji i sakad), model poznawczy, uczenie maszynowe.
- **Kontrolowana indukcja obciążenia (N-back)** to paradygmat dobrze opisany w neuroobrazowaniu [FAKT: Owen i in., 2005] i używany w badaniach zmęczenia psychicznego [FAKT: Hopstaken i in., 2015].
- **Wskaźniki interpretowalne psychologicznie** zamiast „czarnej skrzynki”, do tego SHAP. To dobry pomysł na pracę magisterską.
- **Normalizacja do profilu osobniczego** jest słuszna, bo zmienność międzyosobnicza w okulografii jest duża (sama idea jest dobra, problemem jest tylko implementacja, patrz 7.3).

### 1.2 Słabe punkty i ryzyka

| # | Problem | Dlaczego to ważne | Rozwiązanie (szczegóły dalej) |
|---|---|---|---|
| 1 | Termin „model perceptualistyczny” | Brak definicji w literaturze, ryzyko zarzutu nienaukowości | Zmiana tytułu (1.3) |
| 2 | Brak warunku kontrolnego | Zmęczenie = czas + powtórzenie + nuda + pora dnia | Sesja kontrolna (0-back) w układzie wewnątrzosobniczym (5.0) |
| 3 | Efekt uczenia się scen | Druga ekspozycja tej samej sceny zmienia skanowanie | Każda scena tylko raz, zestawy scen rotowane (5.B) |
| 4 | Wskaźnik IOR | W scenach dominuje *facilitation of return* [FAKT: Smith i Henderson, 2009; Wilming i in., 2013] | Wskaźnik refiksacji względem modelu losowego (6.2) |
| 5 | Wskaźnik tunelu | Efekt centralny [FAKT: Tatler, 2007]; literatura o tunelu dotyczy głównie detekcji peryferyjnej przy obciążeniu fowealnym [FAKT: Williams, 1985] | Wskaźnik względny + miary rozproszenia (6.1) |
| 6 | Global-to-Local na 5 fiksacjach | Pierwsze fiksacje są zdominowane przez krzyż fiksacyjny i efekt centralny; 5 fiksacji to ok. 1,5 s | Przejście ambient→focal + pokrycie siatki (6.3) |
| 7 | Etykiety „zmęczenia” | Pomiar przed/po to **warunek**, a nie zmierzony stopień zmęczenia | Etykieta = warunek, walidacja przez KSS, NASA-TLX i spadek wydajności w N-back (7.2) |
| 8 | Mała próba | N≈25–35 osób, ryzyko przeuczenia i zawyżonych wyników [FAKT: Vabalas i in., 2019] | LOSO, nested CV, permutacje, model bazowy (7.5) |
| 9 | Czy N-back w ogóle zmęczy? | Krótkie manipulacje „wyczerpaniem” często się nie replikują [FAKT: Hagger i in., 2016] | Odpowiednio długa indukcja (≥45–60 min) + kontrola manipulacji (5.D) |
| 10 | Zmęczenie a motywacja | Spadek wydajności po czasie może wynikać z wycofania zaangażowania [FAKT: Hopstaken i in., 2015; Kurzban i in., 2013] | Stały system nagród, pomiar motywacji/nudy w ankiecie, ostrożna interpretacja |

### 1.3 Propozycje tytułu [PROPOZYCJA]

1. **„Zmiany strategii eksploracji wzrokowej sceny naturalnej pod wpływem zmęczenia poznawczego – klasyfikacja na podstawie parametrów okulograficznych”** (rekomendowany)
2. „Okulograficzne wskaźniki zmęczenia poznawczego w zadaniu analizy sceny miejskiej: projekt i walidacja interpretowalnego klasyfikatora”
3. Jeśli promotor/wydział wymaga zachowania słowa „percepcja”: „Zmiana sposobu percepcji wzrokowej sceny w funkcji zmęczenia poznawczego indukowanego zadaniem N-back”.

**Ważne rozróżnienie terminologiczne, które warto zapisać w pracy:**
- *Wskaźnik operacyjny* to liczba policzona z danych (np. odsetek fiksacji w elipsie centralnej).
- *Konstrukt psychologiczny* to to, co według hipotezy ten wskaźnik odzwierciedla (np. zawężenie uwagi).
- *Zmęczenie poznawcze* to stan, który **indukujesz** (N-back) i **weryfikujesz** niezależnie (KSS, NASA-TLX, wydajność). Wskaźniki okulograficzne **nie są** miarą zmęczenia z definicji. Hipoteza mówi, że się z nim zmieniają.

---

## 2. Szczegółowy spis treści

Przy każdym podrozdziale: **Zawartość / Kluczowe pojęcia / Źródła / Waga dla eksperymentu / Czego unikać.** Numery źródeł [L#] odnoszą się do bazy literatury w rozdz. 6 tego dokumentu (sekcja „Baza literatury”).

Szacowana objętość pracy: 70–100 stron. Część teoretyczna nie powinna przekraczać ~35–40% objętości.

### Wstęp (2–3 s.)
- Motywacja: zmęczenie poznawcze w zawodach wymagających monitorowania sceny (kierowcy, operatorzy monitoringu, kontrolerzy ruchu, radiolodzy). Potrzeba nieinwazyjnych i bezkontaktowych wskaźników.
- Luka badawcza: większość prac o okulografii i zmęczeniu analizuje parametry „niskiego poziomu” (prędkość sakad, mrugnięcia, źrenica) [L24, L25, L26]. Mniej prac dotyczy **strategii przestrzenno-czasowej** oglądania sceny i jej interpretowalności.
- Cel i struktura pracy.
- **Unikaj:** długich ogólników o „cywilizacji zmęczenia” i statystyk wypadków bez źródeł.

### Rozdział 1. Uwaga wzrokowa i percepcja sceny naturalnej (10–12 s.)

**1.1 Fizjologiczne podstawy widzenia istotne dla okulografii**
- Zawartość: dołek środkowy i spadek ostrości w peryferii, dlaczego oko musi się poruszać, drogi wzrokowe (grzbietowa „gdzie/jak” i brzuszna „co”) w zakresie potrzebnym do zrozumienia trybów ambient/focal.
- Pojęcia: fowea, parafowea, peryferia, stopnie kąta widzenia (°), czynnik powiększenia korowego (tylko wzmianka).
- Źródła: Holmqvist i in. 2011 (książka), Henderson 2003 [L9].
- Waga: **średnia**. Potrzebne do zdefiniowania „centrum” i „peryferii” w stopniach oraz do rozmiaru AOI.
- Unikaj: szczegółowej anatomii siatkówki, fototransdukcji, budowy LGN.

**1.2 Mechanizmy uwagi wzrokowej**
- Zawartość: uwaga jawna i ukryta, oddolna (salientność) i odgórna (cel zadania), sieci uwagi.
- Pojęcia: mapa salientności, priorytet, *attentional set*.
- Źródła: Itti i Koch 2001 [L8], Torralba i in. 2006 [L11], Henderson 2003 [L9].
- Waga: **wysoka**. To uzasadnia, dlaczego zadanie (instrukcja) i treść sceny wpływają na ścieżkę wzroku.
- Unikaj: przeglądu wszystkich modeli komputerowych salientności.

**1.3 Percepcja scen naturalnych: gist, eksploracja i wpływ zadania**
- Zawartość: szybkie wydobycie „istoty” sceny (gist), sekwencja eksploracji, wpływ zadania na ścieżkę (Yarbus i jego współczesna weryfikacja).
- Źródła: Oliva i Torralba 2006 [L10], Castelhano i in. 2009 [L12], Greene i in. 2012 [L13], Tatler 2007 [L14].
- Waga: **bardzo wysoka**. To uzasadnia wybór zadania w Etapie B i istnienie efektu centralnego.

**1.4 Tryby przetwarzania ambient i focal (strategia „od ogółu do szczegółu”)**
- Zawartość: w czasie oglądania obrazu fiksacje się wydłużają, a sakady skracają. Interpretacja dwóch trybów przetwarzania. Paradygmat Navona (globalna precedencja) jako tło pojęciowe, z zastrzeżeniem, że dotyczy on rozpoznawania, a nie ruchów oczu.
- Źródła: Navon 1977 [L15], Unema i in. 2005 [L16], Pannasch i in. 2008 [L17], Krejtz i in. 2016 [L18].
- Waga: **bardzo wysoka** (podstawa H3).

**1.5 Inhibition of Return i powroty wzroku**
- Zawartość: klasyczny IOR w paradygmacie Posnera, IOR jako „ułatwiacz poszukiwań” (*foraging facilitator*), spór w literaturze o sceny naturalne (facilitation of return, saccadic momentum).
- Źródła: Klein 2000 [L19], Klein i MacInnes 1999 [L20], Hooge i in. 2005 [L21], Smith i Henderson 2009 [L22], Wilming i in. 2013 [L23].
- Waga: **bardzo wysoka** (podstawa H2). **Musisz uczciwie przedstawić spór.** To podniesie wartość pracy.
- Unikaj: szczegółowej neurofizjologii wzgórków czworaczych górnych (wystarczy akapit).

**1.6 Zawężenie pola uwagi („tunel uwagi”)**
- Zawartość: hipoteza Easterbrooka (zawężenie wykorzystywanych wskazówek pod wpływem pobudzenia), tunel wzrokowy przy obciążeniu fowealnym, zawężenie eksploracji przy obciążeniu umysłowym u kierowców.
- Źródła: Easterbrook 1959 [L27], Williams 1985 [L28], Recarte i Nunes 2003 [L29].
- Waga: **wysoka** (podstawa H1). Zaznacz, że większość dowodów dotyczy **obciążenia równoczesnego**, a nie zmęczenia następczego. Twoje badanie testuje to drugie, czyli przeniesienie hipotezy.

### Rozdział 2. Zmęczenie poznawcze i pamięć robocza (8–10 s.)

**2.1 Definicje i rozróżnienia** – zmęczenie poznawcze (psychiczne) a senność, nuda, obciążenie poznawcze (*workload*); zmęczenie jako stan a cecha. Źródła: Boksem i Tops 2008 [L30], Kok 2022 [L31].
**2.2 Modele teoretyczne** – modele zasobowe (Kahneman 1973, wzmianka) a modele kosztów i korzyści / alternatywnych kosztów [L32]; kontrowersja wokół *ego depletion* [L33]. Waga: **wysoka**. Pozwala uczciwie interpretować wyniki (spadek wydajności to nie zawsze „wyczerpanie zasobu”).
**2.3 Neurobiologiczne korelaty** – rola kory przedczołowej i przedniego zakrętu obręczy, dopaminy, zmiany w EEG (wzrost theta) [L34, L35, L36]. Waga: **średnia**. Wystarczą 2–3 strony; nie mierzysz EEG.
**2.4 Wpływ zmęczenia na uwagę wzrokową** – osłabienie selektywności i hamowania informacji nieistotnej [L35, L36]. Waga: **bardzo wysoka** (pomost do hipotez).
**2.5 Okulograficzne markery zmęczenia** – prędkość sakad, mikrosakady, czas fiksacji, mrugnięcia, źrenica [L24, L25, L26, L37, L38, L39]. Waga: **bardzo wysoka** (to Twoje „cechy uzupełniające” i kontekst dla klasyfikatora).
**2.6 Metody pomiaru zmęczenia** – subiektywne (KSS [L40], NASA-TLX [L41], VAS-F), behawioralne (wydajność w zadaniu w czasie), fizjologiczne.
- Unikaj: zmęczenia fizycznego, przewlekłego zmęczenia w chorobach (SM, CFS), zmęczenia mięśniowego. Najwyżej jedno zdanie.

### Rozdział 3. Zadanie N-back jako metoda indukcji obciążenia (4–5 s.)
- **3.1** Historia i mechanika (Kirchner 1958 [L42]); **3.2** procesy: aktualizacja, monitorowanie, rozpoznawanie, odpowiedzi „pułapki” (*lures*); **3.3** trafność zadania jako miary pamięci roboczej (Jaeggi i in. 2010 [L43]) i korelaty neuronalne [L44]; **3.4** N-back w protokołach indukcji zmęczenia [L37] i parametry (czas, poziom N, ISI); **3.5** miary wykonania: trafienia, fałszywe alarmy, d′, czas reakcji (RT), wariancja RT.
- Waga: **bardzo wysoka**. Na tej podstawie projektujesz grę.
- Unikaj: szerokiego przeglądu „treningu pamięci roboczej” (to inny problem badawczy).

### Rozdział 4. Okulografia w badaniach procesów poznawczych (8–10 s.)
- **4.1 Typy ruchów oczu:** fiksacje, sakady, mikrosakady, dryft, ruchy wodzące; „regresje” to pojęcie z badań nad czytaniem, w scenach mówimy o **powrotach/refiksacjach** [L45]. Uwaga: w literaturze nie ma zgody co do samej definicji fiksacji [L46]. Warto to przytoczyć.
- **4.2 Technologia:** okulografia wideo z odbiciem rogówkowym (PCCR), podczerwień, ciemna i jasna źrenica.
- **4.3 Jakość danych:** dokładność (*accuracy*), precyzja (*precision*, RMS-S2S, SD), utrata danych [L47]; wytyczne raportowania [L48].
- **4.4 Algorytmy detekcji zdarzeń:** I-VT, I-DT [L49], I2MC [L50]; filtr Tobii I-VT (Olsen 2012, dokument techniczny Tobii).
- **4.5 Tobii Pro Fusion:** parametry, kalibracja, walidacja, ograniczenia (rozdz. 4 tego dokumentu).
- **4.6 Miary okulograficzne:** czasowe, przestrzenne, sekwencyjne (ścieżki wzroku, porównywanie ścieżek [L51]), AOI.
- Unikaj: okulografii mobilnej i VR, czytania (poza definicją regresji), elektrookulografii (EOG), chyba że w jednym akapicie.

### Rozdział 5. Uczenie maszynowe w klasyfikacji stanów poznawczych (8–10 s.)
- **5.1** Przegląd prac: wykrywanie zmęczenia z danych okulograficznych [L38, L39] i ich typowe problemy walidacyjne.
- **5.2** Random Forest: drzewa decyzyjne, bagging, losowe podprzestrzenie cech, błąd OOB, ważność cech [L52].
- **5.3** Interpretowalność: wartości Shapleya, SHAP, TreeSHAP; ograniczenia przy skorelowanych cechach [L53, L54].
- **5.4** Walidacja przy małych próbach: walidacja z podziałem na osoby (*subject-wise*), zagnieżdżona walidacja krzyżowa, wyciek danych [L55, L56, L57, L58].
- Unikaj: deep learningu (CNN na mapach cieplnych). Możesz wspomnieć w „kierunkach dalszych badań”.

### Rozdział 6. Cel, problem badawczy i hipotezy (3–4 s.)
Patrz rozdz. 9 tego dokumentu.

### Rozdział 7. Metodologia (12–15 s.)
7.1 Uczestnicy (kryteria, analiza mocy/uzasadnienie N) · 7.2 Aparatura i środowisko · 7.3 Bodźce (sceny, bodźce N-back, ich standaryzacja) · 7.4 Projekt gry N-back · 7.5 Zadanie analizy sceny · 7.6 Procedura (tabela) · 7.7 Miary subiektywne · 7.8 Przetwarzanie danych okulograficznych · 7.9 Definicje wskaźników · 7.10 Analiza statystyczna · 7.11 Potok uczenia maszynowego · 7.12 Aspekty etyczne.

### Rozdział 8. Wyniki (12–15 s.)
8.1 Jakość danych i wykluczenia · 8.2 Kontrola manipulacji (KSS, NASA-TLX, wydajność N-back w czasie) · 8.3 Wskaźniki percepcyjne: H1–H3 (modele mieszane) · 8.4 Klasyfikacja: metryki, macierz pomyłek, ROC, test permutacyjny, porównanie z modelem bazowym · 8.5 SHAP: globalnie i indywidualnie · 8.6 Analizy dodatkowe (sesja kontrolna, test przeniesienia modelu).

### Rozdział 9. Dyskusja (6–8 s.)
Interpretacja względem literatury, zmęczenie a motywacja i nuda, ograniczenia (N, jedna populacja, zadanie laboratoryjne, scena statyczna), implikacje praktyczne, dalsze kierunki.

### Rozdział 10. Wnioski (1–2 s.)

### Załączniki
Formularz zgody, ankiety, instrukcje, specyfikacja gry, lista scen, kod (link do repozytorium), raporty jakości danych.

### Czy dodać inne zagadnienia? [PROPOZYCJA]
- **Tak, warto:** (a) krótki podrozdział o **efekcie centralnym** (to klucz do H1); (b) o **pupilometrii** jako markerze wysiłku [L59, L60], ale z zastrzeżeniem, że źrenica zależy od luminancji, więc sceny muszą być wyrównane jasnościowo; (c) o **rytmach okołodobowych i chronotypie** (Cazzoli i in. 2014 [L26] pokazują rozdzielne efekty pory dnia i czasu wykonywania zadania).
- **Nie warto:** EEG, fMRI w szczegółach, głębokie sieci neuronowe, modele salientności w szczegółach.

---

## 3. Kolejność pisania [PROPOZYCJA]

| Krok | Co | Kiedy (orientacyjnie) | Dlaczego w tej kolejności |
|---|---|---|---|
| 1 | Rozdz. 6 (cel, hipotezy) – wersja robocza | tydz. 1–2 | Wszystko inne z niego wynika |
| 2 | Rozdz. 7 (metodologia) – projekt protokołu + wniosek do komisji etycznej | tydz. 2–6 | Komisja etyczna to najdłuższa ścieżka krytyczna |
| 3 | Implementacja gry + pilotaż (3–5 osób) | tydz. 4–10 | Pilotaż weryfikuje czas indukcji i jakość danych |
| 4 | Rozdz. 4 (okulografia) | równolegle z implementacją | Wiedza potrzebna od razu przy kodowaniu |
| 5 | Rozdz. 3 (N-back) i 2 (zmęczenie) | tydz. 6–12 | |
| 6 | Badanie właściwe | tydz. 10–18 | |
| 7 | Rozdz. 1 (uwaga i percepcja) | w trakcie badań | |
| 8 | Rozdz. 5 (ML) + potok analizy na danych pilotażowych | tydz. 12–18 | Kod gotowy przed końcem zbierania danych |
| 9 | Rozdz. 8 (wyniki), 9 (dyskusja) | tydz. 18–24 | |
| 10 | Wstęp, wnioski, streszczenie | na końcu | |

**Kluczowa rada:** zapisz plan analizy (hipotezy, wskaźniki, kryteria wykluczeń, metryki) **przed** zebraniem danych, najlepiej jako prerejestrację na OSF (osf.io). To znacznie wzmacnia wiarygodność i chroni przed zarzutem „szukania wyników”.

---

## 4. Sprzęt: Tobii Pro Fusion – możliwości i ograniczenia

### 4.1 Parametry (wg dokumentacji producenta)
- **Częstotliwość próbkowania:** 30/60/120/250 Hz; **maksymalna zależy od wersji sprzętowej** [FAKT: strona produktu Tobii; broszura Pro Fusion]. → [DO SPRAWDZENIA] W Tobii Pro Eye Tracker Manager sprawdź, czy Twój egzemplarz ma tryb 250 Hz.
- **Dokładność:** 0,3° w warunkach optymalnych; **precyzja:** 0,04° RMS po filtracji Savitzky-Golay, ok. 0,2° RMS dla sygnału surowego [FAKT: specyfikacja Tobii]. W praktyce, u zróżnicowanych uczestników, spodziewaj się dokładności rzędu 0,5–1° (szacunek; zmierzysz to sama walidacją).
- **Opóźnienie:** <13 ms przy 250 Hz (wg materiałów producenta i dystrybutorów).
- **Head box i dystans roboczy:** [DO SPRAWDZENIA] w *Tobii Pro Fusion Product Description / User Manual*. Nie udało mi się zweryfikować dokładnych wymiarów, więc ich nie podaję.
- Fusion udostępnia też **otwartość oka i obrazy oka** przez SDK [FAKT: strona Tobii Pro SDK].

### 4.2 Oprogramowanie: co wymaga czego

| Narzędzie | Do czego | Licencja / uwagi |
|---|---|---|
| **Tobii Pro Eye Tracker Manager** | Konfiguracja, wybór częstotliwości, kalibracja, *display setup* (geometria ekranu) | Darmowy |
| **Tobii Pro SDK (`tobii_research`, Python)** | Strumień surowych danych gaze w czasie rzeczywistym do własnej aplikacji | Według Tobii darmowy do **użytku analitycznego** z eye-trackerami Pro (Fusion jest wymieniony jako kompatybilny). Użycie komercyjne lub medyczne wymaga osobnej licencji [FAKT: strona Tobii Pro SDK]. Wersja na PyPI 2.x ma pakiety dla Pythona 3.10. [DO SPRAWDZENIA] listę obsługiwanych wersji Pythona dla Twojego systemu |
| **Tobii Pro Lab** | Prezentacja bodźców, nagrywanie, AOI, metryki, eksport TSV | Wymaga **płatnej licencji** (Full lub Screen-Based edition). Pro Lab **nie uruchomi** interaktywnej gry napisanej w Pythonie jako bodźca. Można co najwyżej nagrywać ekran i synchronizować zdarzenia. [DO SPRAWDZENIA] jaką edycję i wersję masz i czy obejmuje eksport surowych danych |
| **PsychoPy + ioHub** | Budowa eksperymentu w Pythonie, wbudowana obsługa Tobii przez `tobii_research` | Darmowe, open source |
| **Titta** (Niehorster i in., 2020 [L61]) | Pełniejszy dostęp do Tobii Pro SDK z PsychoPy, gotowe ekrany kalibracji i walidacji | Darmowe; obsługuje eye-trackery zdalne wspierane przez Pro SDK |

**Rekomendacja [PROPOZYCJA]:** gra w **PsychoPy (Coder, nie Builder)** + **Titta** do kalibracji, walidacji i zapisu surowych danych 250 Hz. Analiza w całości w Pythonie. Pro Lab nie jest wtedy potrzebny. Jeśli go masz, użyj go najwyżej do kontroli wizualnej lub porównania z filtrem Tobii I-VT.

### 4.3 Ograniczenia techniczne, które musisz uwzględnić
- **Rozmiar AOI:** przy dokładności 0,5–1° obszary zainteresowania powinny mieć margines ≥1° (najlepiej 1,5°). Drobne obiekty w scenie miejskiej (np. tablica rejestracyjna) nie nadają się na AOI.
- **Geometria:** zapisz odległość od ekranu (np. 65 cm), rozmiar ekranu i rozdzielczość. Wszystkie progi licz w **stopniach kąta widzenia**, a nie w pikselach.
- **Okulary i soczewki** pogarszają jakość danych. Okulary progresywne lub dwuogniskowe to kryterium wykluczenia.
- **Synchronizacja:** stempel czasu z zegara eye-trackera (`system_time_stamp`) i znaczniki zdarzeń z gry w tej samej domenie czasowej (Titta/SDK to zapewniają).
- **Źrenica** zależy od luminancji. Porównuj ją tylko między obrazami o wyrównanej jasności albo nie używaj jej jako cechy głównej.

---

## 5. Protokół badawczy

### 5.0 Projekt badania – decyzja kluczowa

**Wariant rekomendowany: wewnątrzosobniczy, dwie sesje (warunek ZMĘCZENIE vs KONTROLA), w różne dni, o tej samej porze dnia, kolejność zrównoważona.**

- Sesja Z: pomiar bazowy scen → **2-back, ok. 50 min** → pomiar scen po.
- Sesja K: pomiar bazowy scen → **zadanie kontrolne o niskim obciążeniu, te same 50 min** (np. 0-back, czyli „naciśnij, gdy pojawi się obiekt X”, w tej samej grze i oprawie) → pomiar scen po.
- **Dlaczego:** efekt zmęczenia to *interakcja* Warunek × Czas. Zmiana tylko w sesji Z (a nie w K) to dowód, że chodzi o obciążenie poznawcze, a nie o upływ czasu, powtórzenie, nudę czy porę dnia.
- **Bonus dla ML:** klasyfikator wytrenowany na „przed vs po” w sesji Z powinien działać **słabo** na sesji K. Jeśli działa równie dobrze, to rozpoznaje upływ czasu, a nie zmęczenie. Taki test jest bardzo mocnym argumentem w pracy.

**Wariant minimalny (jeśli dwie sesje są niewykonalne):** jedna sesja z trzema pomiarami scen (przed, w połowie, po) i 2-back. Wtedy w ograniczeniach pracy musisz zaznaczyć, że zmęczenia nie da się oddzielić od czasu wykonywania zadania (*time-on-task*).

**Liczebność [PROPOZYCJA]:** cel **30 osób** z kompletem danych (rekrutuj 34–36, bo część wypadnie). Uzasadnienie: dla efektu wewnątrzosobniczego średniej wielkości (dz≈0,5), α=0,05 i mocy 0,80 potrzeba ok. 34 osób w teście t dla prób zależnych; dla dz≈0,6 ok. 24. Obliczenie zrób w G*Power albo `statsmodels` i opisz w pracy. Dla klasyfikacji nie ma prostej formuły, więc zastosuj walidację odporną na małe N (7.5).

---

### Etap A – trzy koncepcje gry N-back

Wspólne zasady naukowe dla wszystkich wariantów [PROPOZYCJA, oparta na L42–L44, L37]:
- Bodziec 500 ms, ISI 2000 ms (cykl 2,5 s), stałe tempo. Odpowiedź tylko na „cel” (*go*), jeden klawisz lub przycisk. Brak reakcji = „to nie cel”.
- Około 30% celów i ok. 10–15% **pułapek** (*lures*: powtórzenie na pozycji n−1 lub n+1). Pułapki zmuszają do aktualizacji pamięci, a nie tylko do oceny znajomości bodźca.
- **Bodźce:** zdjęcia obiektów z **BOSS** (Bank of Standardized Stimuli; Brodeur i in., 2010 [L62]), znormalizowane pod względem rozpoznawalności i nazywalności, na neutralnym tle, wyrównane luminancją. **Nie używaj fragmentów scen miejskich** z testu, bo zaburzyłoby to Etap B (efekt torowania i znajomości).
- Bodziec w centrum ekranu (to minimalizuje ruchy oczu w N-back, a eye-tracker może wtedy rejestrować np. mrugnięcia i źrenicę jako dodatkowy marker zmęczenia).
- Zapis per próba: `trial_id, block, n_level, stimulus_id, is_target, is_lure, response, rt_ms, outcome (hit/miss/FA/CR), timestamp_eyetracker`.
- Miary na blok: hit rate, FA rate, **d′**, mediana RT, **zmienność RT (SD, CV)**. Zmienność RT dobrze odzwierciedla wahania uwagi.

#### Koncepcja 1: „Dyspozytor miejski” (rekomendowana)
- **Fabuła:** uczestnik jest dyspozytorem w centrum logistycznym. Na taśmie (centralne okno) pojawiają się przesyłki. Każda ma ikonę-zdjęcie zawartości (obiekt z BOSS). Zadanie: „zatrzymaj przesyłkę, jeśli zawiera to samo, co przesyłka sprzed dwóch” (2-back).
- **Interfejs:** ciemnoszare, stonowane tło (niska luminancja, bez migotania). Na środku „okno skanera” 6°×6° z obiektem. U góry pasek postępu zmiany („Zmiana 3/6”). W prawym górnym rogu licznik punktów, **widoczny tylko w przerwach między blokami**, żeby nie przyciągał wzroku w trakcie.
- **Informacja zwrotna:** po próbie ramka okna przez 150 ms zmienia kolor (zielony = trafienie, czerwony = błąd lub pominięcie celu). W przerwach podsumowanie bloku („Trafność 84%, punkty: 1240”).
- **Punktacja:** stała przez całe badanie: +10 za trafienie, −10 za fałszywy alarm, −5 za pominięcie. **Nie zmieniaj nagród w trakcie**, bo zmiana nagród przywraca zaangażowanie i maskuje zmęczenie [FAKT: Hopstaken i in., 2015].
- **Struktura (sesja Z):** trening 1-back (2 min) → trening 2-back (3 min, do kryterium d′>1) → **6 bloków × 8 min 2-back** (ok. 190 prób w bloku), między blokami 20 s przerwy z KSS na ekranie (bez długiego odpoczynku). Łącznie ok. 50 min.
- **Sesja K:** identyczna oprawa, ten sam czas i te same bodźce, zadanie 0-back („zatrzymaj każdą przesyłkę z rowerem”).
- **Zalety:** spójność tematyczna ze sceną miejską, prostota (jeden klawisz), standaryzacja, łatwy odpowiednik kontrolny.

#### Koncepcja 2: „Kurator muzeum” (wariant adaptacyjny)
- Uczestnik katalogizuje eksponaty pojawiające się na cokole. Poziom N zmienia się adaptacyjnie co blok (staircase: trafność >85% → N+1; <65% → N−1), w zakresie 1–4.
- **Zaleta:** utrzymuje podobne *subiektywne* obciążenie u wszystkich.
- **Wada:** każdy uczestnik dostaje inną dawkę zadania, a wydajność przestaje być czystą miarą zmęczenia (bo zmienia się trudność). Komplikuje to analizę spadku wydajności w czasie.

#### Koncepcja 3: „Operator monitoringu” (dual N-back wzrokowo-przestrzenny)
- Na siatce 3×3 „monitorów” pojawiają się obiekty. Dwa niezależne strumienie: pozycja (lokalizacja) i obiekt (tożsamość), dwa klawisze.
- **Zaleta:** silniejsze obciążenie i atrakcyjność.
- **Wada:** wymusza ruchy oczu po ekranie, więc N-back sam w sobie trenuje strategię skanowania. Grozi to przeniesieniem nawyku skanowania siatki na Etap B, co jest zmienną zakłócającą. Wyższa trudność oznacza też większe ryzyko frustracji i rezygnacji.

#### Stały czy rosnący poziom N? (konsekwencje metodologiczne)

| | Stały 2-back | Stopniowo rosnący (1→2→3) | Adaptacyjny |
|---|---|---|---|
| Standaryzacja dawki | **Pełna** | Pełna (ta sama sekwencja dla wszystkich) | Brak |
| Interpretacja spadku wydajności | **Czysty efekt czasu/zmęczenia** | Mieszają się trudność i zmęczenie | Wydajność stała z założenia, zmęczenie widać w N lub RT |
| Ryzyko efektu sufitu/podłogi | Umiarkowane (2-back dla studentów: ok. 75–90%) | Podłoga przy 3-back u części osób | Niskie |
| Ryzyko zniechęcenia | Niskie | Wysokie przy 3-back | Średnie |
| **Rekomendacja** | **TAK (główny)** | Nie | Opcjonalnie w dyskusji |

**Rekomendacja: Koncepcja 1, stały 2-back.** Ewentualny kompromis: 1 krótki blok 3-back na końcu jako „wisienka” w grze. Nie rób tego jednak, jeśli nie zamierzasz go analizować, bo rozmywa protokół.

**Czy 50 min wystarczy?** Nie mamy jednej wartości granicznej. W literaturze stosuje się od ok. 30 min do ponad 2 h. W badaniu Hopstakena i in. (2015) N-back trwał ok. 2 godzin. **Pilotaż jest obowiązkowy:** sprawdź u 3–5 osób, czy KSS rośnie o ≥2 punkty, a d′ lub RT pogarsza się między pierwszym a ostatnim blokiem. Jeśli nie, wydłuż indukcję do 60–70 min.

---

### Etap B – zadanie analizy sceny miejskiej

**Analiza opcji:**

| Opcja | Plusy | Minusy | Decyzja |
|---|---|---|---|
| Swobodne oglądanie bez zadania | Najbardziej „naturalna” strategia | Niekontrolowana motywacja, możliwość „odpływania” po N-back | ✗ samodzielnie |
| Wyszukiwanie obiektu | Kontrola zaangażowania | Strategia zdominowana przez cel; IOR i tunel zależą od położenia celu | ✗ jako zadanie główne |
| Zapamiętywanie z pytaniem po scenie | **Zaangażowanie + względnie naturalna eksploracja + miara wykonania** | Lekka orientacja na szczegóły | **✓ rekomendowane** |
| Pytania o treść w trakcie | | Przerywa ścieżkę | ✗ |

**Rekomendowane zadanie [PROPOZYCJA]: „Świadek zdarzenia”** (spójne z grą: dyspozytor dostaje zdjęcia z miasta)
- Instrukcja: „Obejrzyj uważnie zdjęcie miejsca. Po nim padnie jedno pytanie o to, co było na zdjęciu.”
- Przebieg próby: krzyż fiksacyjny (ok. 1 s, **przesunięty losowo na jedną z 4 pozycji poza centrum**, żeby nie zawyżać efektu centralnego w pierwszych fiksacjach) → **scena 10 s** → pytanie TAK/NIE o obecność obiektu lub cechy (np. „Czy był czerwony samochód?”, 50% TAK) + skala pewności → 2 s przerwy.
- Pytanie jest **ogólne** i losowe dla różnych regionów sceny, więc uczestnik nie wie, „gdzie szukać”. To utrzymuje eksplorację bliską swobodnej.
- **Liczba scen:** 3 zestawy po 8 scen (A, B, C) na sesję, łącznie 24 sceny na sesję i 48 na całe badanie (osobne pule dla sesji Z i K). Każdy uczestnik widzi każdą scenę **tylko raz**. Przypisanie zestawów do pomiarów (kalibracja / przed / po) jest **zrównoważone** schematem kwadratu łacińskiego.
- **Standaryzacja scen:** jedna rozdzielczość, wyrównana średnia luminancja i kontrast RMS, podobna złożoność wizualna (np. *feature congestion* albo rozmiar pliku JPEG jako przybliżenie *clutter*), podobna liczba obiektów, brak tekstu do czytania (napisy przyciągają wzrok), brak twarzy na pierwszym planie, horyzont na podobnej wysokości. Źródło: własne zdjęcia (pełne prawa, kontrola) albo zbiory na licencji CC (sprawdź licencję!).
- **Przeciwdziałanie uczeniu się:** unikalne sceny + rotacja zestawów + 4 sceny treningowe (nieanalizowane) na początku każdej sesji.
- **Dlaczego 10 s:** pozwala zaobserwować przejście ambient → focal i zebrać 25–35 fiksacji (wystarczająco do refiksacji), a 24 sceny zajmują tylko ok. 6 min na pomiar.

---

### Etap C – harmonogram (sesja Z; sesja K identyczna poza zadaniem indukującym)

**Przed badaniem (dzień przed):** e-mail z prośbą: normalny sen, bez alkoholu 24 h, kofeina jak zwykle (ale nie więcej) i ta sama w obu dniach, bez makijażu oczu (tusz do rzęs zakłóca śledzenie źrenicy), lepiej soczewki niż okulary.

**Kryteria włączenia:** 19–35 lat; widzenie prawidłowe lub skorygowane soczewkami (ewentualnie okularami jednoogniskowymi); prawidłowe widzenie barw (Ishihara, skrócona wersja); dobrowolna zgoda.
**Kryteria wykluczenia:** padaczka lub wrażliwość na migotanie; choroby neurologiczne i psychiatryczne w trakcie leczenia; leki działające na OUN; zez, oczopląs, przebyte operacje oka (poza laserową korekcją wady, ewentualnie do decyzji); okulary progresywne; <6 h snu poprzedniej nocy (to kryterium *odroczenia*, nie wykluczenia); praca zmianowa w nocy w ostatnim tygodniu.

| # | Etap | Czas | Cel | Rejestrowane dane |
|---|---|---|---|---|
| 1 | Powitanie, informacja, zgoda (RODO) | 8 min | Etyka | Podpisana zgoda, kod uczestnika |
| 2 | Ankieta wstępna | 5 min | Zmienne kontrolne | Wiek, płeć, korekcja wzroku, sen (godziny, jakość), kofeina, chronotyp (rMEQ), doświadczenie z grami |
| 3 | KSS + VAS-F (t0) | 1 min | Stan wyjściowy | KSS 1–9 |
| 4 | Ustawienie: krzesło bez kółek, podpórka pod brodę (zalecana), 65 cm | 3 min | Jakość danych | Odległość, warunki |
| 5 | Kalibracja 9-punktowa + walidacja | 3–5 min | Jakość danych | Dokładność, precyzja (°) per oko |
| 6 | Sceny treningowe (4) | 1,5 min | Zapoznanie | – |
| 7 | **Blok kalibracyjny scen (8)** | 2,5 min | Profil bazowy do normalizacji | Gaze 250 Hz |
| 8 | **Pomiar PRZED (8 scen)** | 2,5 min | Próbki klasyfikacyjne „przed” | Gaze, odpowiedzi |
| 9 | Trening N-back | 5 min | Zrozumienie zadania | Trafność |
| 10 | Walidacja kontrolna (dryf) | 1 min | Jakość | Dokładność |
| 11 | **Indukcja: 6 × 8 min 2-back** (lub 0-back w sesji K) z krótkim KSS między blokami | ok. 50 min | Zmęczenie | Wydajność per próba, KSS ×5, mrugnięcia/źrenica |
| 12 | KSS + NASA-TLX (o zadaniu N-back) | 3 min | Kontrola manipulacji | KSS, TLX |
| 13 | Rekalibracja + walidacja | 3 min | Jakość danych po długim zadaniu | Dokładność, precyzja |
| 14 | **Pomiar PO (8 scen)** | 2,5 min | Próbki klasyfikacyjne „po” | Gaze, odpowiedzi |
| 15 | KSS (t-końcowe) + ankieta końcowa | 4 min | Kontrola | Motywacja, nuda, strategie, dyskomfort |
| 16 | Debriefing | 3 min | Etyka | – |
| | **Razem** | **ok. 100–105 min** | | |

**Uwagi:**
- **Między indukcją a pomiarem PO nie ma przerwy.** Zmęczenie po zadaniu szybko ustępuje, więc rekalibracja i KSS muszą trwać jak najkrócej (ok. 5 min łącznie).
- KSS w trakcie indukcji to jedno kliknięcie na skali na ekranie (ok. 10 s), a nie pełna przerwa.
- Sesja ok. 100 min to górna rozsądna granica. Dłużej grozi wyraźniejszym wycofaniem zaangażowania i rezygnacjami.
- Dwie sesje w odstępie 2–7 dni, o tej samej godzinie (±1 h), najlepiej w oknie 9:00–13:00 albo 14:00–17:00. Pora jest stała dla danego uczestnika. Raportuj ją i chronotyp.

**Skale subiektywne [PROPOZYCJA]:**
- **KSS** (Karolinska Sleepiness Scale [L40]): mierzy senność, nie zmęczenie, ale jest szybka i powtarzalna. Dlatego dodaj **VAS „zmęczenie psychiczne” 0–100** („Jak bardzo czujesz się zmęczona/y psychicznie?”).
- **NASA-TLX** [L41]: ocena obciążenia samym zadaniem N-back (6 podskal). Pokazuje, że 2-back był obciążający bardziej niż 0-back.
- Opcjonalnie VAS „motywacja” i „nuda” w ankiecie końcowej, żeby oddzielić zmęczenie od nudy.
- [DO SPRAWDZENIA] Używaj polskich wersji, a jeśli nie ma zwalidowanej, zaznacz tłumaczenie w ograniczeniach.

---

### Etap D – kontrola jakości

**1. Czy zmęczenie zostało wywołane? (kontrola manipulacji)** Kryteria definiujesz z góry:
- ΔKSS i ΔVAS-F (po − przed) większe w sesji Z niż K (model mieszany: Warunek × Czas).
- Spadek d′ i/lub wzrost mediany i zmienności RT między blokiem 1 a 6 w sesji Z.
- NASA-TLX(Z) > NASA-TLX(K).
- Analiza na poziomie osoby: oznacz „responderów” (np. ΔKSS ≥ 2). To można wykorzystać w analizie dodatkowej, ale **nie wykluczaj** na tej podstawie osób z analizy głównej, bo to byłoby wybieranie korzystnych danych.

**2. Sen, pora dnia, wcześniejsze obciążenie:** ankieta (sen, kofeina, obciążenie danego dnia, np. egzamin), odroczenie przy <6 h snu, stała pora w obu sesjach, chronotyp (rMEQ) jako zmienna kontrolna. Uzasadnienie: chronotyp i pora dnia wpływają na czas fiksacji niezależnie od czasu wykonywania zadania [FAKT: Cazzoli i in., 2014].

**3. Różnice indywidualne:** układ wewnątrzosobniczy, normalizacja do bloku kalibracyjnego, modele mieszane z efektem losowym uczestnika i sceny.

**4. Uczenie się:** unikalne sceny, rotacja zestawów, równoważenie kolejności sesji (połowa zaczyna od Z, połowa od K), trening N-back do kryterium przed indukcją. Kolejność sesji jako zmienna w modelu.

**5. Jakość kalibracji i utrata sygnału** [PROPOZYCJA, wartości progowe ustalone z góry i do raportu wg L48]:
- Walidacja: średnia dokładność ≤1,0° (najlepiej ≤0,7°), precyzja RMS-S2S ≤0,15°. Jeśli warunek nie jest spełniony, powtórz kalibrację (maks. 3 razy), a potem wyklucz sesję.
- **Próba (scena) jest ważna**, gdy ≥75% próbek ma poprawny sygnał co najmniej jednego oka, a najdłuższa luka (poza mrugnięciami) <500 ms.
- **Uczestnik jest ważny**, gdy w każdym bloku (kalibracja, przed, po) ma ≥6 z 8 ważnych scen, w obu sesjach.
- Dryf: walidacja po indukcji. Jeśli dokładność pogorszyła się o >0,5°, rekalibruj (to już jest w protokole).
- Raportuj: % utraty danych, dokładność i precyzję (średnia ± SD), liczbę wykluczonych prób i osób z powodami.

**6. Minimalna liczba próbek:** przy 250 Hz scena 10 s daje 2500 próbek. Próg 75% to ≥1875 próbek. Dla wskaźników opartych na fiksacjach dodaj wymóg ≥15 fiksacji na scenę (refiksacje mają sens dopiero przy kilkunastu fiksacjach).

**Powtarzalność:** skrypt eksperymentu w repozytorium Git (wersjonowanie), stałe ziarno losowania sekwencji, plik konfiguracyjny ze wszystkimi parametrami, dziennik badania (*lab log*) dla każdej sesji (godzina, oświetlenie, problemy), stałe oświetlenie (bez światła dziennego, zasłonięte okna, lux mierzony aplikacją lub luksomierzem), wyciszone powiadomienia.

---

## 6. Wskaźniki percepcji wzrokowej

**Wspólne przetwarzanie wstępne** [PROPOZYCJA]:
1. Surowe dane → współrzędne w stopniach kąta widzenia (z geometrii ekranu) → uśrednienie oczu (lub lepsze oko wg walidacji).
2. Interpolacja luk <75 ms, oznaczenie mrugnięć (luki 75–500 ms).
3. Detekcja fiksacji: **I-VT** (próg 30°/s, łączenie fiksacji bliższych niż 0,5° i 75 ms, odrzucenie fiksacji <60 ms, tj. parametry zbliżone do filtra Tobii I-VT) **oraz I2MC** [L50] jako analiza odporności. Wyniki nie powinny zależeć od algorytmu.
4. Odrzucenie pierwszej fiksacji (jeszcze na krzyżu fiksacyjnym).

### 6.1 Wskaźnik tunelu uwagi → **„Wskaźnik koncentracji centralnej i rozproszenia spojrzenia”**

- **Podstawy:** zawężenie wykorzystywanych wskazówek przy pobudzeniu [L27]; spadek detekcji peryferyjnej przy obciążeniu fowealnym [L28]; zmniejszenie zakresu eksploracji przy obciążeniu umysłowym u kierowców [L29]; osłabienie kontroli uwagi przy zmęczeniu [L35, L36].
- **Twoja definicja** (fiksacje centrum/peryferia) jest **poprawna co do idei, ale niewystarczająca**: (a) efekt centralny istnieje niezależnie od treści i zadania [L14]; (b) wynik zależy od kompozycji konkretnego zdjęcia; (c) iloraz jest niestabilny, gdy fiksacji w peryferii jest mało (dzielenie przez małe liczby).
- **Proponowana definicja (główna):**
  - Region centralny C = elipsa wokół środka obrazu o półosiach równych 1/3 szerokości i wysokości obrazu (zdefiniuj również w stopniach).
  - **CFP** (*central fixation proportion*) = Σ czas fiksacji w C / Σ czas wszystkich fiksacji (proporcja, a nie iloraz C/P, więc jest stabilna i ograniczona do [0,1]).
  - **Korekta na obraz:** CFP_rel = CFP(uczestnik, scena) − średnie CFP dla tej sceny w bloku przed u *innych* uczestników (liczone w zbiorze treningowym). Usuwa to wpływ kompozycji zdjęcia.
- **Miary uzupełniające (bardziej odporne):**
  - **Rozproszenie spojrzenia:** średnia odległość fiksacji od ich centroidu (°) lub pole otoczki wypukłej (*convex hull*).
  - **Średnia amplituda sakad** (°).
  - **Pokrycie przestrzenne:** odsetek komórek siatki 8×6 odwiedzonych przynajmniej raz.
- **Dane:** fiksacje (x, y, czas trwania), sakady (amplituda).
- **Problemy:** zależność od treści obrazu (rozwiązana korektą i wieloma scenami), przesunięty krzyż fiksacyjny (patrz 5.B), ujemna korelacja z amplitudą sakad (cechy skorelowane, co ma znaczenie dla SHAP).
- **Interpretacja:** wzrost CFP_rel i spadek rozproszenia **po** indukcji, większy niż w sesji K, jest *zgodny* z hipotezą zawężenia eksploracji. **Nie** dowodzi to „tunelu widzenia” w sensie percepcyjnym, bo nie mierzysz detekcji w peryferii. Zapisz to w pracy dokładnie tak.

### 6.2 Wskaźnik IOR → **„Wskaźnik refiksacji (powrotów wzroku)”**

- **Podstawy:** IOR to opóźnienie reakcji na miejsce niedawno uwagowo wskazane [L19]. Hipoteza „foraging facilitator”: IOR sprzyja eksploracji nowych miejsc [L20]. **W scenach naturalnych dane są sprzeczne:** powroty zdarzają się częściej niż przypadkowo [L21, L22, L23], a efekty czasowe IOR mogą wynikać z *saccadic momentum* [L23].
- **Dlaczego Twoja definicja wymaga zmiany:** „odsetek fiksacji powrotnych” mierzy **zachowanie powrotne**, a nie mechanizm IOR. Ponadto liczba powrotów rośnie automatycznie z liczbą fiksacji (dłuższa ekspozycja albo krótsze fiksacje to więcej szans na powrót), więc potrzebna jest normalizacja względem przypadku.
- **Proponowana definicja:**
  - Fiksacja *i* jest **refiksacją**, jeśli leży w promieniu r = 1,5° od dowolnej wcześniejszej fiksacji *j* takiej, że i − j ≥ 2 (pomijamy bezpośrednio poprzednią, bo bliskie fiksacje kolejne to korekty).
  - **RR** (*refixation rate*) = liczba refiksacji / (liczba fiksacji − 2).
  - **Normalizacja względem przypadku:** RR_chance = średnie RR z 1000 permutacji kolejności fiksacji w obrębie tej samej próby (zachowuje rozkład przestrzenny, niszczy sekwencję). **RRI = RR − RR_chance.** RRI > 0 oznacza więcej powrotów niż losowo, a RRI < 0 mniej (zgodne z IOR-podobnym hamowaniem).
  - Uzupełniająco: **opóźnienie powrotu** (mediana liczby fiksacji pomiędzy wizytami) i czas fiksacji poprzedzającej sakadę powrotną.
- **Dane:** sekwencja fiksacji z pozycjami i czasami.
- **Problemy:** wybór r (wrażliwość, więc analiza dla r = 1°, 1,5°, 2°); dokładność eye-trackera ok. 0,5–1° oznacza, że r < 1° nie ma sensu; zależność od długości ekspozycji (u Ciebie stała, 10 s).
- **Interpretacja:** hipoteza kierunkowa jest dyskusyjna. **Propozycja:** zmęczenie osłabia kontrolę wykonawczą i pamięć roboczą przestrzenną, więc gorzej pamiętasz, gdzie już patrzyłaś, i **częściej wracasz** (wzrost RRI). Hipoteza alternatywna: przy zawężeniu eksploracji powroty rosną, bo eksplorowany obszar jest mniejszy. Dlatego RRI trzeba interpretować **razem** z rozproszeniem (6.1). Jeśli RRI rośnie, a rozproszenie się nie zmienia, przemawia to za słabszą pamięcią miejsc.

### 6.3 Wskaźnik Global-to-Local → **„Wskaźnik dynamiki ambient–focal”**

- **Podstawy:** globalna precedencja w percepcji [L15]. W okulografii scen dobrze opisany jest przebieg czasowy: początkowe długie sakady i krótkie fiksacje (ambient, orientacja w układzie sceny), a potem krótkie sakady i dłuższe fiksacje (focal, analiza szczegółów) [L16, L17]. Współczynnik **K** [L18] ilościowo opisuje przewagę jednego z trybów.
- **Ocena Twojej definicji** („pokrycie AOI w pierwszych 5 fiksacjach”): idea jest sensowna (szybki przegląd całości), ale: (a) wymaga ręcznie wyznaczonych AOI, a ich liczba i wielkość zmieniają się między scenami; (b) 5 fiksacji to ok. 1,2–1,5 s, czyli bardzo mało danych i duży szum; (c) silny wpływ krzyża fiksacyjnego i efektu centralnego.
- **Proponowana definicja (2 cechy):**
  1. **Wczesne pokrycie (EC)**: liczba różnych komórek siatki 4×3 (komórka ok. 8–10°) odwiedzonych w pierwszych **2 s** sceny, podzielona przez 12. Siatka zamiast semantycznych AOI daje porównywalność między scenami. Wersja semantyczna (AOI = budynki / ulica / niebo / pojazdy / ludzie) może być analizą dodatkową.
  2. **Współczynnik K** [L18]: dla każdej fiksacji *i*: K_i = z(czas fiksacji_i) − z(amplituda sakady_{i+1}). Standaryzacja z używa średniej i SD **danego uczestnika z bloku kalibracyjnego**. Cechy: K_early (średnie K w 0–3 s) i K_late (7–10 s); **ΔK = K_late − K_early** (nachylenie przejścia ambient→focal).
- **Dane:** fiksacje (czas, pozycja, kolejność), sakady (amplituda), znaczniki czasu początku sceny.
- **Problemy:** K zależy od sposobu standaryzacji (opisz dokładnie); zmęczenie samo wydłuża fiksacje i spowalnia sakady [L24, L26], więc K może rosnąć „mechanicznie”. Dlatego analizuj także *zmianę w czasie* (ΔK), a nie tylko poziom.
- **Interpretacja (hipoteza):** po indukcji zmęczenia faza ambient jest krótsza i słabsza (niższe EC, wyższe K_early, mniejsza ΔK). Strategia przesuwa się wtedy w stronę od razu lokalnej analizy, a „przegląd całości” zostaje pominięty. To prawdziwa „zmiana sposobu percepcji obrazu”, którą możesz eksponować w tytule pracy.

### 6.4 Cechy uzupełniające (dla klasyfikatora, nie dla hipotez)
Średni i medianowy czas fiksacji, liczba fiksacji/s, **szczytowa prędkość sakad** (z korektą na amplitudę – relacja „main sequence”; jest to jeden z najlepiej udokumentowanych markerów czasu wykonywania zadania [L24, L25, L26, L39]), częstość i czas mrugnięć, ewentualnie średnica źrenicy (tylko przy wyrównanej luminancji) [L37, L59].

**Ważne:** w pracy pokaż dwa modele: (1) **tylko 3 wskaźniki percepcyjne** (pytanie: czy strategia percepcji niesie informację o zmęczeniu?) i (2) **wskaźniki + cechy uzupełniające** (pytanie: o ile cechy niskopoziomowe poprawiają klasyfikację?). SHAP dla modelu 2 pokaże, czy strategia percepcyjna ma znaczenie obok fizjologii okoruchowej. To bardzo ciekawy wynik niezależnie od kierunku.

---

## 7. Projekt części ML

### 7.1 Jednostka obserwacji
Jedna próba = jedna scena (10 s) jednego uczestnika. Na uczestnika i sesję: 8 scen „przed” + 8 „po” = 16 próbek (32 przy dwóch sesjach). Przy N=30 daje to 480 próbek w sesji Z. **Próbki tej samej osoby nie są niezależne**, co determinuje sposób walidacji.

Opcjonalnie: agregacja do poziomu bloku (średnia z 8 scen) daje mniej szumu, ale tylko 60 próbek. Zrób oba warianty i porównaj.

### 7.2 Etykiety [PROPOZYCJA]
- **Główna analiza: binarna**, PRZED (0) vs PO (1) w sesji Z. Etykieta oznacza *warunek eksperymentalny*, co uczciwie opisz jako „stan przed i po indukcji zmęczenia”, a nie „stopień zmęczenia”.
- **Test swoistości:** ten sam model zastosowany do PRZED vs PO w sesji K. Oczekiwane AUC ≈ 0,5. Alternatywnie klasyfikacja 4 warunków lub model na różnicach (Z_po − Z_przed) vs (K_po − K_przed).
- **Analiza dodatkowa: regresja** (Random Forest Regressor) przewidująca ΔKSS lub ΔVAS-F ze zmian wskaźników, na poziomie uczestnika (N=30, więc tylko eksploracyjnie).
- **Dlaczego nie 3 klasy** (np. niskie/średnie/wysokie): nie masz niezależnej, obiektywnej miary „stopnia” zmęczenia. Podział KSS na tercyle byłby arbitralny i mieszałby różnice międzyosobnicze z wewnątrzosobniczymi. Trójklasowość ma sens tylko w wariancie z pomiarem w połowie indukcji (przed / w połowie / po), i wtedy też jako warunek czasu, a nie „stopień”.

### 7.3 Normalizacja względem profilu bazowego – jak uniknąć wycieku
**Problem:** jeśli z(x) = (x − μ_przed) / σ_przed liczysz z tych samych scen „przed”, które potem klasyfikujesz, to próbki „przed” mają z definicji średnią 0. Klasyfikator uczy się wtedy „blisko 0 = przed”, co jest artefaktem.

**Rozwiązanie (wbudowane w protokół):** osobny **blok kalibracyjny** 8 scen przed pomiarem PRZED (krok 7 w tabeli). Statystyki μ i σ każdej cechy liczysz **wyłącznie** z bloku kalibracyjnego danej osoby. Następnie normalizujesz sceny PRZED i PO tej osoby. Bloki PRZED i PO są wtedy symetryczne względem normalizacji.
- Wariant prostszy: x_norm = x − mediana_kalibracja (różnica) lub x / mediana_kalibracja (iloraz, tylko dla cech dodatnich). Mediana jest bardziej odporna przy 8 próbach niż średnia i SD.
- Jest to zgodne z praktycznym scenariuszem użycia: „system kalibruje się na nowym użytkowniku w stanie wypoczętym, potem monitoruje”.
- **Korekta na scenę** (np. CFP_rel) licz z danych treningowych w obrębie fałdu walidacji, nigdy z osoby testowej.

### 7.4 Wektor cech
Na scenę: [CFP_rel, rozproszenie, pokrycie siatki, amplituda sakad, RRI, opóźnienie powrotu, EC, K_early, ΔK] (model percepcyjny, 9 cech) + [czas fiksacji, częstość fiksacji, prędkość szczytowa sakad (residuum main sequence), częstość mrugnięć, czas mrugnięć] (model pełny, 14 cech). Liczba cech jest mała w stosunku do próbek, co jest dobre przy małym N.

### 7.5 Walidacja (najważniejsze!)
1. **Leave-One-Subject-Out (LOSO)**: `sklearn.model_selection.LeaveOneGroupOut` z `groups = participant_id`. Wszystkie sceny osoby testowej są poza treningiem [L55, L56]. Uwaga: przy 30 osobach to 30 fałdów, co jest w porządku.
2. **Zagnieżdżone strojenie hiperparametrów** (wewnętrzna pętla `GroupKFold(5)` na zbiorze treningowym): siatka `n_estimators ∈ {300, 500}`, `max_depth ∈ {3, 5, None}`, `min_samples_leaf ∈ {2, 5, 10}`, `max_features ∈ {'sqrt', 0.5}`. Strojenie na całych danych zawyża wynik [L57, L58]. Mała siatka = mniejsze ryzyko przeuczenia selekcją modelu.
3. **Całe przetwarzanie wewnątrz pętli** (`Pipeline`): korekta na scenę, imputacja, ewentualna selekcja cech.
4. **Test permutacyjny** (`permutation_test_score` z grupami, 1000 permutacji etykiet *wewnątrz uczestnika*): daje p-value dla AUC względem poziomu przypadku.
5. **Modele porównawcze:** (a) klasyfikator większościowy / losowy (AUC 0,5); (b) **regresja logistyczna z regularyzacją L2**. Jeśli RF nie jest lepszy od regresji logistycznej, tak napisz, bo to też jest wynik.
6. **Raportowanie per uczestnik:** rozkład AUC/accuracy po 30 osobach (wykres pudełkowy), a nie tylko średnia. Pokazuje to, u ilu osób model działa.
7. **Przedziały ufności** metodą bootstrapu po uczestnikach.

**Czego nie robić:** losowego `train_test_split` na scenach; `StratifiedKFold` bez grup; normalizacji lub selekcji cech na całym zbiorze przed podziałem; raportowania najlepszego z wielu uruchomień.

### 7.6 Metryki
Accuracy (klasy zbalansowane 50/50, więc accuracy ma sens), precision, recall (czułość dla klasy „po”), F1, **ROC-AUC** (główna, bo niezależna od progu), macierz pomyłek sumowana po fałdach LOSO, krzywa ROC uśredniona po fałdach. Przy klasyfikacji próbek scen dodatkowo **głosowanie na poziomie bloku** (8 scen) jako wariant praktyczny.

### 7.7 SHAP
- `shap.TreeExplainer` na modelu z każdego fałdu → wartości SHAP dla próbek **testowych** tego fałdu → po złożeniu każda próbka ma wartość SHAP z modelu, który jej nie widział [L53, L54].
- **Globalnie:** wykres beeswarm, średnie |SHAP| per cecha, a także zsumowane per **grupa wskaźnika** (tunel / refiksacje / ambient-focal / niskopoziomowe). Grupowanie pomaga przy skorelowanych cechach.
- **Indywidualnie:** dla każdego uczestnika średnie |SHAP| per grupa → „dominujący wskaźnik” danej osoby. Następnie tabela częstości (u ilu osób dominuje który wskaźnik). To realizuje Twój pierwotny cel.
- **Ograniczenia, które musisz opisać:** SHAP wyjaśnia **model**, a nie przyczynowość w mózgu. Przy skorelowanych cechach wartość rozkłada się między nimi. Indywidualne profile przy 16 próbkach na osobę są niestabilne, więc sprawdź stabilność (np. czy dominujący wskaźnik jest ten sam w modelach z różnych ziaren losowych).
- Uzupełnij o **permutacyjną ważność cech** (`sklearn.inspection.permutation_importance`) na zbiorach testowych. Zgodność dwóch metod wzmacnia wniosek.

### 7.8 Analiza statystyczna hipotez (niezależna od ML)
Dla każdego wskaźnika model liniowy mieszany (`statsmodels` MixedLM lub `pymer4`/R `lme4`): `wskaźnik ~ Warunek * Czas + Kolejność_sesji + (1 | uczestnik) + (1 | scena)`. Hipoteza = istotna interakcja Warunek×Czas we wskazanym kierunku. Korekta na 3 porównania (Holm). Raportuj wielkości efektu. **ML i statystyka odpowiadają na różne pytania:** statystyka pyta, czy średnio jest różnica, a ML, czy da się ją wykryć u nowej osoby.

---

## 8. Plan implementacji

### 8.1 Technologie
- **Python 3.10** (zgodność z `tobii_research` 2.x, [DO SPRAWDZENIA] na komputerze laboratoryjnym), osobne środowisko `conda`.
- **Eksperyment:** PsychoPy (Coder) + `titta` (kalibracja/walidacja/zapis) lub ioHub. Grafikę gry przygotuj jako PNG (np. Inkscape/Figma), animacje proste (bez migotania).
- **Analiza:** NumPy, pandas, SciPy, `scikit-learn`, `shap`, `statsmodels`, matplotlib/seaborn; opcjonalnie `I2MC` (implementacja Python), `pingouin` (statystyka).
- **Format danych:** surowe dane gaze → **HDF5** (Titta zapisuje natywnie) lub **Parquet**; zdarzenia i odpowiedzi → **CSV**; metadane sesji → **JSON**; konfiguracja → **YAML**.
- **Wersjonowanie:** Git (to repozytorium lub nowe prywatne), dane surowe **poza** Gitem (dysk uczelniany, szyfrowany).

### 8.2 Architektura

```
[config.yaml] ──► [experiment/run_session.py]
                     ├─ ekran zgody/ID (kod uczestnika, sesja Z/K)
                     ├─ titta: kalibracja + walidacja ──► validation_*.json
                     ├─ scene_task.py (kalibr./przed/po) ─► events_scenes.csv
                     ├─ nback_game.py (6 bloków)        ─► events_nback.csv
                     ├─ questionnaires.py (KSS/VAS/TLX) ─► questionnaires.csv
                     └─ titta recorder (250 Hz, znaczniki) ─► gaze_raw.h5
                              │
                              ▼
[analysis/01_quality.py]   jakość, % utraty, wykluczenia  ─► quality_report.csv
[analysis/02_events.py]    stopnie kąta, I-VT / I2MC        ─► fixations.parquet, saccades.parquet
[analysis/03_features.py]  wskaźniki per scena               ─► features_trial.parquet
[analysis/04_stats.py]     kontrola manipulacji, LMM H1–H3   ─► tabele, wykresy
[analysis/05_ml.py]        LOSO + nested CV, RF vs LR, perm. ─► metrics.json, roc.png, cm.png
[analysis/06_shap.py]      SHAP globalny/indywidualny        ─► shap_*.png, dominant_index.csv
```

### 8.3 Struktura folderów

```
thesis-fatigue-eyetracking/
├── README.md
├── environment.yml
├── config/
│   ├── experiment.yaml        # czasy, liczba bloków, ISI, geometria ekranu
│   └── analysis.yaml          # progi I-VT, promień refiksacji, siatki, hiperparametry
├── stimuli/
│   ├── nback_objects/         # BOSS (licencja!), znormalizowane
│   ├── scenes/{setA,setB,...}/
│   └── scenes_metadata.csv    # luminancja, kontrast, clutter
├── experiment/
│   ├── run_session.py
│   ├── nback_game.py
│   ├── scene_task.py
│   ├── questionnaires.py
│   └── assets/ (grafiki UI)
├── data/                      # NIE w Git (.gitignore)
│   ├── raw/P001/S_Z/{gaze_raw.h5, events_*.csv, validation.json, session.json}
│   ├── interim/
│   └── processed/
├── analysis/ (01_… – 06_…, src/ z funkcjami)
├── notebooks/ (eksploracja, pilotaż)
├── results/{figures,tables}/
├── docs/ (protokół, prerejestracja, dziennik badania)
└── tests/ (testy jednostkowe funkcji wskaźników na danych syntetycznych!)
```

**Ważne:** napisz testy wskaźników na **sztucznych ścieżkach** (np. ścieżka z dokładnie 3 powrotami powinna dać RR = 3/(n−2)). To ułatwi obronę: „skąd wiesz, że Twój kod liczy poprawnie?”.

---

## 9. Problem, cele, hipotezy

- **Problem badawczy:** Czy i w jaki sposób zmęczenie poznawcze wywołane długotrwałym obciążeniem pamięci roboczej zmienia przestrzenno-czasową strategię eksploracji wzrokowej złożonej sceny naturalnej oraz czy zmiany te pozwalają wykryć stan zmęczenia u nowej osoby?
- **Cel główny:** Opracowanie i walidacja interpretowalnego algorytmu klasyfikacji stanu przed/po indukcji zmęczenia poznawczego na podstawie wskaźników strategii eksploracji wzrokowej znormalizowanych do profilu osobniczego.
- **Cele szczegółowe:** (1) zaprojektowanie i walidacja (kontrola manipulacji) gry 2-back indukującej zmęczenie; (2) operacjonalizacja trzech wskaźników percepcyjnych; (3) ocena zmian wskaźników (Warunek × Czas); (4) budowa i rzetelna walidacja klasyfikatora RF; (5) analiza wkładu wskaźników (SHAP) na poziomie grupy i jednostki.
- **Pytania badawcze:** PB1: Czy zadanie 2-back (vs 0-back) wywołuje subiektywne i behawioralne oznaki zmęczenia? PB2–PB4: Czy po indukcji zmienia się koncentracja centralna / refiksacje / dynamika ambient–focal? PB5: Czy klasyfikator rozróżnia stan przed i po indukcji lepiej niż przypadek, dla osób spoza zbioru uczącego? PB6: Który wskaźnik ma największy wkład, i czy jest to wspólne dla wszystkich osób?
- **Hipoteza główna (HG):** Zmęczenie poznawcze indukowane zadaniem 2-back zmienia strategię eksploracji sceny w kierunku zawężonej, mniej systematycznej, lokalnej analizy. Zmiana ta jest większa niż po zadaniu kontrolnym o niskim obciążeniu.
- **H1 (koncentracja centralna):** Po indukcji zmęczenia CFP_rel wzrośnie, a rozproszenie spojrzenia i średnia amplituda sakad zmaleją, w większym stopniu niż w warunku kontrolnym. *Uzasadnienie:* L27–L29 (zawężenie przy obciążeniu), L35–L36 (osłabienie kontroli uwagi przy zmęczeniu), L24/L26 (spowolnienie sakad przy czasie wykonywania zadania).
- **H2 (refiksacje):** Po indukcji zmęczenia RRI wzrośnie. *Uzasadnienie:* osłabienie pamięci roboczej i kontroli wykonawczej utrudnia śledzenie odwiedzonych miejsc [L30, L35]. Hipoteza ma charakter **eksploracyjny-kierunkowy**, bo literatura o IOR w scenach jest niejednoznaczna [L21–L23]. Napisz to wprost.
- **H3 (ambient–focal):** Po indukcji zmęczenia wczesne pokrycie sceny (EC) zmaleje, a przejście ambient→focal będzie słabsze (mniejsza ΔK, wyższe K_early). *Uzasadnienie:* L15–L18; faza ambient wymaga planowania długich sakad i integracji układu sceny, czyli procesów wymagających kontroli.
- **H4 (klasyfikator):** RF na znormalizowanych wskaźnikach osiągnie ROC-AUC istotnie wyższe od 0,5 (test permutacyjny, p<0,05) w walidacji LOSO dla sesji Z, a w sesji K nie będzie istotnie różny od 0,5. *Uzasadnienie:* prace o wykrywaniu zmęczenia z ruchów oczu [L38, L39], z zastrzeżeniem, że wiele z nich stosowało walidację zawyżającą wyniki [L55, L57].

**Czy wskaźniki pozwalają badać „zmianę modelu percepcji obrazu”?** Częściowo. Mierzą one **zachowanie okoruchowe** (gdzie i w jakiej kolejności patrzysz), a nie bezpośrednio reprezentację sceny w umyśle. Aby zbliżyć się do „percepcji”, Etap B zawiera pytanie o treść sceny: trafność i pewność odpowiedzi to behawioralna miara tego, co uczestnik *zakodował*. Pozwala to sprawdzić, czy zmiana strategii idzie w parze z gorszą pamięcią szczegółów peryferyjnych (warto zróżnicować pytania na dotyczące centrum i peryferii sceny!). To mocno wzmacnia pracę.

---

## 10. Etyka i organizacja

**Dokumenty do przygotowania przed badaniem:**
1. **Wniosek do uczelnianej komisji etyki badań naukowych** [DO SPRAWDZENIA]: na wielu polskich uczelniach badania nieinwazyjne z udziałem ludzi wymagają opinii komisji etyki (nie zawsze komisji bioetycznej, która dotyczy eksperymentów medycznych). Zapytaj promotora i sprawdź regulamin wydziału.
2. **Protokół badania** (wersja do załącznika).
3. **Informacja dla uczestnika:** cel (bez ujawniania hipotez, które mogłyby wpłynąć na zachowanie, ale bez wprowadzania w błąd: „badamy, jak wysiłek umysłowy wpływa na oglądanie obrazów”), przebieg, czas, ryzyko (zmęczenie, możliwy dyskomfort oczu), korzyści, dobrowolność, prawo do wycofania się **bez podania przyczyny i bez konsekwencji**.
4. **Formularz świadomej zgody** + osobna **klauzula informacyjna RODO** (art. 13): administrator danych (uczelnia), inspektor ochrony danych, cel i podstawa prawna przetwarzania, okres przechowywania, prawa uczestnika. Dane o zdrowiu (kryteria wykluczenia) to kategoria szczególna (art. 9), więc potrzebna jest wyraźna zgoda i minimalizacja zbieranych danych (pytaj tylko o to, co jest niezbędne, w formie TAK/NIE).
5. **Plan zarządzania danymi:** pseudonimizacja (kod P001…), **lista kodów oddzielnie** od danych, zaszyfrowana, dostępna tylko dla Ciebie i promotora; dane na nośniku uczelnianym, nie w prywatnej chmurze; okres przechowywania (np. 5 lat lub zgodnie z regulaminem); udostępnianie w repozytorium tylko danych zanonimizowanych i tylko za zgodą (dodaj w formularzu opcjonalną zgodę na otwarte udostępnienie).
6. **Ankiety** (wstępna, końcowa), **instrukcje** (stały, odczytywany lub wyświetlany tekst, bez improwizacji), **dziennik badania**.
7. **Procedura bezpieczeństwa:** przerwanie przy złym samopoczuciu, brak bodźców migających (ryzyko padaczki fotogennej), IR eye-trackera zgodne z normami bezpieczeństwa optycznego (podaj normę wg instrukcji Tobii) [DO SPRAWDZENIA].
8. Ewentualnie **nagroda za udział** (np. symboliczna) – zaznacz w wniosku, nie może być uzależniona od wyniku w grze w sposób przymuszający do kontynuacji.

**Debriefing:** po badaniu wyjaśnij cel (indukcja zmęczenia, porównanie warunków), podziękuj, podaj kontakt.

---

## 11. Baza literatury (wersja 1)

**Status weryfikacji:**
- ✅ = istnienie, autorzy, rok i DOI **potwierdzone wyszukiwaniem w tej sesji** (rekordy wydawcy, PubMed/PMC, repozytoria).
- ☑️ = publikacja klasyczna podana z mojej wiedzy, bardzo wysoka pewność, **nie sprawdzona wyszukiwaniem w tej sesji**. **Kliknij DOI przed zacytowaniem.** Bezpośredni dostęp do Crossref/PubMed był w moim środowisku zablokowany, więc część sprawdziłam pośrednio.
- Link https://doi.org/[DOI] prowadzi zawsze do oficjalnej strony wydawcy.

**Uwaga:** streszczenia poniżej to moje syntetyczne opisy na podstawie abstraktów i literatury. Przed cytowaniem konkretnej liczby lub wyniku **przeczytaj oryginał**.

### A. Publikacje fundamentalne (klasyczne i teoretyczne)

| # | Pełny opis | DOI / link | Status | Streszczenie | Rozdział / zastosowanie |
|---|---|---|---|---|---|
| L8 | Itti, L., Koch, C. (2001). Computational modelling of visual attention. *Nature Reviews Neuroscience*, 2(3), 194–203. | [10.1038/35058500](https://doi.org/10.1038/35058500) | ☑️ | Przegląd modeli salientności i uwagi oddolnej. | R1.2 – uwaga oddolna |
| L9 | Henderson, J. M. (2003). Human gaze control during real-world scene perception. *Trends in Cognitive Sciences*, 7(11), 498–504. | [10.1016/j.tics.2003.09.006](https://doi.org/10.1016/j.tics.2003.09.006) | ☑️ | Kontrola spojrzenia w scenach: rola wiedzy, zadania i salientności. | R1.2–1.3 |
| L10 | Oliva, A., Torralba, A. (2006). Building the gist of a scene: the role of global image features in recognition. *Progress in Brain Research*, 155, 23–36. | [10.1016/S0079-6123(06)55002-2](https://doi.org/10.1016/S0079-6123(06)55002-2) | ☑️ | Szybkie rozpoznanie istoty sceny na podstawie cech globalnych. | R1.3–1.4 (podstawa „global first”) |
| L11 | Torralba, A., Oliva, A., Castelhano, M. S., Henderson, J. M. (2006). Contextual guidance of eye movements and attention in real-world scenes. *Psychological Review*, 113(4), 766–786. | [10.1037/0033-295X.113.4.766](https://doi.org/10.1037/0033-295X.113.4.766) | ☑️ | Model łączący salientność i kontekst sceny w przewidywaniu fiksacji. | R1.2 |
| L14 | Tatler, B. W. (2007). The central fixation bias in scene viewing. *Journal of Vision*, 7(14):4. | [10.1167/7.14.4](https://doi.org/10.1167/7.14.4) | ✅ (istnienie i treść potwierdzone pośrednio przez prace cytujące; DOI z mojej wiedzy) | Tendencja do fiksowania środka obrazu jest w dużej mierze niezależna od treści i zadania. | **R1.3, 6.1 – kluczowe dla H1** |
| L15 | Navon, D. (1977). Forest before trees: The precedence of global features in visual perception. *Cognitive Psychology*, 9(3), 353–383. | [10.1016/0010-0285(77)90012-3](https://doi.org/10.1016/0010-0285(77)90012-3) | ✅ | Globalna precedencja: cechy globalne przetwarzane szybciej niż lokalne (figury Navona). | R1.4 – tło pojęciowe H3 |
| L19 | Klein, R. M. (2000). Inhibition of return. *Trends in Cognitive Sciences*, 4(4), 138–147. | [10.1016/S1364-6613(00)01452-2](https://doi.org/10.1016/S1364-6613(00)01452-2) | ✅ | Klasyczny przegląd zjawiska IOR, mechanizmów i funkcji. | R1.5 – definicja IOR |
| L20 | Klein, R. M., MacInnes, W. J. (1999). Inhibition of return is a foraging facilitator in visual search. *Psychological Science*, 10(4), 346–352. | [10.1111/1467-9280.00166](https://doi.org/10.1111/1467-9280.00166) | ☑️ | IOR wspiera przeszukiwanie, kierując wzrok ku nowym miejscom. | R1.5 – hipoteza foraging |
| L27 | Easterbrook, J. A. (1959). The effect of emotion on cue utilization and the organization of behavior. *Psychological Review*, 66(3), 183–201. | [10.1037/h0047707](https://doi.org/10.1037/h0047707) | ☑️ | Pobudzenie zawęża zakres wykorzystywanych wskazówek. | R1.6 – geneza „tunelu” |
| L28 | Williams, L. J. (1985). Tunnel vision induced by a foveal load manipulation. *Human Factors*, 27(2), 221–227. | [10.1177/001872088502700209](https://doi.org/10.1177/001872088502700209) | ✅ (rekord bibliograficzny potwierdzony; DOI z mojej wiedzy) | Wyższe obciążenie zadaniem fowealnym pogarsza detekcję peryferyjną, silniej wraz z ekscentrycznością. | R1.6 – H1 |
| L30 | Boksem, M. A. S., Tops, M. (2008). Mental fatigue: Costs and benefits. *Brain Research Reviews*, 59(1), 125–139. | [10.1016/j.brainresrev.2008.07.001](https://doi.org/10.1016/j.brainresrev.2008.07.001) | ☑️ | Zmęczenie jako sygnał bilansu kosztów i korzyści dalszego wysiłku. | R2.1–2.2 |
| L32 | Kurzban, R., Duckworth, A., Kable, J. W., Myers, J. (2013). An opportunity cost model of subjective effort and task performance. *Behavioral and Brain Sciences*, 36(6), 661–679. | [10.1017/S0140525X12003196](https://doi.org/10.1017/S0140525X12003196) | ☑️ | Odczucie wysiłku i zmęczenia jako sygnał kosztu alternatywnego, a nie wyczerpania zasobu. | R2.2, Dyskusja |
| L40 | Åkerstedt, T., Gillberg, M. (1990). Subjective and objective sleepiness in the active individual. *International Journal of Neuroscience*, 52(1–2), 29–37. | [10.3109/00207459008994241](https://doi.org/10.3109/00207459008994241) | ☑️ | Walidacja Karolinska Sleepiness Scale. | R2.6, Metodologia |
| L41 | Hart, S. G., Staveland, L. E. (1988). Development of NASA-TLX: Results of empirical and theoretical research. *Advances in Psychology*, 52, 139–183. | [10.1016/S0166-4115(08)62386-9](https://doi.org/10.1016/S0166-4115(08)62386-9) | ☑️ | Konstrukcja kwestionariusza obciążenia zadaniem NASA-TLX. | R2.6, Metodologia |
| L42 | Kirchner, W. K. (1958). Age differences in short-term retention of rapidly changing information. *Journal of Experimental Psychology*, 55(4), 352–358. | [10.1037/h0043688](https://doi.org/10.1037/h0043688) | ☑️ | Pierwotny opis paradygmatu N-back. | R3.1 |
| L49 | Salvucci, D. D., Goldberg, J. H. (2000). Identifying fixations and saccades in eye-tracking protocols. *Proc. ETRA 2000*, 71–78. | [10.1145/355017.355028](https://doi.org/10.1145/355017.355028) | ☑️ | Taksonomia algorytmów detekcji fiksacji (I-VT, I-DT i in.). | R4.4, przetwarzanie |
| L52 | Breiman, L. (2001). Random forests. *Machine Learning*, 45, 5–32. | [10.1023/A:1010933404324](https://doi.org/10.1023/A:1010933404324) | ☑️ | Oryginalny opis algorytmu Random Forest. | R5.2 |
| L53 | Lundberg, S. M., Lee, S.-I. (2017). A unified approach to interpreting model predictions. *NeurIPS 30*. | [arXiv:1705.07874](https://arxiv.org/abs/1705.07874) | ☑️ | Wprowadzenie SHAP (wartości Shapleya do wyjaśniania modeli). | R5.3 |
| L33 | Hagger, M. S., i in. (2016). A multilab preregistered replication of the ego-depletion effect. *Perspectives on Psychological Science*, 11(4), 546–573. | [10.1177/1745691616652873](https://doi.org/10.1177/1745691616652873) | ☑️ | Wieloośrodkowa replikacja nie potwierdziła efektu wyczerpania przy krótkiej manipulacji. | R2.2 – uzasadnienie długiej indukcji i kontroli manipulacji |

### B. Badania nowsze i kluczowe dla eksperymentu (ostatnie ok. 10–20 lat, z priorytetem dla prac z ostatnich lat)

| # | Pełny opis | DOI / link | Status | Streszczenie | Rozdział / zastosowanie |
|---|---|---|---|---|---|
| L12 | Castelhano, M. S., Mack, M. L., Henderson, J. M. (2009). Viewing task influences eye movement control during active scene perception. *Journal of Vision*, 9(3):6. | [10.1167/9.3.6](https://doi.org/10.1167/9.3.6) | ☑️ | Zadanie (wyszukiwanie vs zapamiętywanie) zmienia ścieżkę wzroku w scenie. | R1.3, wybór zadania Etapu B |
| L13 | Greene, M. R., Liu, T., Wolfe, J. M. (2012). Reconsidering Yarbus: A failure to predict observers' task from eye movement patterns. *Vision Research*, 62, 1–8. | [10.1016/j.visres.2012.03.019](https://doi.org/10.1016/j.visres.2012.03.019) | ☑️ | Trudność odczytania zadania z wzorca ruchów oczu. Przestroga dla klasyfikacji stanów z okulografii. | R1.3, R5.1, Dyskusja |
| L16 | Unema, P. J. A., Pannasch, S., Joos, M., Velichkovsky, B. M. (2005). Time course of information processing during scene perception: The relationship between saccade amplitude and fixation duration. *Visual Cognition*, 12(3), 473–494. | [10.1080/13506280444000409](https://doi.org/10.1080/13506280444000409) | ✅ | Nieliniowa zależność amplitudy sakad i czasu fiksacji, zmiana w czasie oglądania (ambient→focal). | **R1.4, 6.3 – H3** |
| L17 | Pannasch, S., Helmert, J. R., Roth, K., Herbold, A.-K., Walter, H. (2008). Visual fixation durations and saccade amplitudes: Shifting relationship in a variety of conditions. *Journal of Eye Movement Research*, 2(2). | [10.16910/jemr.2.2.4](https://doi.org/10.16910/jemr.2.2.4) | ✅ (artykuł potwierdzony; DOI z mojej wiedzy) | Systematyczny wzrost czasu fiksacji i spadek amplitudy sakad w przebiegu oglądania sceny w różnych warunkach. | R1.4, H3 |
| L18 | Krejtz, K., Duchowski, A., Krejtz, I., Szarkowska, A., Kopacz, A. (2016). Discerning ambient/focal attention with coefficient K. *ACM Transactions on Applied Perception*, 13(3), Art. 11. | [10.1145/2896452](https://doi.org/10.1145/2896452) | ✅ | Współczynnik K = z(czas fiksacji) − z(amplituda następnej sakady) jako dynamiczny wskaźnik trybu ambient/focal. | **6.3 – definicja wskaźnika H3** (badacze z Polski, łatwy kontakt naukowy) |
| L21 | Hooge, I. T. C., Over, E. A. B., van Wezel, R. J. A., Frens, M. A. (2005). Inhibition of return is not a foraging facilitator in saccadic search and free viewing. *Vision Research*, 45(14), 1901–1908. | [10.1016/j.visres.2005.01.030](https://doi.org/10.1016/j.visres.2005.01.030) | ✅ (istnienie i wnioski potwierdzone przez prace cytujące; DOI z mojej wiedzy) | Powroty sakadowe częstsze niż przypadkowo w przeszukiwaniu i swobodnym oglądaniu. | **R1.5, 6.2 – H2** |
| L22 | Smith, T. J., Henderson, J. M. (2009). Facilitation of return during scene viewing. *Visual Cognition*, 17(6–7), 1083–1108. | [10.1080/13506280802678557](https://doi.org/10.1080/13506280802678557) | ✅ | IOR obecny w ostatniej fiksowanej lokalizacji, ale dominuje ułatwienie powrotu (FOR). | **R1.5, 6.2 – H2** |
| L23 | Wilming, N., Harst, S., Schmidt, N., König, P. (2013). Saccadic momentum and facilitation of return saccades contribute to an optimal foraging strategy. *PLoS Computational Biology*, 9(1), e1002871. | [10.1371/journal.pcbi.1002871](https://doi.org/10.1371/journal.pcbi.1002871) · [PMC3547797](https://pmc.ncbi.nlm.nih.gov/articles/PMC3547797) | ✅ | Powroty częstsze od oczekiwanych, brak czasowego IOR (wyjaśnia go saccadic momentum), powroty do miejsc salientnych. | **6.2 – metoda porównania z modelem losowym** |
| L24 | Di Stasi, L. L., McCamy, M. B., Catena, A., Macknik, S. L., Cañas, J. J., Martinez-Conde, S. (2013). Microsaccade and drift dynamics reflect mental fatigue. *European Journal of Neuroscience*, 38(3), 2389–2398. | [10.1111/ejn.12248](https://doi.org/10.1111/ejn.12248) | ✅ | Prędkość sakad i mikrosakad spada, a prędkość dryftu rośnie wraz z czasem wykonywania zadania. | R2.5, cechy uzupełniające |
| L25 | Zargari Marandi, R., Madeleine, P., Omland, Ø., Vuillerme, N., Samani, A. (2018). Eye movement characteristics reflected fatigue development in both young and elderly individuals. *Scientific Reports*, 8, 13148. | [10.1038/s41598-018-31577-1](https://doi.org/10.1038/s41598-018-31577-1) · [PMC6120880](https://pmc.ncbi.nlm.nih.gov/articles/PMC6120880) | ✅ (uwaga: korekta autorska 2020, [10.1038/s41598-020-60914-6](https://doi.org/10.1038/s41598-020-60914-6)) | Przy długiej pracy komputerowej rosną czas i częstość mrugnięć oraz średnica źrenicy, a maleją prędkość szczytowa i liczba sakad. | R2.5, cechy uzupełniające |
| L26 | Cazzoli, D., i in. (2014). Eye movements discriminate fatigue due to chronotypical factors and time spent on task – a double dissociation. *PLoS ONE*, 9(1), e87146. | [10.1371/journal.pone.0087146](https://doi.org/10.1371/journal.pone.0087146) · [PMC3899367](https://pmc.ncbi.nlm.nih.gov/articles/PMC3899367) | ✅ | **Swobodna eksploracja obrazów naturalistycznych:** prędkość sakad spada z czasem zadania, a czas fiksacji rośnie przy niedopasowaniu pory dnia do chronotypu. | **R2.5, kontrola pory dnia – bardzo bliskie Twojemu paradygmatowi** |
| L29 | Recarte, M. A., Nunes, L. M. (2003). Mental workload while driving: Effects on visual search, discrimination, and decision making. *Journal of Experimental Psychology: Applied*, 9(2), 119–137. | [10.1037/1076-898X.9.2.119](https://doi.org/10.1037/1076-898X.9.2.119) | ☑️ | Zadania umysłowe podczas jazdy zawężają eksplorację wzrokową i pogarszają detekcję. | R1.6, H1 |
| L31 | Kok, A. (2022). Cognitive control, motivation and fatigue: A cognitive neuroscience perspective. *Brain and Cognition*, 160, 105880. | [10.1016/j.bandc.2022.105880](https://doi.org/10.1016/j.bandc.2022.105880) | ✅ (artykuł, czasopismo, tom i numer potwierdzone; autor A. Kok z mojej wiedzy, zweryfikuj na stronie wydawcy) | Model kosztów i korzyści: kontrola poznawcza, motywacja, dopamina i przyśrodkowa kora przedczołowa w zmęczeniu. | R2.2–2.3 |
| L34 | Tran, Y., Craig, A., Craig, R., Chai, R., Nguyen, H. (2020). The influence of mental fatigue on brain activity: Evidence from a systematic review with meta-analyses. *Psychophysiology*, 57(5), e13554. | [10.1111/psyp.13554](https://doi.org/10.1111/psyp.13554) | ✅ | Metaanaliza 21 badań EEG: zmęczenie zwiększa moc theta (czołowo, centralnie, tylnie), umiarkowanie alfa. | R2.3 |
| L35 | Faber, L. G., Maurits, N. M., Lorist, M. M. (2012). Mental fatigue affects visual selective attention. *PLoS ONE*, 7(10), e48073. | [10.1371/journal.pone.0048073](https://doi.org/10.1371/journal.pone.0048073) · [PMC3485293](https://pmc.ncbi.nlm.nih.gov/articles/PMC3485293) | ✅ | ERP: zmęczenie osłabia zdolność tłumienia informacji nieistotnej. | **R2.4 – pomost do H1/H2** |
| L36 | Boksem, M. A. S., Meijman, T. F., Lorist, M. M. (2005). Effects of mental fatigue on attention: An ERP study. *Cognitive Brain Research*, 25(1), 107–116. | [10.1016/j.cogbrainres.2005.04.011](https://doi.org/10.1016/j.cogbrainres.2005.04.011) | ☑️ | Zmęczenie osłabia uwagę odgórną (celową) i zwiększa wpływ bodźców nieistotnych. | R2.4 |
| L37 | Hopstaken, J. F., van der Linden, D., Bakker, A. B., Kompier, M. A. J. (2015). A multifaceted investigation of the link between mental fatigue and task disengagement. *Psychophysiology*, 52(3), 305–315. | [10.1111/psyp.12339](https://doi.org/10.1111/psyp.12339) | ✅ | Długi N-back: spadek wydajności, amplitudy P3 i średnicy źrenicy. Podniesienie nagród przywraca wszystkie te miary. | **R2, R3.4 – projekt indukcji, stała punktacja** |
| L38 | Yamada, Y., Kobayashi, M. (2018). Detecting mental fatigue from eye-tracking data gathered while watching video: Evaluation in younger and older adults. *Artificial Intelligence in Medicine*, 91, 39–48. | [10.1016/j.artmed.2018.06.005](https://doi.org/10.1016/j.artmed.2018.06.005) | ✅ | Wykrywanie zmęczenia (przed/po zadaniach poznawczych) z ruchów oczu podczas oglądania wideo. | **R5.1 – najbliższy odpowiednik Twojego klasyfikatora; przeanalizuj ich walidację** |
| L39 | Di Stasi, L. L., Catena, A., Cañas, J. J., Macknik, S. L., Martinez-Conde, S. (2013). Saccadic velocity as an arousal index in naturalistic tasks. *Neuroscience & Biobehavioral Reviews*, 37(5), 968–975. | [10.1016/j.neubiorev.2013.03.011](https://doi.org/10.1016/j.neubiorev.2013.03.011) | ☑️ | Przegląd: prędkość sakad jako wskaźnik pobudzenia i zmęczenia w zadaniach naturalistycznych. | R2.5 |
| L43 | Jaeggi, S. M., Buschkuehl, M., Perrig, W. J., Meier, B. (2010). The concurrent validity of the N-back task as a working memory measure. *Memory*, 18(4), 394–412. | [10.1080/09658211003702171](https://doi.org/10.1080/09658211003702171) | ☑️ | N-back słabo koreluje z innymi miarami pamięci roboczej (np. span). Ważne zastrzeżenie interpretacyjne. | R3.3 |
| L44 | Owen, A. M., McMillan, K. M., Laird, A. R., Bullmore, E. (2005). N-back working memory paradigm: A meta-analysis of normative functional neuroimaging studies. *Human Brain Mapping*, 25(1), 46–59. | [10.1002/hbm.20131](https://doi.org/10.1002/hbm.20131) | ☑️ | Metaanaliza fMRI: sieć czołowo-ciemieniowa aktywna w N-back. | R3.3, R2.3 |
| L45 | Rayner, K. (1998). Eye movements in reading and information processing: 20 years of research. *Psychological Bulletin*, 124(3), 372–422. | [10.1037/0033-2909.124.3.372](https://doi.org/10.1037/0033-2909.124.3.372) | ☑️ | Przegląd: fiksacje, sakady, regresje, przetwarzanie informacji. | R4.1 |
| L46 | Hessels, R. S., Niehorster, D. C., Nyström, M., Andersson, R., Hooge, I. T. C. (2018). Is the eye-movement field confused about fixations and saccades? A survey among 124 researchers. *Royal Society Open Science*, 5, 180502. | [10.1098/rsos.180502](https://doi.org/10.1098/rsos.180502) | ☑️ | Badacze definiują fiksację różnie. Trzeba ją zdefiniować jawnie. | R4.1, 4.4 |
| L47 | Holmqvist, K., Nyström, M., Mulvey, F. (2012). Eye tracker data quality: What it is and how to measure it. *Proc. ETRA 2012*, 45–52. | [10.1145/2168556.2168563](https://doi.org/10.1145/2168556.2168563) | ☑️ | Definicje i pomiar dokładności, precyzji i utraty danych. | R4.3, Etap D |
| L48 | Dunn, M. J., i in. (2024). Minimal reporting guideline for research involving eye tracking (2023 edition). *Behavior Research Methods*, 56(5), 4351–4357. | [10.3758/s13428-023-02187-1](https://doi.org/10.3758/s13428-023-02187-1) | ✅ (opublikowano też korektę autorską, 2024) | Konsensusowa lista minimalnych informacji do raportowania w badaniach okulograficznych. | **R7 – użyj jako checklisty w metodologii** |
| L50 | Hessels, R. S., Niehorster, D. C., Kemner, C., Hooge, I. T. C. (2017). Noise-robust fixation detection in eye movement data: Identification by two-means clustering (I2MC). *Behavior Research Methods*, 49(5), 1802–1823. | [10.3758/s13428-016-0822-1](https://doi.org/10.3758/s13428-016-0822-1) · [PMC5628191](https://pmc.ncbi.nlm.nih.gov/articles/PMC5628191) | ✅ | Algorytm detekcji fiksacji odporny na szum i utratę danych; kod open source. | R4.4, przetwarzanie (analiza odporności) |
| L51 | Anderson, N. C., Anderson, F., Kingstone, A., Bischof, W. F. (2015). A comparison of scanpath comparison methods. *Behavior Research Methods*, 47, 1377–1392. | [10.3758/s13428-014-0550-3](https://doi.org/10.3758/s13428-014-0550-3) | ☑️ | Porównanie metod porównywania ścieżek wzroku. | R4.6 (opcjonalnie) |
| L54 | Lundberg, S. M., i in. (2020). From local explanations to global understanding with explainable AI for trees. *Nature Machine Intelligence*, 2, 56–67. | [10.1038/s42256-019-0138-9](https://doi.org/10.1038/s42256-019-0138-9) | ☑️ | TreeSHAP: dokładne i szybkie wartości SHAP dla modeli drzewiastych. | R5.3, 7.7 |
| L55 | Saeb, S., Lonini, L., Jayaraman, A., Mohr, D. C., Kording, K. P. (2017). The need to approximate the use-case in clinical machine learning. *GigaScience*, 6(5), gix019. | [10.1093/gigascience/gix019](https://doi.org/10.1093/gigascience/gix019) | ✅ | Walidacja „po rekordach” zawyża wyniki; walidacja „po osobach” odpowiada realnemu zastosowaniu. | **R5.4, 7.5 – uzasadnienie LOSO** |
| L56 | Kaufman, S., Rosset, S., Perlich, C., Stitelman, O. (2012). Leakage in data mining: Formulation, detection, and avoidance. *ACM Transactions on Knowledge Discovery from Data*, 6(4), 15. | [10.1145/2382577.2382579](https://doi.org/10.1145/2382577.2382579) | ☑️ | Formalna definicja i typologia wycieku danych. | R5.4 |
| L57 | Varma, S., Simon, R. (2006). Bias in error estimation when using cross-validation for model selection. *BMC Bioinformatics*, 7, 91. | [10.1186/1471-2105-7-91](https://doi.org/10.1186/1471-2105-7-91) | ☑️ | Strojenie i ocena na tej samej walidacji zawyża wyniki; rozwiązaniem jest nested CV. | R5.4, 7.5 |
| L58 | Vabalas, A., Gowen, E., Poliakoff, E., Casson, A. J. (2019). Machine learning algorithm validation with a limited sample size. *PLoS ONE*, 14(11), e0224365. | [10.1371/journal.pone.0224365](https://doi.org/10.1371/journal.pone.0224365) · [PMC6837442](https://pmc.ncbi.nlm.nih.gov/articles/PMC6837442) | ✅ | Przy małych próbach K-fold CV daje silnie zawyżone wyniki, a nested CV i podział train/test są odporne. | **R5.4, 7.5 – kluczowe** |
| L59 | Mathôt, S. (2018). Pupillometry: Psychology, physiology, and function. *Journal of Cognition*, 1(1), 16. | [10.5334/joc.18](https://doi.org/10.5334/joc.18) | ☑️ | Przegląd pupilometrii: luminancja, wysiłek, pobudzenie. | R2.5 (opcjonalnie) |
| L60 | Laeng, B., Sirois, S., Gredebäck, G. (2012). Pupillometry: A window to the preconscious? *Perspectives on Psychological Science*, 7(1), 18–27. | [10.1177/1745691611427305](https://doi.org/10.1177/1745691611427305) | ☑️ | Źrenica jako wskaźnik procesów poznawczych i pobudzenia (LC-NE). | R2.5 (opcjonalnie) |
| L61 | Niehorster, D. C., Andersson, R., Nyström, M. (2020). Titta: A toolbox for creating PsychToolbox and Psychopy experiments with Tobii eye trackers. *Behavior Research Methods*, 52(5), 1970–1979. | [10.3758/s13428-020-01358-8](https://doi.org/10.3758/s13428-020-01358-8) · [PMC7575480](https://pmc.ncbi.nlm.nih.gov/articles/PMC7575480) | ✅ | Toolbox z pełnym dostępem do Tobii Pro SDK z PsychoPy, kalibracja, walidacja i zapis danych. | **R4.5, implementacja** |
| L62 | Brodeur, M. B., Dionne-Dostie, E., Montreuil, T., Lepage, M. (2010). The Bank of Standardized Stimuli (BOSS), a new set of 480 normative photos of objects to be used as visual stimuli in cognitive research. *PLoS ONE*, 5(5), e10773. | [10.1371/journal.pone.0010773](https://doi.org/10.1371/journal.pone.0010773) · [PMC2879426](https://pmc.ncbi.nlm.nih.gov/articles/PMC2879426) | ✅ | Darmowy, znormalizowany zbiór zdjęć obiektów. Faza II (2014) dodała 930 zdjęć. | **Bodźce N-back** |
| – | Peirce, J., i in. (2019). PsychoPy2: Experiments in behavior made easy. *Behavior Research Methods*, 51, 195–203. | [10.3758/s13428-018-01193-y](https://doi.org/10.3758/s13428-018-01193-y) | ☑️ | Opis PsychoPy (wymagane cytowanie przy użyciu). | Metodologia |

### C. Dokumentacja techniczna (Tobii i oprogramowanie)

| Dokument | Link | Status | Zastosowanie |
|---|---|---|---|
| Strona produktu Tobii Pro Fusion (specyfikacja) | https://www.tobii.com/products/eye-trackers/screen-based/tobii-pro-fusion | ✅ | R4.5: częstotliwości, dokładność, precyzja |
| Tobii Pro SDK – strona produktu (kompatybilność, licencja) | https://www.tobii.com/products/software/applications-and-developer-kits/tobii-pro-sdk | ✅ | R4.5, implementacja |
| Pakiet `tobii-research` (PyPI) | https://pypi.org/project/tobii-research/ | ✅ | Wersje Pythona |
| Tobii Pro Lab – User Manual (v1.162, PDF) | https://s3.amazonaws.com/lynx.tobii/TobiiProLab_1_162_UserManual.pdf | ✅ (istnienie; treść nieprzeczytana) | Eksport TSV, edycje licencji – sprawdź wersję zgodną z Twoją |
| PsychoPy – Tobii (ioHub) Implementation Notes | https://psychopy.org/api/iohub/device/eyetracker_interface/Tobii_Implementation_Notes.html | ✅ | Integracja z PsychoPy |
| Olsen, A. (2012). *The Tobii I-VT Fixation Filter: Algorithm description.* Tobii Technology (white paper). | [DO SPRAWDZENIA] – szukaj w Tobii Connect / Resource Center | ☑️ (dokument znany, linku nie zweryfikowałam) | R4.4, parametry I-VT |
| *Tobii Pro Fusion Product Description / Data Quality Test Report* | [DO SPRAWDZENIA] – Tobii Connect (po zalogowaniu) | – | Head box, dystans roboczy, metody testów |

### D. Książki (bez DOI rozdziałów; warto mieć w bibliotece)
- Holmqvist, K., Nyström, M., Andersson, R., Dewhurst, R., Jarodzka, H., van de Weijer, J. (2011). *Eye Tracking: A Comprehensive Guide to Methods and Measures.* Oxford University Press. ☑️ To podstawowe kompendium (R4).
- Kahneman, D. (1973). *Attention and Effort.* Prentice-Hall. ☑️ (R2.2, model zasobowy)
- Yarbus, A. L. (1967). *Eye Movements and Vision.* Plenum Press. ☑️ (R1.3)
- Posner, M. I., Cohen, Y. (1984). Components of visual orienting. W: Bouma, H., Bouwhuis, D. (red.), *Attention and Performance X*, 531–556. Erlbaum. ☑️ (R1.5: pierwszy opis IOR, rozdział książki bez DOI)

### Czego jeszcze brakuje w bazie (do etapu 2)
1. Nowsze (2020–2026) prace o **okulografii i zmęczeniu z ML** z rygorystyczną walidacją po osobach. Przeszukam je systematycznie (np. zapytania: *"mental fatigue" eye tracking machine learning "leave-one-subject-out"*).
2. Metaanalizy i przeglądy **metod indukcji zmęczenia psychicznego** (w wynikach wyszukiwania pojawił się przegląd *Approaches to inducing mental fatigue: a systematic review and meta-analysis of (neuro)physiologic indices*, [PMC11865143](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11865143/). Nie zweryfikowałam jeszcze autorów i czasopisma, więc to zadanie na następny etap).
3. Prace o **zmęczeniu a eksploracji scen** (oprócz Cazzoli 2014). To potencjalna luka badawcza i mocny argument za oryginalnością pracy.
4. Polskie wersje skal (KSS, NASA-TLX, rMEQ) z publikacjami walidacyjnymi.

---

## 12. Proponowane następne kroki (Etap 2)

1. **Twoje decyzje:** (a) czy dwie sesje (Z i K) są wykonalne organizacyjnie; (b) czy masz licencję Tobii Pro Lab i jaką; (c) jaki jest wymóg uczelni dotyczący komisji etycznej; (d) akceptacja zmiany tytułu i redefinicji wskaźników.
2. Ja przygotuję: szczegółową **specyfikację gry** (ekrany, teksty instrukcji po polsku, parametry, format plików) i **szkielet kodu PsychoPy + Titta**.
3. Ja przygotuję: **projekt wniosku do komisji etycznej** i formularz zgody z klauzulą RODO.
4. Ja rozszerzę bazę literatury (punkty powyżej) i napiszę pierwszy podrozdział teoretyczny (proponuję R1.5 o IOR, bo to najtrudniejszy merytorycznie fragment).
5. Ty: zainstaluj PsychoPy i `tobii_research` na komputerze laboratoryjnym i sprawdź, czy Fusion jest widoczny (`tobii_research.find_all_eyetrackers()`) i w jakim trybie częstotliwości pracuje.
