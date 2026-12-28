# Przeglądarka

Klient z repo [KredaClient](https://github.com/Jacko0b/KredaClient/tree/rozwoj): React, TypeScript i Vite.

## Dzisiaj

| Miejsce | Za co odpowiada |
|---|---|
| `src/main.tsx` | adresy stron: `/` i `/tablica/{id}` tylko dla zalogowanych oraz `/zaproszenie` dla każdego; każdy inny adres to „Nie ma takiej strony” |
| `src/Components/TylkoZalogowani.tsx`, `Logowanie.tsx` | [logowanie](#logowanie) w miejscu ekranu, który go wymaga |
| `src/Components/MojeTablice.tsx` | lista moich tablic, nowa tablica i wylogowanie |
| `src/Components/Tablica.tsx` | wejście na tablicę: ładowanie, brak dostępu albo `Whiteboard.tsx` |
| `src/Components/Zaproszenie.tsx`, `NoweKonto.tsx` | [wejście z linku](#zaproszenie): dołączenie albo założenie konta |
| `src/Components/Zapros.tsx`, `OknoZaproszen.tsx` | przycisk zapraszania i jego okno, na górze ekranu i w [panelu osób](#panel-osób). Części okna: `TworzenieLinku.tsx`, `ListaZaproszen.tsx`, `ListaCzlonkow.tsx`. |
| `src/Components/KopiujLinkTablicy.tsx` | przycisk „Kopiuj link” w [panelu osób](#panel-osób) |
| `src/Components/useKopiowanie.ts`, `ZdaniaKopiowania.tsx` | kopiowanie do schowka z potwierdzeniem i obsługą odmowy, wspólne dla zaproszenia i linku do tablicy |
| `src/Components/WierszCzlonka.tsx` | wiersz osoby z pytaniem o usunięcie, wspólny dla okna „Zaproś” i panelu osób |
| `src/Components/Okno.tsx` | wspólna podstawa okna „Zaproś” i `OknoUtraty`: otwiera się jako modalne i łączy z nagłówkiem |
| `src/Components/OknoUtraty.tsx` | okno o zmianach, które [przepadły](#zmiany-po-wyjściu-z-tablicy) już po wyjściu z tablicy |
| `src/Components/Okienko.tsx`, `Pole.tsx`, `PoleHasla.tsx`, `Komunikat.tsx`, `NieZnaleziono.tsx` | wspólne części ekranów: wąski panel, pole formularza, pole hasła z przełącznikiem „Pokaż hasło” wspólne dla logowania i nowego konta, ramka z komunikatem, ekran „nie ma” z przejściem do „Moje tablice” |
| `src/Components/useWidocznyBlad.ts` | przewija do błędu, który się pojawił, żeby nie został poza oknem |
| `src/Components/Whiteboard.tsx` | układ ekranu tablicy: miejsce na płótno, nazwa i panele, wybór narzędzia i style |
| `src/Components/NazwaTablicy.tsx`, `useNazwaTablicy.ts` | [nazwa tablicy](#nazwa-tablicy): przycisk w nagłówku, który zmienia się w pole, i jedno miejsce z obecną nazwą dla nagłówka i tytułu karty |
| `src/Components/useTablica.ts` | życie otwartej tablicy: tworzy, [łączy](#płótno) i sprząta płótno, elementy, historię i rozmowę, podpina skróty |
| `src/Components/PanelOsob.tsx` | [panel osób](#panel-osób), a pod nim komunikaty o błędach |
| `src/Components/KartaPodazania.tsx`, `OglaszaniePodazania.tsx` | za kim [podążam](#podążanie-za-osobą): karta pod zwiniętą listą i komunikat dla czytnika ekranu |
| `src/Components/StanPolaczenia.tsx` | karta ze [stanem połączenia](#stan-połączenia) |
| `src/Components/PasekNarzedzi.tsx` | pasek narzędzi: pionowy z lewej, a w małym oknie poziomy na dole. Jak mieści się w [małych oknach](#pasek-w-małych-oknach). Przy nim otwierają się [panele rysowania i kształtów](#panel-rysowania) oraz [panel zaznaczenia](#panel-zaznaczenia). |
| `src/Components/PrzyciskNarzedzia.tsx` | przycisk z samą ikoną, wspólny dla paska narzędzi, cofania, przybliżania i podążania. Gdy chwilowo nie ma nic do zrobienia, zostaje w kolejności klawisza Tab i zachowuje fokus, a naciśnięcie nie zabiera go innym (`niedostepny`). |
| `src/Components/CofnijPonow.tsx` | przyciski [cofania i ponawiania](#cofnij-i-ponów) obok nazwy tablicy |
| `src/Components/Nawigacja.tsx` | prawy dolny róg: [„Wróć”](#przejście-do-obszaru) po skoku oraz panel z procentem i przyciskami [przybliżania](#przybliżanie) |
| `src/Components/PrzyciskObrazu.tsx`, `UpuszczanieObrazow.tsx`, `KartaWysylania.tsx` | [dodawanie obrazu](#obrazy): przycisk z wyborem pliku, przeciąganie nad stronę i karta z postępem |
| `src/Components/useDodawanieObrazow.ts` | łączy ekran z kolejką obrazów |
| `src/Components/useOddanieFokusu.ts` | oddaje fokus przyciskowi, gdy znika karta lub panel, które go miały |
| `src/Components/PanelRysowania.tsx`, `WyborKoloru.tsx` | [panel rysowania i panel kształtów](#panel-rysowania): narzędzie, grubość i kolor jego linii |
| `src/Components/WygladKsztaltu.tsx` | [obrys i wypełnienie](#obrys-i-wypełnienie), wspólne dla panelu kształtów i panelu zaznaczenia |
| `src/Components/PanelZaznaczenia.tsx` | [panel zaznaczenia](#panel-zaznaczenia): przyciski „Powiel”, „Na wierzch”, „Pod spód” i „Usuń”, przy strzałkach także wybór grotów, a przy kształtach [obrys i wypełnienie](#obrys-i-wypełnienie) |
| `src/Components/Suwak.tsx` | suwak liczby z zakresu, na razie dla grubości linii |
| `src/Components/ustawieniaRysowania.ts` | kolory, włączone części kształtu i grubość linii [zapamiętane w przeglądarce](#panel-rysowania) |
| `src/Components/wygladKresek.ts` | co jest w panelach rysowania i kształtów: narzędzia, ikony, kolory, zakresy grubości i początkowe style |
| `src/tablica/` | [płótno](#płótno): rysowanie, elementy i narzędzia, bez Reacta |
| `src/obrazy/` | [obraz od wyboru pliku do przyjęcia przez serwer](#dodawanie), bez Reacta |
| `src/polaczenie/` | wszystko, co rozmawia z serwerem: żądania, stan sesji, pobieranie danych ekranu i [rozmowa na żywo](#rozmowa-na-żywo) |
| `src/App.scss` | wygląd całej aplikacji: składa arkusze z `src/style/`, w kolejności reguł w CSS |
| `src/style/_zmienne.scss` | kolory, progi rozmiaru okna i wszystkie mixiny |
| `src/style/_wspolne.scss` | ustawienia całej strony i elementy wspólne dla ekranów, także logowania i zaproszenia |
| `src/style/_moje-tablice.scss`, `_okno-zaproszen.scss`, `_tablica.scss` | „Moje tablice”, okno „Zaproś” i ekran tablicy z panelami |

Czego jeszcze nie ma, choć widać to na ekranie albo w kodzie:

- **Zapisu niewysłanych zmian w przeglądarce.** Zmiany bez potwierdzenia serwera żyją tylko w otwartej karcie: przepadają po jej
  zamknięciu lub odświeżeniu i gdy [zaloguje się ktoś inny](#zmiany-po-wyjściu-z-tablicy). Wygaśnięcie sesji przeżywają.

## Logowanie

Logowanie nie ma własnego adresu. Gdy sesji nie ma, pokazuje się zamiast ekranu, a adres strony zostaje, więc po zalogowaniu
wraca ta sama tablica. Klucza sesji strona nie widzi, bo ciasteczko ma `HttpOnly`. O braku sesji decyduje wyłącznie odpowiedź
401 na żądanie, które jej wymaga. Rozpoznaje ją jedno miejsce: `src/polaczenie/sesja.ts`.

Karta, która dostała 401 w trakcie pracy, mówi „Sesja wygasła” albo, po kliknięciu „Wyloguj” w innej karcie, „Wylogowano”.
Powód zna ze znacznika `kreda.wylogowano` w `localStorage`, bez danych o osobie. „Wyloguj” zapisuje go przed wysłaniem
żądania, a usuwa go nieudane wylogowanie i każde następne zalogowanie. Sam znacznik niczego nie przełącza.

Gdy w karcie czekają [niewysłane zmiany](#zmiany-po-wyjściu-z-tablicy), ekran mówi, czyje są i kiedy przepadną, a nick autora jest
już wpisany. Kreska, która w chwili wygaśnięcia sesji nie była jeszcze puszczona, nie jest zmianą i przepada.

### Zaproszenie

Link ma postać `/zaproszenie#KLUCZ`. Ekran pyta serwer tylko o to, kto jest zalogowany, i według stanu sesji pokazuje przycisk
„Dołącz do tablicy”, formularz nowego konta albo zwykłe logowanie. Klucz wysyła dopiero przycisk, w treści żądania, i dopiero
wtedy okazuje się, czy zaproszenie działa. Wejście na tablicę zastępuje wpis w historii, żeby klucz nie został pod „Wstecz”.
Między formularzem nowego konta a logowaniem można przechodzić w obie strony, a po wygaśnięciu sesji jest samo logowanie.

Gdy serwer odrzuci nick lub hasło, powód stoi w miejscu podpowiedzi pod tym polem (`Pole.tsx`), a fokus trafia do pola.
Awarię, która nie dotyczy żadnego pola, pokazuje ramka nad formularzem. Ekran przewija się do błędu, gdy ten byłby poza oknem.

## Nazwa tablicy

Kliknięcie nazwy w nagłówku otwiera pole z zaznaczonym tekstem. Enter i wyjście z pola zapisują, Escape porzuca wpisany tekst.
Kliknięcie w płótno, które zamyka pole,
[nic nie rysuje](#kliknięcie-które-coś-zamyka). Przełączenie na inne okno nie jest wyjściem z pola. Na czas edycji znikają „Cofnij” i „Ponów”, a panel rysowania się zamyka.

- Nazwa nietknięta od otwarcia pola nie jest wysyłana, więc wyjście z niego nie cofa zmiany, którą ktoś zrobił w tym czasie.
- Reguły nazwy i zdania o błędzie są tylko na serwerze
  ([PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#nazwa-tablicy)). Po odmowie pole zostaje
  otwarte, a pod nagłówkiem stoi powód i przycisk „Przywróć poprzednią”.
- Obecną nazwę zna `useNazwaTablicy.ts`. Zmienia ją wiadomość `nazwa` z pokoju, a odpowiedź na zapis tylko wtedy, gdy od
  wysłania taka wiadomość nie przyszła.
- Lista „Moje tablice” nie słucha na żywo: nową nazwę i kolejność, którą ustala serwer, pokazuje po otwarciu lub
  odświeżeniu.

## Panel rysowania

Ołówek i zakreślacz mają w pasku jeden wspólny przycisk „Rysowanie”. Wybiera on ostatnio używane z tych dwóch narzędzi,
pokazuje jego ikonę, a pod nią pasek w jego kolorze (także gdy wybrane jest inne narzędzie), i otwiera panel, w którym można
je zmienić. Ponowne naciśnięcie zamyka panel lub otwiera. Zamyka go też Escape, wybór innego narzędzia i każde naciśnięcie
płótna, przy czym [samo kliknięcie nic nie rysuje](#kliknięcie-które-coś-zamyka).

Tak samo działa przycisk „Kształty” z prostokątem, kołem, linią i trzema strzałkami, które różnią się miejscem grotu. Otwiera ten sam komponent `PanelRysowania.tsx`, a o tym, które
narzędzia są w którym panelu, decyduje `wygladKresek.ts`. Przejście między „Rysowanie” i „Kształty” od razu zamienia panel.
Escape oddaje fokus przyciskowi, który panel otworzył.

Ołówek i zakreślacz mają własne style, a prostokąt, koło, linia i strzałki jeden wspólny. Styl to kolor, grubość i krycie,
a u prostokąta i koła także [wypełnienie](#obrys-i-wypełnienie).
Każdy pamięta ostatni własny kolor, ustawiony w oknie wyboru. Kolor, własny kolor i grubość, a u kształtów także kolor
i własny kolor wypełnienia oraz to, które części są włączone, są zapamiętane w tej przeglądarce (`localStorage`, klucz
`kreda.rysowanie`), wspólnie dla wszystkich tablic i kont; krycie zawsze pochodzi z kodu. Dwie karty nie uzgadniają ich
na żywo, zostaje ostatni zapis. Style, narzędzia wybrane ostatnio w panelach i to, czy panel jest otwarty, zna tylko
`Whiteboard.tsx`.

Panel otwiera się przy pasku narzędzi: nad poziomym albo z prawej strony pionowego. Przy pionowym pasku i oknie od 1024 px
stoi w jednym rzędzie z nagłówkiem.

Sześć narzędzi panelu kształtów zajmuje cały rząd, więc suwak stoi pod nimi. Kolor linii i strzałek to jeden rząd, a
[obrys i wypełnienie](#obrys-i-wypełnienie) prostokąta i koła dwa, więc panel ma razem trzy albo cztery rzędy. Nad poziomym paskiem
kolory stoją nad narzędziami, żeby zmiana narzędzia nie przesuwała przycisków. W niskim, szerokim oknie tyle rzędów weszłoby na
nagłówek, dlatego panel jest tam szerszy i suwak stoi obok narzędzi. Wysokość otwartego panelu podaje w CSS `--wysokosc-panelu-przy-pasku`, od której zależy wysokość panelu osób.

`Suwak.tsx` i `WyborKoloru.tsx` nie wiedzą nic o kreskach, żeby mogły ich używać także inne rodzaje elementów.
`WyborKoloru` dostaje paletę, wybrany i własny kolor. Własny stale widać w środku kółka „Własny kolor”. Naciśnięcie kółka
wybiera go, a gdy jest już wybrany albo jeszcze go nie ma, otwiera okno wyboru. Kolor spoza palety zaznacza kółko.

### Obrys i wypełnienie

Prostokąt i koło mają obrys, wypełnienie albo oba, każde w swoim kolorze, a suwak grubości dotyczy obrysu. Linie i strzałki
mają tylko kolor obrysu, także wtedy, gdy kształty rysuje się bez niego. `WygladKsztaltu.tsx` pokazuje
dwa rzędy, w każdym przełącznik i kolory, i stoi w obu panelach: w panelu kształtów dotyczy następnego kształtu, a w
[panelu zaznaczenia](#panel-zaznaczenia) wszystkich zaznaczonych.

- **Ostatniej części nie da się wyłączyć**, bo kształtu nie byłoby widać: dotyczy to też zaznaczenia, w którym choć jeden
  kształt nie ma drugiej części.
- **Naciśnięcie koloru włącza tę część.** Włączenie przełącznikiem bierze kolor zapamiętany w panelu kształtów, a w
  zaznaczeniu dostają go tylko kształty, które tej części nie miały.
- **Różne kolory** w zaznaczeniu: żadna próbka nie jest wybrana, a pasek pod przełącznikiem dzieli się na najwyżej trzy
  z nich. Przełącznik części, którą ma tylko część kształtów, ma stan „mieszany”, a naciśnięcie włącza ją wszystkim.
- **Zmiana w zaznaczeniu** to jedna lista zmian samych kształtów, więc cofa się w całości. Nie zmienia stylu następnego
  kształtu, poza zapamiętaniem własnego koloru. Kolor z okna wyboru zmienia zaznaczone dopiero po zatwierdzeniu, żeby każdy
  ruch w oknie nie był osobnym działaniem.

### Pasek w małych oknach

Osiem przycisków po 44 px z odstępami zajmuje 382 px, a bez odstępów 356 px. Progi są w `_zmienne.scss`:

| Okno | Pasek |
|---|---|
| do 397 px szerokości (`$pasek-ciasny`) | poziomy, bez odstępów |
| do 359 px szerokości (`$pasek-w-dwoch-rzedach`) | dwa rzędy po cztery. Przybliżanie i panele stoją odpowiednio wyżej. |
| 640–719 px szerokości i do 479 px wysokości (`$pasek-z-lewej`) | poziomy, razem z panelem od lewej, bo na środku wszedłby na przybliżanie |
| z pionowym paskiem, do 527 px wysokości (`$pasek-pod-naglowkiem`) | pionowy, pod nagłówkiem, bo na środku wysokości wszedłby na niego |

## Panel osób

Panel z prawej strony pokazuje, kto jest teraz na tablicy: kolor i nick, ja pierwszy z dopiskiem „(to Ty)”, pozostali w kolejności
wejścia. Kilka kart jednej osoby to jeden wiersz. Numer koloru
[przydziela serwer](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#od-serwera), a barwy są tylko w
`src/tablica/koloryOsob.ts`, bo te same biorą [kursory](#kursory).

Kliknięcie osoby [przenosi do tego, co ona widzi](#przejście-do-obszaru). To jednorazowy skok: po nim jej późniejszy ruch mnie nie
przesuwa. Skąd się wyruszyło, pamięta płótno, więc można [wrócić](#przejście-do-obszaru). Dopóki nie wiadomo, na co patrzy,
jej wiersz jest zwykłym tekstem, tak jak zawsze mój. Gdy ma kilka kart, liczy się ta, w której ostatnio coś zrobiła. Panel wie tylko, czy widok jest znany, a o sam obszar pyta przy kliknięciu, więc cudze przesuwanie
go nie odświeża.

Oko przy osobie włącza [podążanie](#podążanie-za-osobą): mój widok idzie za jej widokiem. Naciśnięte drugi raz je kończy, a przy innej
osobie przełącza na nią. Gdy lista jest zwinięta, mówi o tym karta pod nią, z przyciskiem „Zakończ”. W wąskiej liście (okna
węższe niż około 350 px, szerokie na około 600–705 px oraz niskie, szerokie na około 560–730 px) oko i „×” stoją w drugim
rzędzie wiersza, a osoby oddziela linia. O początku i końcu podążania mówi czytnikowi ekranu
`OglaszaniePodazania.tsx`, bo koniec często nie wynika z naciśnięcia przycisku.

Właściciel usuwa stąd obecne osoby, po potwierdzeniu w tym samym wierszu, i otwiera okno „Zaproś”. Nieobecne usuwa się w tym oknie.

Na końcu listy każdy członek ma „Kopiuj link”: kopiuje adres `/tablica/{id}`, złożony z identyfikatora tablicy. To nie jest
[zaproszenie](#zaproszenie): tablicę otworzy tylko ktoś, kto już jest jej członkiem, a inni zobaczą „Nie ma takiej tablicy”.
Gdy przeglądarka nie pozwoli kopiować, pod przyciskiem pojawia się pole z zaznaczonym adresem.

Listę zwija nagłówek. Na starcie jest rozwinięta w oknie od 600×480, a w mniejszym zwinięta. W mniejszym zwija ją też przejście
do widoku osoby albo włączenie podążania, bo zasłaniałaby to, na co ta osoba patrzy, a fokus przechodzi wtedy na nagłówek;
liczy się rozmiar okna w chwili kliknięcia. Wyłączenie podążania jej nie zwija.
Poza tym decyduje osoba, a wyboru nie zapisujemy. [Stan połączenia](#stan-połączenia) i komunikaty o niezapisanej zmianie lub nieudanym usunięciu leżą poza zwijaną częścią. W niskim, szerokim oknie, na przykład na telefonie
poziomo, panel stoi w jednym rzędzie z nagłówkiem tablicy. Gdy okno jest za niskie na niego razem z kartą połączenia,
komunikatem i [panelem rysowania](#panel-rysowania), ten ostatni leży wyżej i je zasłania. W takim rzędzie dzieje się to poniżej
360 px wysokości, a w oknie węższym niż 640 px, gdzie przybliżanie podnosi panel rysowania, poniżej 432 px. Gdy pasek narzędzi
leży poziomo, a panel osób stoi pod nagłówkiem, poniżej 568 px. Każdy dodatkowy rząd otwartego panelu, na przykład
[obrys i wypełnienie](#obrys-i-wypełnienie), podnosi te progi o 48 px.

## Płótno

Hook `src/Components/useTablica.ts` tworzy `Elementy`, płótno, [historię](#cofnij-i-ponów) i [rozmowę z serwerem](#rozmowa-na-żywo)
i łączy je ze sobą. Ekran dostaje od niego stan do pokazania i funkcje dla przycisków, a do tych modułów odzywa się tylko przez
nie, gdy ktoś coś wybierze lub kliknie. Ruch wskaźnika nigdy nie wraca do Reacta, więc nie odświeża komponentów.
Przy wyjściu z tablicy hook sprząta, zanim płótno zniknie ze strony, więc jako ostatni widok zostaje ten, który osoba widziała.

**Stan elementów** jest w jednym miejscu, w `src/tablica/elementy.ts`. Przy każdym elemencie są tam obok siebie: to, co ma serwer,
i moje zmiany, których jeszcze nie potwierdził. Na ekranie wygrywa moja zmiana. Gdy zmieni się stan serwera, moje zmiany
nakładają się na niego od nowa (`przelicz`), bo serwer też zapisze je po cudzych. Płótno nie zmienia `Elementów` samo: oddaje zmiany
funkcji `wykonaj`, skąd przez [historię](#cofnij-i-ponów) trafiają do rozmowy, a rysuje to, co `Elementy` zgłoszą jako zmienione.

**Szukanie w obszarze** nie przegląda całej pamięci, w której bywa kilkadziesiąt tysięcy elementów. `Elementy` prowadzą spis
według kawałków (`spisKawalkow.ts`) i zmieniają go razem z elementem, w jednej funkcji `popraw`. Ze spisu korzystają rysowanie,
gumka, przyjmowanie kawałków i ich zapominanie. Element w ponad 64 kawałkach ma w nim jeden wspólny wpis.

Kształt elementów i zmian opisuje
[PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#elementy-i-zmiany).

**Cztery warstwy** to elementy `canvas`, jeden nad drugim: kropki, gotowe elementy, [ruszane](#zaznaczanie) i ruch na żywo.
Każda rysuje się tylko po zmianie, a od nowa najwyżej raz na klatkę. Ruszane widać tylko w trakcie
przesuwania i zmiany rozmiaru.
W warstwie na żywo leżą też [ślady lasera](#laser) i [ramki zaznaczania](#zaznaczanie). Nowy element leży nad pozostałymi,
więc warstwa gotowych tylko go dorysowuje i gęsta tablica nie przycina się przy rysowaniu. Po zmianie lub usunięciu elementu rysuje od nowa prostokąt,
w którym coś się zmieniło, a po zmianie kolejności tylko wtedy, gdy element minął inny, z którym się styka. Zmiany poza ekranem, na przykład w rzędzie zapasu, niczego nie odświeżają. Nad płótnami leżą
[cudze kursory](#kursory).

**Kropki** leżą co 30 jednostek. `tlo.ts` rysuje je od razu w pikselach płótna, z układu podanego przez `widok.ts`, bo
wielkie współrzędne płótno zaokrągla i daleko od początku kropki by drgały.

**Napisów na ekranie tablicy nie da się zaznaczyć** poza polami i oknami dialogowymi, bo przeglądarka zaczęłaby je
przeciągać i przerwała rysowanie albo przesuwanie.

**Współrzędne** elementów i narzędzi dotyczą tablicy, a nie ekranu. Przelicza je wyłącznie `widok.ts`.

**Kreska jest krzywą** poprowadzoną przez środki odcinków między punktami. Regułę opisuje
[PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#kreska), a liczy ją wyłącznie `krzywa.ts`:
z niej korzystają rysowanie, gumka i usuwanie zbędnych punktów.

Linię pena i odległość od gumki liczy się z krótkich odcinków. `krzywa.ts` połowi łuki tylko tam, gdzie sięgają
rysowanego obszaru albo gumki, i przestaje, gdy odcinków jest bardzo dużo. Dzięki temu cudza kreska o ogromnych łukach nie
zatrzymuje karty, a zwykła wygląda tak samo.

**Ołówek** pomija punkty bliższe niż 3 px od poprzedniego, chyba że zmienił się nacisk, bo mysz podaje całe piksele i wolny
ruch dawałby schodki. Po puszczeniu dodaje ostatnie miejsce wskaźnika, a `uproszczenie.ts` usuwa punkty, bez których krzywa
przesuwa się najwyżej o 0,2 px.

**Zakreślacz** prowadzi kreskę tym samym kodem co ołówek (`narzedzia/prowadzenieKreski.ts`), ale pomija nacisk pena, więc ma
wszędzie stałą szerokość. Dla serwera to zwykła kreska, tylko szersza i z kryciem 40%.

**Prostokąt i koło** (`narzedzia/ksztalty.ts`) rozciągają się między miejscem naciśnięcia a wskaźnikiem, a z Shiftem mają równe
boki. Shift działa od razu, bez ruchu myszy. Dopóki wskaźnik jest najwyżej 5 px od początku, nic nie widać i puszczenie nic nie
dodaje, więc powrót do początku to rezygnacja. Inni widzą kształt dopiero po puszczeniu. Kształt bez wypełnienia trafia się
tylko w jego linię, żeby dało się sięgnąć do tego, co leży pod nim, a wypełniony także we wnętrze. Nacisk pena go nie zmienia.

**Linia i strzałki** (`narzedzia/strzalki.ts`) biegną od miejsca naciśnięcia do wskaźnika. To jeden rodzaj elementu, a różni je
pole `groty`. Przeciąganie, próg 5 px i rezygnacja są wspólne z kształtami, w `narzedzia/rozciaganie.ts`. Z Shiftem koniec jest
rzutem wskaźnika na najbliższy kierunek co 45 stopni. Wymiary grotu i obrys podaje [protokół](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#strzałka), a liczy
je `rodzaje/strzalka.ts`. Trafia się w linię i w widoczny grot.

**Nacisk pena** zwęża linię najwyżej do 0,35 grubości. Pen, który przy naciśnięciu podaje dokładnie 0,5, nie mierzy nacisku
(tak każe Pointer Events), więc cała kreska ma stałą grubość, jak mysz i palec.

**Krycie** nakłada się raz na cały element: `krycie.ts` rysuje go najpierw w pełnym kryciu na pomocniczym płótnie. Dlatego
linia pena może powstawać z wielu małych wypełnień. Jedno duże trwałoby przy długiej kresce dłużej niż klatka.

**Kreska w trakcie rysowania** odświeża tylko fragment z nowymi punktami i trzema poprzednimi, bo nowy punkt zmienia
też koniec narysowanej krzywej. Narzędzie podaje go w `pokazNaZywo` razem z elementem. Nowe punkty dopisują się do tej samej
kreski, a `rodzaje/kreska.ts` tworzy tylko łuki, które sięgają odświeżanego fragmentu. Przy pozostałych punktach tylko dodaje
liczby, więc ruch kosztuje prawie tyle samo na początku kreski i po kilkunastu tysiącach punktów.

**Bardzo długa kreska** może po usunięciu zbędnych punktów mieć ich nadal ponad 3000, a tyle najwyżej mieści jeden element,
bo wiadomość ma limit 64 KB. Kreska ołówka dzieli się wtedy na kilka elementów. Stykają się w środku odcinka, gdzie i tak
łączą się dwa łuki, więc styku nie widać, a gumka usuwa tylko dotkniętą część. Półprzezroczyste części byłyby w miejscu styku
ciemniejsze, więc kreska zakreślacza zostaje jednym elementem: usuwanie punktów powtarza się z dwa razy większą
tolerancją, aż się zmieści.

**Gumka** usuwa całe elementy. Ruch od naciśnięcia do puszczenia to jedna lista zmian, a po pustym miejscu żadna. Dotknięte
elementy znikają od razu tylko na moim ekranie: gumka podaje ich identyfikatory w `ukryj`, a płótno pomija je
przy rysowaniu, dopóki ruch trwa.
`Elementy` zmieniają się dopiero po puszczeniu, więc ruch przerwany drugim palcem nie zostawia śladu. Jedno przeciągnięcie
usuwa najwyżej 1000 elementów, bo tyle mieści wiadomość, a pozostałe zostają widoczne.

### Zaznaczanie

Narzędzie `narzedzia/zaznaczanie.ts` korzysta tylko ze [wspólnych funkcji](#nowy-rodzaj-elementu) elementów. O rodzaj pyta w jednym
miejscu: podwójne kliknięcie otwiera [tekst](#tekst) do poprawy. Poza [zmianą rozmiaru](#zmiana-rozmiaru) Shift liczy się z chwili naciśnięcia,
a ruch do 5 px to jeszcze kliknięcie, żeby drżenie ręki nie ruszało elementu. To ten sam próg, co przy
[kliknięciu, które coś zamyka](#kliknięcie-które-coś-zamyka).

| Działanie | Skutek |
|---|---|
| klik w element albo w puste | zaznacza tylko najwyższy pod wskaźnikiem albo odznacza wszystko |
| Shift i klik w element albo w puste | dodaje go lub odejmuje albo nic nie robi |
| ciągnięcie od niezaznaczonego elementu | zaznacza tylko jego i przesuwa |
| ciągnięcie od zaznaczonego albo z wnętrza wspólnej ramki | przesuwa wszystkie zaznaczone. W cienką kreskę trudno trafić, więc wystarczy ramka. |
| ciągnięcie za uchwyt zaznaczonej samej strzałki | [przesuwa jeden koniec](#końce-linii-i-strzałki) |
| ciągnięcie za uchwyt ramki | [zmienia rozmiar](#zmiana-rozmiaru) wszystkich zaznaczonych. Uchwyt ma pierwszeństwo przed elementem pod nim i przed Shiftem. |
| klik w uchwyt | zaznacza element pod spodem, a gdy nic tam nie ma, nic nie robi |
| ciągnięcie od pustego poza ramką | ramka wybierania: zaznacza to, co leży w niej w całości |
| Shift i ciągnięcie skądkolwiek poza uchwytem | ramka wybierania, która niezaznaczone dodaje, a zaznaczone odejmuje |

- **Zaznaczenie** to zbiór identyfikatorów w `zaznaczenie.ts`. Miejsca zna tylko `Elementy`, więc ramka idzie za cofaniem i za
  zmianami innych osób, a znika, gdy ktoś usunie element albo gdy wypadnie on z pamięci daleko od ekranu. Zaznaczenia nikt
  inny nie widzi i nie przeżywa ono odświeżenia strony.
- **Trafianie:** 6 px od wskaźnika, a gdy nic tam nie ma i jest nim palec, 22 px. Że to palec, podaje przy punkcie `wskaznik.ts`.
- **Ramka wybierania** pokazuje wynik już w trakcie ciągnięcia i zawsze liczy go od zaznaczenia sprzed niej. „W całości” znaczy, że
  mieści się w niej `obrys` elementu, razem z grubością linii.
- **Przesuwanie** nie rysuje elementów co klatkę, bo przy kilkuset trwałoby to kilka klatek. Warstwa ruszanych rysuje je raz,
  w dawnych miejscach, ale z widokiem cofniętym o przebytą drogę. Każdy następny ruch jest więc dla niej zwykłym
  [przesunięciem widoku](#przesuwanie): przesuwa gotowy obraz i dorysowuje to, co wychodzi zza ekranu. W gotowych są wtedy ukryte.
- Inni widzą nowe miejsce dopiero po puszczeniu, wszystkie elementy naraz: to jedna lista operacji
  [`przesun`](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#przesuwanie). Gdy ktoś w tym czasie przesunął ten sam element,
  wygrywa moje puszczenie, a „Cofnij” oddaje miejsce nadane przez tę osobę. Usuniętego w tym czasie nic nie przywraca.
- **Za duże zaznaczenie** wraca na miejsce i zostaje zaznaczone, a pod [panelem osób](#panel-osób) pojawia się zdanie, że elementów było
  za dużo. Lista nigdy nie dzieli się na części.
- **Odznaczają** też wybór innego narzędzia niż zaznaczanie i Escape. W trakcie ruchu Escape, drugi palec i cofnięcie tylko go przerywają:
  przesuwanie i zmiana rozmiaru oddają dawny stan, a ramka wybierania zaznaczenie sprzed niej.
- **Wygląd** jest w `ramkaZaznaczenia.ts`, w pikselach płótna, jak kropki. Dzięki temu linie mają stałą grubość przy każdym
  przybliżeniu i nie drgają daleko od początku tablicy. Przy co najmniej dwóch zaznaczonych, a w trakcie wybierania zawsze, każdy
  ma też cienką obwódkę, bo wspólna ramka nie mówi, czy element w jej środku jest zaznaczony. Na czas wybierania znika
  wspólna ramka, a na czas przesuwania i zmiany rozmiaru obwódki.

Kursor `move` pokazuje, że naciśnięcie złapie element: nad nim i we wnętrzu ramki, ale nie z Shiftem i nie palcem.
Nad uchwytem kursor pokazuje kierunek ciągnięcia (`nwse-resize` i podobne), a nad końcem linii `crosshair`, także z Shiftem.
Decyduje ta sama funkcja co przy naciśnięciu (`zlapie`). Wynik z naciśnięcia obowiązuje do puszczenia, a przerwane
przesuwanie go kasuje. Nad nieruchomą myszą element może zniknąć lub się pojawić: kursor nadąża przy następnym ruchu.

#### Zmiana rozmiaru

Róg zmienia szerokość i wysokość, uchwyt na boku tylko jedną z nich, a przeciwległa krawędź stoi w miejscu. Elementy skalują się
razem ze swoim położeniem, a grubość linii zostaje.

- **Które uchwyty widać**, decyduje `uchwyty.ts`, według boku ramki w pikselach ekranu. Bok jest krótki, gdy ma mniej niż 44 px albo
  nie ma na nim czego skalować, jak w wysokości poziomej linii.

  | Ramka | Uchwyty |
  |---|---|
  | oba boki długie | rogi oraz środki boków od 88 px |
  | jeden krótki | dwa, na końcach długiego |
  | oba krótkie | prawy dolny róg |
  | kropka | żadnego |

- **Łapanie:** pole uchwytu ma 20 px, a dla palca 44 px. Przy małej ramce wychodzi na zewnątrz, żeby środek został do przesuwania.
- **Shift** trzyma proporcje i działa od razu po wciśnięciu lub puszczeniu, także w trakcie ciągnięcia. Bok rośnie wtedy na drugiej
  osi symetrycznie. Tak samo zachowuje się całe zaznaczenie, w którym jest rodzaj ze znacznikiem `trzymaProporcje`.
- **Najmniejszy rozmiar** to 8 px ekranu bez grubości linii, a dla mniejszych elementów ich rozmiar z chwili naciśnięcia. Z zachowaniem
  proporcji pilnuje tego dłuższy bok. Zaznaczenia nie da się więc odwrócić.
- **Liczenie** jest w `skalowanie.ts`. Każdy ruch liczy się od elementów z chwili naciśnięcia, więc zaokrąglenia się nie sumują.
  Część sztywną obrysu, czyli grubość linii, poznaje po elemencie ściśniętym do zera i dlatego nie sprawdza rodzaju.
- **Rysowanie:** elementy rysują się w każdej klatce od nowa, bo rozciągnięty obraz miałby złą grubość linii. Tyle krótkich kresek, ile
  mieści jedna wiadomość (do 190), rysuje się prawie płynnie: na ekranie 1920×1080 bez karty graficznej klatka trwa średnio 19 ms.
  Przy 500 trwa 38 ms, ale takiej zmiany i tak nie da się zapisać.
- **Zapis** po puszczeniu to jedna lista operacji `zmien` z całymi elementami, więc [za duże zaznaczenie](#zaznaczanie) zdarza się
  dużo wcześniej niż przy przesuwaniu. Ile elementów się mieści, mówi
  [protokół](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#przesuwanie).

#### Końce linii i strzałki

Linia lub strzałka zaznaczona sama nie ma ramki, tylko dwa kółka na przedłużeniu linii, 8 px ekranu za końcami. Ciągnięcie kółka
przesuwa jeden koniec o drogę wskaźnika, a drugi stoi. W zaznaczeniu z innymi elementami obowiązuje zwykła ramka. Robi to
`konceLinii.ts` dla każdego rodzaju elementu, który ma [`konce`](#nowy-rodzaj-elementu).

- **Łapanie:** promień 10 px, a dla palca 22 px. Środkowa jedna trzecia linii zawsze przesuwa całość, także gdy kółka są tuż obok.
  Puste miejsce obok linii niczego nie łapie, choć leży w jej obrysie.
- **Shift** prostuje co 45 stopni względem drugiego końca.
- **Najbliżej** drugiego końca zatrzymuje się 8 px ekranu, w stronę wskaźnika. Krótszej strzałki nie da się już skrócić.
- Podgląd, przerwanie i zapis są te same co przy [zmianie rozmiaru](#zmiana-rozmiaru).

#### Skróty na zaznaczeniu

Ctrl znaczy też Cmd. Skutki są w `dzialaniaNaZaznaczeniu.ts`, wspólnym dla skrótów i [panelu zaznaczenia](#panel-zaznaczenia).

| Klawisz | Skutek |
|---|---|
| Delete, Backspace | usuwa zaznaczone |
| Ctrl+C | zapamiętuje zaznaczone |
| Ctrl+V | wkleja kopie i je zaznacza albo [dodaje obraz](#dodawanie) ze schowka systemu |
| Ctrl+D | wstawia kopie obok zaznaczonych i je zaznacza; schowka nie rusza |
| Ctrl+] | przenosi zaznaczone nad wszystkie inne |
| Ctrl+[ | przenosi zaznaczone pod wszystkie inne |
| Ctrl+A | zaznacza elementy widoczne na ekranie |

- **Ctrl+A bierze tylko to, co widać**, choćby częściowo, także pod panelami. Przeglądarka zna tylko wczytane kawałki, więc nie
  może zaznaczyć całej tablicy. Tego, co wczyta się później, nie dokłada.
- **Schowek elementów** to pamięć otwartej tablicy: znika po odświeżeniu i wyjściu z tablicy. Wklei je także po usunięciu
  oryginałów.
- **Schowek systemu** rozstrzyga, co wkleić. Skopiowanie elementów zapisuje w nim znacznik `application/x-kreda`, bez treści
  rysunku, który zastępuje to, co tam było. Jeśli więc przy wklejaniu jest tam obraz, skopiowano go później i to on wygrywa.
  W każdym innym przypadku wklejają się elementy. Dlatego `schowek.ts` słucha zdarzeń `copy` i `paste`, a nie klawiszy.
  Sprawdzone w Chromium; Firefoksa i Safari nie sprawdzaliśmy.
- **Kopie** mają nowe identyfikatory, leżą nad resztą i zachowują wzajemną kolejność. Są o 24 px ekranu w prawo i w dół od
  zaznaczonych (Ctrl+D) albo od ostatniego wklejenia (Ctrl+V, za pierwszym razem od miejsca skopiowania). Gdy środek
  wklejanych wypadłby tam poza ekranem, trafiają na środek ekranu. Widok się nie rusza.
- Przytrzymane Ctrl+V wkleja raz.
- Ctrl+A i Ctrl+V działają przy każdym narzędziu i przełączają na zaznaczanie, żeby ramkę dało się złapać.
- **Na wierzch i pod spód:** zaznaczone zachowują wzajemną kolejność i zostają zaznaczone. Wysyłane są
  [same identyfikatory](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#kolejność), a miejsce wybiera serwer. Do
  potwierdzenia `Elementy` nadają tymczasowe, dalej od zera niż wszystkie z serwera. Każde naciśnięcie trafia do historii, także gdy
  nic nie zmienia, bo przeglądarka zna tylko wczytane kawałki i nie wie, czy coś leży wyżej. Naraz da się przenieść około 500
  elementów, bo w jednej wiadomości musi się zmieścić także [dłuższe od przeniesienia cofnięcie](#rozmowa-na-żywo).
- Usunięcie, zmiana kolejności i kopie to po jednej liście zmian, więc jedno „Cofnij”. Gdy się nie mieści w wiadomości, nic
  się nie zmienia, zaznaczenie zostaje, a pod panelem osób pojawia się to samo zdanie co przy przesuwaniu.
- W trakcie ruchu wskaźnikiem te skróty nic nie zmieniają.

#### Panel zaznaczenia

Powielanie, zmiana kolejności i usuwanie mają też przyciski, bo na telefonie i tablecie nie ma skrótów. Kopiowanie i wklejanie zostają przy
skrótach.

- **Kiedy widać:** gdy wybrane jest zaznaczanie i coś jest zaznaczone. Płótno zgłasza ekranowi (`poCzyZaznaczono`) tylko
  zmianę między „nic” a „coś” oraz zmianę grotów i kolorów zaznaczonych kształtów, więc przesuwanie nie odświeża
  paneli. W trakcie ramki wybierania nie zgłasza nic, żeby panel nie migał i nie zasłaniał miejsca, które właśnie obejmuję.
- **Groty:** gdy zaznaczone są same linie i strzałki, drugi rząd zmienia im groty, wszystkim naraz i jednym cofnięciem.
  Wciśnięty jest przycisk tego, co mają wszystkie, a przy różnych żaden. O zmianie wspólnych grotów, także po cofnięciu i cudzej,
  płótno mówi osobno (`poGrotach`), a liczy je `groty.ts`.
- **Obrys i wypełnienie:** gdy zaznaczony jest choć jeden kształt, panel ma też [te dwa rzędy](#obrys-i-wypełnienie). O kolorach
  kształtów płótno mówi w `poKsztaltach`, a liczy je `czesciKsztaltow.ts`.
- **Dodatkowe rzędy** stoją nad działaniami, gdy pasek jest poziomy, a pod nimi, gdy pionowy, więc „Usuń” się nie rusza.
- **Miejsce** jest to samo co [paneli rysowania i kształtów](#panel-rysowania) (klasa `panel-przy-pasku`); nigdy nie widać dwóch
  naraz. Stoi w nim na stałe, więc nie zasłania ramki i nie ucieka przy przesuwaniu tablicy.
- **Klawiatura:** Tab idzie do niego z przycisku „Zaznaczanie”. Gdy panel albo rzędy obrysu i wypełnienia znikają z fokusem w
  środku, fokus wraca na ten przycisk. Przytrzymany Enter naciska tylko raz.
- **Kreska przed „Usuń”** oddziela go od „Pod spód”, żeby palec nie usuwał przez pomyłkę.

### Obrazy

Element „obraz” to prostokąt i skrót pliku ([PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#obraz)).
Rodzaj ma `trzymaProporcje`, więc zaznaczenie z obrazem zawsze zmienia rozmiar proporcjonalnie.

#### Dodawanie

Przycisk „Obraz”, przeciągnięcie pliku nad stronę i Ctrl+V prowadzą do tej samej kolejki, `src/obrazy/dodawanie.ts`. Ekran od
razu przechodzi na zaznaczanie, a tablicy można w tym czasie normalnie używać. Każdy plik przechodzi po kolei:

1. **Przygotowanie** (`przygotowanie.ts`): format po zawartości, dekodowanie, [zmniejszenie zdjęcia](#zmniejszanie) albo
   wycięcie [metadanych](#metadane), limit rozmiaru gotowego pliku i skrót. Zły plik nie jest wysyłany.
2. **Wysłanie** (`src/polaczenie/obrazy.ts`), chyba że osoba
   [ma go już na którejś tablicy](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#obrazy). Zmniejszone zdjęcie
   poznajemy też po skrócie oryginału: gdy serwer wskaże plik z innej przeglądarki, pobieramy go i to on trafia na tablicę.
   Postęp to prawdziwie wysłane bajty, dlatego używamy tu `XMLHttpRequest`: `fetch` ich nie podaje.
3. **Wstawienie** dopiero po przyjęciu pliku przez serwer, jako zwykłe `dodaj` z własnym „Cofnij”. Miejsce i rozmiar liczy
   `src/tablica/miejsceObrazu.ts`: środek ekranu z tej chwili, piksel pliku to jednostka tablicy, ale najwyżej 60% szerokości
   i wysokości ekranu. Następne z kilku plików leżą po 24 px dalej. Nowy obraz jest zaznaczony, chyba że osoba wzięła
   w tym czasie inne narzędzie albo coś przeciąga.

- **Błąd** jednego pliku nie zatrzymuje następnych, ale brak połączenia kończy kolejkę. Zdania są w `zdania.ts`; tylko powód
  odmowy 422 podaje serwer. O braku sesji i dostępu mówią całe ekrany.
- **„Anuluj” i wyjście z tablicy** przerywają obecny plik i porzucają następne.
- Przy otwartym oknie dialogowym przeciągnięty plik nie jest dodawany, ale strona i tak go przyjmuje, bo inaczej przeglądarka
  otworzyłaby go zamiast tablicy.

#### Zmniejszanie

Obraz o dłuższym boku ponad 2560 px jest zapisywany od nowa w tym samym formacie, już obrócony i z tym bokiem równym
2560 px. PNG i WebP zachowują przezroczystość. Limit 10 MB dotyczy tego, co wyjdzie, więc większe zdjęcie też się dodaje.
Mniejsze obrazy nie są zapisywane od nowa, więc nie tracą jakości. GIF idzie zawsze bez zmian, bo straciłby animację;
animowany PNG i WebP ponad 2560 px zostają z jedną klatką, tą, którą i tak pokazuje tablica.

Przeliczanie pikseli i zapis robi osobny wątek (`zmniejszanie.worker.ts`), który dostaje zdekodowaną bitmapę: w wątku strony
zatrzymywałyby rysowanie na ułamek sekundy.

#### Metadane

Dane o zdjęciu nie opuszczają przeglądarki. Zmniejszony plik ma same piksele. Z obrazu JPEG, PNG i WebP, który nie jest
zmniejszany, zostaje tylko to, od czego zależy wygląd, a z EXIF sam obrót (`metadane.ts`). Znika też to, co telefon dopisuje
za końcem zdjęcia, na przykład film. Bajty są wycinane, więc ten sam plik zawsze ma ten sam skrót.

#### Pokazywanie

Plikami w pamięci zarządza `src/tablica/bitmapy.ts`. Zanim plik się pobierze, element rysuje się jako szare pole.

- **Pobiera się tylko to, co widać:** o plik prosi dopiero rysowanie elementu. Obraz, który właśnie dodałem, nie wraca z serwera.
- **Bitmapa** jest zdekodowana raz i zmniejszona o połowę tyle razy, żeby miała na ekranie od jednego do dwóch pikseli na piksel.
  Dekodowanie w każdej klatce zatrzymywałoby przesuwanie. Po zmianie przybliżenia powstaje nowa, a do tego czasu widać poprzednią.
  Pliki dekodują się po jednym, bo zdjęcie w pełnym rozmiarze zajmuje przy tym nawet 200 MB.
- **Limit pamięci:** wszystkie bitmapy razem mają najwyżej 67 108 864 piksele (`LIMIT_PIKSELI` w `wielkoscBitmap.ts`), czyli 256 MB,
  niezależnie od liczby obrazów oraz rozmiaru plików i elementów. Gdy potrzeba więcej, największe są zmniejszane mocniej i widać
  je mniej ostro, a mniejsze zostają bez zmian. Miejsce zwalnia się, zanim dojdzie nowa bitmapa. Ponad limit wychodzi tylko
  jeden plik, który właśnie się dekoduje.
- **Z pamięci znikają** obrazy, które odeszły dalej niż o jeden rząd kawałków od widocznych. Usunięty element liczy się tam,
  gdzie był, więc po „Cofnij” widać go od razu.
- **Nieudane pobranie** zostawia szare pole. Następna próba jest po powrocie połączenia albo gdy obraz znów wejdzie na ekran.
- [Polityka treści](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#ochrona) nie pozwala na `blob:`
  w `<img>`, dlatego obraz powstaje przez `createImageBitmap`.

### Tekst

Element „tekst” ([PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#tekst)) powstaje i zmienia się
w polu nad płótnem. Litery rysuje zawsze płótno, także w trakcie pisania, funkcją z `src/tablica/pismo.ts`. Pole ma litery
przezroczyste: daje tylko karetkę, zaznaczanie, podpowiedź i klawiaturę telefonu. Dlatego po zakończeniu nic nie skacze,
a wpisany HTML nie trafia na stronę.

| Miejsce w `src/tablica/` | Za co odpowiada |
|---|---|
| `narzedzia/tekst.ts` | co otwiera kliknięcie: nowe pole albo tekst, w który trafiono |
| `pisanie.ts` | kiedy pole jest otwarte i jaka zmiana z niego wychodzi |
| `edytor/` | pole (`pole.ts`), pomiar liter i karetki, oczyszczanie wpisanego tekstu, wolne miejsce dla karetki |
| `czcionka.ts` | pobieranie Open Sans z własnego adresu |

- **Folder `edytor/` i czcionka** nie są w kodzie, który pobiera każdy. Przychodzą po wybraniu „Tekst” albo zaznaczeniu
  tekstu, a sama czcionka także wtedy, gdy na ekranie jest tekst. Do tego czasu tekstów nie widać, a gdy czcionki nie da się
  pobrać, rysują się krojem zapasowym. Kliknięcie przed końcem wczytywania otwiera pole, gdy tylko się da, chyba że osoba
  zdąży nacisnąć cokolwiek innego na stronie albo przejść tam klawiaturą. Po nieudanym następne kliknięcie próbuje jeszcze raz.
- **Pisanie kończy** wyjście z pola: kliknięcie obok, Escape, Tab albo inny przycisk. Przełączenie na inne okno nim nie jest.
  Wyjście z tablicy najpierw zapisuje tekst. Zamknięcie lub odświeżenie karty w trakcie pisania go gubi.
- **Na tablicę trafia** najwyżej jedna zmiana. Nietknięty tekst nic nie wysyła, a sama spacja i puste wiersze liczą się jako
  pusty: nowy znika, a poprawiany jest usuwany.
- **Gdy ktoś w tym czasie** przesunie poprawiany tekst, pole idzie za nim. Gdy go usunie, napisana treść zapisuje się jako
  nowy element. O usunięciu mówią `Elementy`, a gdy karta je przegapiła, serwer odrzuca poprawkę i dopiero wtedy powstaje
  nowy element. Tekst tylko zapomniany po odjechaniu daleko zmienia się zwyczajnie i da się to cofnąć.
- **Skróty** w polu należą do niego, więc „Cofnij” i „Ponów” są wtedy niedostępne. Kółko nad polem rusza tablicę.
- **Karetka** nie chowa się pod panelami ani klawiaturą telefonu: `wolneMiejsce.ts` liczy, o ile przesunąć tablicę. Po zamknięciu
  klawiatury widok zostaje.
- **Litery pola** mają co najmniej 16 px, bo przy mniejszych iOS przybliża stronę. Mniejsze powstają przez skalowanie pola,
  a zmienna CSS `--skala` utrzymuje stałą grubość ramki.
- **Szerokość** liter mierzy się zawsze w jednej wielkości i skaluje, więc nie zależy od przybliżenia.

### Laser

Przycisk „Laser” ma pod ikoną pasek w kolorze osoby. Narzędzie `narzedzia/laser.ts` niczego na tablicy nie zmienia: podaje punkty, a `slady.ts` składa z nich świecące linie
w kolorze osoby i pilnuje ich czasu. Ślady żyją tylko tam, więc nie ma ich w `Elementach`, historii ani bazie, a po
odświeżeniu nic nie zostaje.

- Punkt świeci 2 s od narysowania albo odebrania, a przez ostatnie 1,2 s zwęża się do zera, więc ślad gaśnie od ogona.
- Linia to rdzeń w kolorze osoby i białe światło w jego środku, o szerokości w pikselach ekranu, taką samą przy każdym
  przybliżeniu. Maluje je `malowanieSladow.ts`, pełnymi kolorami wprost na warstwie na żywo: półprzezroczysta warstwa
  nakładana w każdej klatce gubiłaby klatki na komputerze bez karty graficznej.
- Naciśnięcie zawsze zaczyna nową linię, więc kliknięcie w to samo miejsce świeci od nowa.
- Klatki idą tylko, dopóki coś świeci.
- Cofnięcie w trakcie świecenia działa na tablicy jak zwykle, bo narzędzie ma znacznik `tylkoPokazuje`.
- Ślad innej karty znika od razu, gdy ona wychodzi albo gdy tracę połączenie. Mój działa także bez połączenia i nie czeka
  na wysłanie. Z jednej karty widać najwyżej 5000 żywych punktów.

### Cofnij i ponów

`src/tablica/historia.ts` pamięta działania z otwartej karty, bez limitu i tylko do odświeżenia strony. Działanie to jedna
kreska, kształt lub strzałka, jeden napisany albo poprawiony tekst, jeden ruch gumką, jedno przesunięcie, zmiana rozmiaru, końca lub grotów, usunięcie,
przeniesienie na wierzch lub pod spód, wklejenie albo powielenie. Zanim je wykona, pyta `Elementy` o listę odwrotną,
a cofnięcie wysyła ją jak każdą inną zmianę.
Dlatego historia nie zna rodzajów elementów, a cofnięcie widzą wszyscy.

- Odwrotnością usunięcia jest [przywrócenie](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#przywracanie) po samym
  identyfikatorze: wygląd, autora i kolejność pamięta serwer. `Elementy` też pamiętają ostatni stan z serwera tego, co
  sam zmieniałem, więc przywrócony element widać od razu. Moje niepotwierdzone zmiany zawsze nakładają na niego od nowa, więc
  po odrzuceniu jednej z nich nic z niej nie zostaje.
- Odwrotność zmiany kolejności podaje cofaną listę, a nie numer miejsca. Dzięki temu da się ją cofnąć i ponowić także bez połączenia,
  gdy numeru jeszcze nie ma. Jak długo serwer pamięta dawne miejsca, mówi
  [protokół](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#kolejność).
- Historia pomija to, czego [serwer nie przyjął](#rozmowa-na-żywo). Każdą listę z działania śledzi osobno, bo serwer może
  przyjąć tylko część z nich. Po odrzuceniu samego wykonania lista znika z historii, więc „Cofnij” dotyczy reszty działania,
  a gdy nic z niego nie zostało, wcześniejszego.
- Odrzucone cofnięcie lub ponowienie rysowania i gumki nie zmienia stanu listy, więc można je powtórzyć. Działanie wraca na
  dawne miejsce, pod nowsze. Gdy odrzucona była tylko część cofnięcia, „Cofnij” je kończy, a „Ponów” przywraca to, co zdążyło
  zniknąć.
- Gdy ktoś usunął element albo serwer odrzucił jego dodanie, cofnięcie i ponowienie jego przesunięcia lub zmiany kolejności
  nic nie zmienia i nic nie wysyła, a następne „Cofnij” dotyczy wcześniejszego działania. Przy kilku elementach dotyczy to tylko usuniętych. O takich usunięciach pamiętają `Elementy`,
  osobno od zapominania po odejściu daleko: przesunięcie zapomnianego elementu nadal można cofnąć.
- Karta może o usunięciu nie wiedzieć, bo nie miała połączenia albo nie patrzyła na to miejsce. Wtedy taki element pomija
  serwer, a pozostałe wracają.
- Gdy serwer odrzuci cofnięcie przesunięcia, powtórka też by się nie udała, więc to działanie znika z historii.
- Nowe działanie kończy możliwość ponowienia wcześniejszych, nawet jeśli serwer je potem odrzuci.
- Cofnięcie w trakcie rysowania, ruchu gumką lub przesuwania elementu przerywa tylko ten ruch, a ponowienie nic wtedy nie robi.
  U innych przerwana kreska znika od razu, bo karta wysyła
  [`porzuc`](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#od-przeglądarki). Tak samo jest po przerwaniu
  drugim palcem.
- Skróty, razem z Escape do [odznaczania](#zaznaczanie) i [skrótami na zaznaczeniu](#skróty-na-zaznaczeniu), są w
  `src/tablica/skroty.ts`. W polu do pisania i przy każdym otwartym
  oknie dialogowym należą do przeglądarki.

### Kliknięcie, które coś zamyka

Gdy w chwili naciśnięcia płótna otwarty jest [panel rysowania lub kształtów](#panel-rysowania) albo fokus ma pole do pisania
([nazwa tablicy](#nazwa-tablicy) lub [tekst](#tekst)), samo kliknięcie tylko je zamyka. Narzędzie rusza dopiero, gdy wskaźnik odejdzie dalej niż
5 px ekranu, i dostaje wtedy cały ruch od miejsca naciśnięcia. Narzędzia i gesty, które przesuwają widok, działają od razu.

O tym, co jest otwarte nad płótnem, wie ekran: `wskaznik.ts` pyta go przez `zamknijOtwarte`, a ekran w tej samej funkcji
zamyka panel. Czekanie i próg są w `narzedzia/przeciaganie.ts`, więc narzędzia nic o tym nie wiedzą.

Po dotknięciu palcem przeglądarka tworzy jeszcze `click` w tym samym miejscu. Trafiłby w przycisk, który właśnie się pod
palcem pojawił, np. „Usuń”, więc `wskaznik.ts` zatrzymuje go w `touchstart`. Wyjątkiem jest dotknięcie, gdy fokus ma pole
do pisania: pole traci go i zapisuje się dopiero razem z tym kliknięciem.

### Przesuwanie

Tablicę przesuwają: narzędzie Łapka, środkowy przycisk myszy, spacja z lewym przyciskiem, dwa palce oraz kółko
i gładzik. Środkowy przycisk, spacja i palce używają tej samej ręki co Łapka (`narzedzia/lapka.ts`), a wybrane narzędzie
się nie zmienia. Które zdarzenie należy do kogo, rozstrzyga wyłącznie `wskaznik.ts`:

- drugi palec przerywa to, co robi pierwszy, a gest trwa do podniesienia ostatniego palca,
- przesuwanie kończy się też po utracie fokusu i przy ruchu bez wciśniętego przycisku, gdy puszczenie nie dotarło,
- samo kółko przesuwa, z Ctrl lub Cmd [przybliża](#przybliżanie), a w trakcie rysowania i przeciągania nic nie robi.

Kursor wynika z dwóch atrybutów, które płótno ustawia na swoim kontenerze: `data-przesuwanie` (`mozna` albo `trwa`)
i `data-mozna-zlapac` przy [zaznaczaniu](#zaznaczanie) (`element` albo kierunek uchwytu). Pierwszy ma pierwszeństwo.

Narysowanie gęstego ekranu od nowa trwa dłużej niż klatka, więc przy przesuwaniu warstwa kopiuje gotowy obraz o całe
piksele i rysuje tylko odsłonięte paski. Dlatego `widok.ts` zaokrągla przesunięcie widoku do pikseli ekranu.

Kopia powstaje na zapasowym płótnie, które zastępuje poprzednie, bo rysowanie płótna na nim samym trwa dwa razy dłużej.
Płótno może więc zniknąć ze strony w trakcie gestu i dlatego nie łapie wskaźnika: zdarzenia dostaje jego kontener.

### Przybliżanie

Zakres i progi przycisków są w `widok.ts`. Przybliżyć można tak:

| Sposób | Co zostaje na miejscu |
|---|---|
| kółko z Ctrl lub Cmd, rozsuwanie palców na gładziku | punkt tablicy pod kursorem |
| dwa palce na ekranie (także przy przesuwaniu) | punkt złapany między palcami, który idzie za ich środkiem |
| przyciski „Oddal” i „Przybliż” | środek płótna. Skaczą do najbliższego progu. |

- Po zmianie przybliżenia warstwy rysują się od nowa, bo rozciągnięty obraz byłby nieostry.
- Odległość palców liczy się po `touchmove`, czyli gdy znane są nowe miejsca wszystkich naraz.
- React dostaje tylko zaokrąglony procent i tylko wtedy, gdy się zmieni.
- Ctrl z kółkiem nie powiększa strony także nad panelami: zatrzymuje to słuchacz na `#Board`, który zakłada `useTablica.ts`.
  Skróty Ctrl +, Ctrl − i Ctrl 0 zostają przeglądarce.
- **Znane ograniczenie:** Safari na Macu zgłasza rozsuwanie na gładziku własnymi zdarzeniami, a nie jako kółko z Ctrl.
  Płótno ich nie obsługuje i nie zostało to sprawdzone na takim sprzęcie.

### Przejście do obszaru

Do wskazanego obszaru tablicy prowadzi funkcja płótna `pokazObszar`. O tym, dokąd i kiedy rusza się widok, decyduje wyłącznie
`src/tablica/ruchWidoku.ts`: tylko on zmienia widok i ogłasza obszar, procent i to, czy można wrócić.

Cel liczy `widokNaObszar` w `widok.ts`: środek obszaru trafia na środek ekranu, a przybliżenie jest największym, przy którym
widać cały obszar. Gdy wymagałoby to wyjścia poza zakres, zostaje jego granica i ten sam środek. Procent może więc wypaść między
progami przycisków.

- Drogę i animację ma `przejscie.ts`. Przejście trwa 300 ms niezależnie od odległości: z daleka zaczyna się 1,5 przekątnej ekranu
  od celu. Przy systemowym ograniczeniu ruchu (`prefers-reduced-motion`) cel widać od razu.
- O kawałki celu prosimy na początku, a o te po drodze wcale. Procent zmienia się na końcu.
- Naciśnięcie na tablicy, kółko i przyciski przybliżania zatrzymują przejście tam, gdzie akurat jest.
- W trakcie ruchu wskaźnikiem, na przykład rysowania, przejście się nie zaczyna i nie czeka na jego koniec.

`pokazObszar` zapamiętuje też widok, z którego wyrusza, o ile płótno żadnego jeszcze nie pamięta. Po skoku obok przybliżania stoi
więc przycisk „Wróć”. Oddaje tym samym przejściem dokładnie to miejsce i przybliżenie sprzed pierwszego skoku, po czym znika,
a fokus przechodzi na panel przybliżania. Przesuwanie, przybliżanie i rysowanie po skoku go nie chowają. Miejsca powrotu nie
zapisujemy: przepada po odświeżeniu i wyjściu z tablicy. W niskim oknie od 640 px szerokości „Wróć” stoi nad przybliżaniem, bo
z lewej jest tam pasek narzędzi.

### Powrót na tablicę

Tablica otwiera się tam, gdzie ta osoba ją zostawiła. [`GET /api/tablice/{id}`](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#ostatni-widok)
podaje środek tamtego widoku i przybliżenie, a płótno zaczyna od nich, więc o kawałki w innych miejscach wcale nie prosi. Przy
innej wielkości okna środek i przybliżenie zostają te same. Przeglądarka sama niczego nie pamięta, więc działa to na każdym
urządzeniu tej osoby.

### Podążanie za osobą

Za kim podążam, wie tylko `rozmowa.ts`. Po każdej zmianie cudzych widoków szuka celu według
[protokołu](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#podążanie) i podaje go płótnu, a ono prowadzi do niego
widok funkcją `prowadz`. Robi to `ruchWidoku.ts`, ten sam plik co przy [skoku](#przejście-do-obszaru), i tak samo liczy cel.

- Pierwsze przejście jest takie jak skok. Następne trwają 150 ms i nie hamują: widoki przychodzą co 100 ms, więc hamowanie przed
  każdym dawałoby szarpanie.
- Procent zmienia się na początku przejścia, bo zanim się ono skończy, zwykle zaczyna się następne.
- Każde przesunięcie, przybliżenie, skok i „Wróć” kończą podążanie. Płótno zgłasza je jednym sygnałem, `poRuszeniuWidoku`, zanim
  poda nowy obszar. Naciśnięcie łapką bez ruchu się nie liczy.
- Rysowanie i gumka nie kończą podążania. Widok wtedy stoi, a po puszczeniu wskaźnika dogania osobę jednym przejściem.
- Podążanie kończy się też, gdy osoba wyjdzie, a po zerwaniu połączenia samo nie wraca.
- „Wróć” oddaje miejsce sprzed podążania, na tych samych zasadach co po skoku.

### Nowy rodzaj elementu

Dodaj plik w `src/tablica/rodzaje/` i wpisz go w `rodzaje/index.ts`: do typu `ElementTablicy` i do spisu. Rodzaj daje
pięć funkcji opisanych w `rodzaje/rodzaj.ts`:

| Funkcja | Co robi |
|---|---|
| `narysuj` | rysuje element na płótnie. Dostaje też obszar, poza którym nic nie będzie widać, i `Zasoby`, czyli to, co trzeba najpierw pobrać: [bitmapy](#pokazywanie) i [czcionkę](#tekst). |
| `obrys` | podaje prostokąt, w którym element się mieści, razem z grubością linii. Poza nim nic nie może zostać narysowane, bo zostałby ślad po usunięciu. |
| `trafiony` | mówi, czy element leży nie dalej od punktu niż podany promień |
| `przesun` | zwraca element w nowym miejscu, bez zmieniania starego |
| `skaluj` | zwraca element ze skalowanym położeniem i wymiarami, ale z tą samą grubością linii. W tekście skalują się też litery. |

Rodzaj, którego nie wolno zniekształcić, ma też znacznik `trzymaProporcje`, a rodzaj będący prostą linią `konce`: zaznaczony sam
dostaje wtedy [uchwyty na końcach](#końce-linii-i-strzałki) zamiast ramki.

Rysowanie, gumka, zaznaczanie i pamięć elementów działają wtedy z nowym rodzajem bez zmian.

### Nowe narzędzie

Dodaj plik w `src/tablica/narzedzia/` i wpisz go w `narzedzia/index.ts`, a przycisk na liście w `PasekNarzedzi.tsx`.
Narzędzie to funkcja, która dostaje `Otoczenie`, czyli wszystko, co wolno jej zrobić z tablicą, i zwraca trzy funkcje
opisane w `narzedzia/narzedzie.ts`. Narzędzie, które nie zmienia tablicy, ma też znacznik: `przesuwaWidok`, gdy przesuwa
widok, albo `tylkoPokazuje`. Narzędzie, które łapie elementy, ma też `zlapie`: mówi, co złapie naciśnięcie w danym miejscu,
element czy uchwyt, i niczego przy tym nie zmienia. Z niej bierze się kursor.

| Funkcja | Kiedy |
|---|---|
| `nacisnieto` | naciśnięto przycisk myszy albo przyłożono palec lub pen |
| `przesunieto` | przesunięto wskaźnik. Dostaje wszystkie punkty od poprzedniego wywołania. |
| `puszczono` | puszczono wskaźnik albo system przerwał ruch |

## Rozmowa na żywo

Wiadomości i zasady wersji opisuje [PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#rozmowa-na-żywo).
Całe połączenie jest w `src/polaczenie/`, bez Reacta:

| Plik | Za co odpowiada |
|---|---|
| `rozmowa.ts` | składa pozostałe w całość. Jedyne wejście dla ekranu. |
| `lacze.ts` | WebSocket: kiedy uznać go za zerwany, kiedy łączyć się ponownie, a kiedy przestać |
| `kolejka.ts` | moje listy zmian, które czekają na potwierdzenie |
| `kawalki.ts` | które kawałki ma ta karta, w jakiej wersji i co z nich zapomnieć |
| `ruch.ts` | kreski w trakcie rysowania, moje i cudze |
| `laser.ts` | wysyłanie mojego śladu [lasera](#laser) |
| `widoki.ts` | na co patrzą karty: wysyłanie mojego widoku, wybór karty osoby, do której przechodzę, i celu [podążania](#podążanie-za-osobą) |
| `kursory.ts` | wysyłanie mojego [kursora](#kursory) oraz które cudze widać i jak długo |
| `niewyslane.ts` | czyje zmiany czekają i czy jakieś przepadły: tyle o rozmowach wiedzą ekrany poza tablicą |
| `obrazy.ts` | żądania HTTP o [pliki obrazów](#obrazy) |
| `protokol.ts`, `odstep.ts` | kształt wiadomości i ograniczenie, jak często je wysyłać |

- **Moja zmiana** jest na ekranie od razu i dostaje identyfikator listy. Po powrocie połączenia każda lista bez potwierdzenia
  idzie jeszcze raz z tym samym identyfikatorem, więc zapisuje się raz. Odrzucona znika z ekranu i zostaje stan serwera. Listę
  większą niż wiadomość karta odrzuca sama i od razu, także bez połączenia. Tak samo taką, której cofnięcie by się nie zmieściło:
  dawne współrzędne mogą być dłuższe od nowych, a cofnięcie zmiany kolejności podaje jeszcze identyfikator listy.
- **Cudza zmiana przed moim przesunięciem lub zmianą kolejności**, która czeka na potwierdzenie, zmienia od razu wygląd elementu,
  a miejsce zostaje moje. Element usunięty przez kogoś znika od razu. Tak samo zapisze to serwer.
- **Powtórzona lista** dostaje potwierdzenie bez kolejności elementów. Do przyjścia kawałków zostaje na ekranie, a potem
  rozstrzyga serwer, bo w międzyczasie ktoś mógł coś z niej wymazać.
- **Kawałki** widoczne i jeden rząd zapasu płótno podaje przy każdej zmianie widoku, a prośba idzie tylko wtedy, gdy zmieni się ich
  zestaw. Przeglądarka trzyma najwyżej 200 kawałków i zapomina te, na które najdawniej patrzyła, razem z elementami, które leżą
  tylko w nich. Moje niepotwierdzone zmiany zostają.
- **Cały kawałek od nowa** zastępuje poprzednią treść dopiero po ostatniej porcji. Do tego czasu stare elementy zostają, więc
  rysunek nie miga, a przerwane wczytywanie nie zabiera elementów wspólnych z sąsiednim kawałkiem.
- **Niezapisane zmiany należą do osoby, która je narysowała.** Rozmowa zna jej nick z `GET /api/tablice/{id}`, a po każdym
  połączeniu porównuje go z pierwszą wiadomością `osoby`, zanim cokolwiek wyśle. Gdy w przeglądarce zalogował się ktoś inny,
  także w drugiej karcie, rozmowa się kończy, a zmiany przepadają.
- **Cudza kreska na żywo** ma limit: z jednej karty widać najwyżej 10 kresek i 5000 przesunięć razem. Nadmiar jest pomijany,
  więc bardzo długa kreska przestaje rosnąć do chwili, gdy przyjdzie gotowa.
- **Tempo:** listy idą najwyżej co 20 ms, ruch (kreska albo laser, nigdy oba naraz) co 50 ms, a prośby o kawałki, widok i kursor co 100 ms. Limit 100 wiadomości na
  sekundę wystarcza jednej karcie: rysowanie i przesuwanie nie trwają naraz, więc wychodzi najwyżej około 90: przy rysowaniu
  listy 50, ruch 20, widok 10 i kursor 10.

### Kursory

Cudzy kursor to strzałka z nickiem w [kolorze osoby](#panel-osób), o stałym rozmiarze na ekranie. Każda karta ma swój,
a moich innych kart nie widać.

- **Wysyłanie:** miejsce podaje `wskaznik.ts` po naciśnięciu i ruchu (z palców tylko pierwszego) oraz po przesunięciu tablicy
  kółkiem lub palcami, zawsze już według nowego widoku. To samo miejsce nie idzie drugi raz. Gdy widok zmienia się przez
  [podążanie](#podążanie-za-osobą), kursor nie idzie wcale, bo jest
  [działaniem osoby](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#działanie-osoby-a-sesja) i przedłuża sesję.
- **Znikanie:** po 10 sekundach bez wiadomości, po wyjściu karty i po utracie połączenia. Kto wejdzie na tablicę, zobaczy
  nieruchomy kursor dopiero po jego następnym ruchu.
- **Rysowanie:** `src/tablica/kursory.ts` trzyma je jako elementy DOM, więc ich ruch nie rysuje od nowa płótna ani nie dochodzi do
  Reacta. Nie przyjmują myszy i leżą pod panelami. Położenie kursora liczy się od miejsca, w którym się pojawił, bo wielkie
  współrzędne CSS przycina. Po bardzo dalekim skoku kursor pojawia się od nowa, zamiast sunąć.

### Zmiany po wyjściu z tablicy

Rozmowa nie potrzebuje ekranu: po wyjściu z tablicy trwa w tle, aż serwer odpowie na wszystkie zmiany. Zamknięcie karty przed tą
chwilą poprzedza pytanie przeglądarki, także na ekranie logowania.

**Wygaśnięcie sesji i wylogowanie** tylko ją wstrzymują. Próby łączenia ustają do zalogowania w tej karcie (zalogowanie w innej jej
nie wznawia), a potem rozmowa łączy się od razu i jak zawsze najpierw sprawdza, kto jest zalogowany. Autorowi zmiany wysyłają się
z tła, a otwarta na nowo tablica dostaje je tak jak zmiany z innej karty.

**Zmiany przepadają**, gdy zalogował się ktoś inny, konto nie ma dostępu do tablicy, serwer odrzucił listę albo zabronił łączyć się
ponownie. W stanie „Rozłączono” połączyć może tylko przycisk na tablicy, więc wyjście z niej też porzuca zmiany. O każdej utracie po
wyjściu z tablicy mówi `OknoUtraty`, a gdy tablica jest otwarta, mówi o niej sama tablica.

### Stan połączenia

Kartę pod [panelem osób](#panel-osób) widać tylko przy kłopocie i w czasie wczytywania. W oknie niższym niż 640 px karta i komunikat
są zwarte, żeby razem zmieściły się nad [panelem rysowania](#panel-rysowania).

| Stan | Kiedy |
|---|---|
| Łączę… | od wejścia do pierwszej wiadomości `osoby`. Karta pojawia się po 0,4 s. |
| Połączono | jest połączenie i lista osób. Słyszy to tylko czytnik ekranu. |
| Łączę ponownie… | połączenie zerwane. Próby idą po 0,5, 1, 2, 4, 8 i dalej co 15 s, z odchyleniem do 20%, a po powrocie sieci albo osoby do karty od razu. |
| Rozłączono | serwer zamknął połączenie kodem 1008, choć dostęp nadal jest. Czeka na przycisk. |

Napis „Wczytuję rysunek…” pojawia się, gdy przez 400 ms bez przerwy brakuje treści któregoś widocznego kawałka, i znika
z jego ostatnią porcją. Nie liczy się rząd zapasu ani czekanie na różnice w kawałku, który karta już ma. Dzięki opóźnieniu
przy szybkim łączu nic nie miga. Rysować można od razu.

Zerwanie to zamknięcie połączenia, zdarzenie `offline` (od razu) albo 30 sekund bez żadnej wiadomości, także w trakcie łączenia.
Dlaczego nie wystarcza czekać na zamknięcie i co przerywa ciszę, mówi
[protokół](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#po-utracie-połączenia).

Gdy połączenie się nie otworzy albo zamknie się z kodem 1008, klient pyta `GET /api/tablice/{id}`. Odpowiedź 404 daje ekran „Nie masz
już dostępu do tej tablicy”, a 401 logowanie. Połączenie, które należy do innej osoby niż ta, która otworzyła tablicę, daje ekran
„W tej przeglądarce zalogowano inne konto”. We wszystkich trzech przypadkach próby się kończą. Po 401 wznawia je
[zalogowanie](#zmiany-po-wyjściu-z-tablicy), jeśli są niewysłane zmiany.
