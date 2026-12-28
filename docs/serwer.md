# Serwer

Program w Go z repo [KredaServer](https://github.com/Jacko0b/KredaServer/tree/rozwoj). Adresy i odpowiedzi opisuje
[PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md), a zmienne środowiska
[UMOWA.md](https://github.com/Jacko0b/KredaE2E/blob/rozwoj/UMOWA.md).

## Dzisiaj

| Miejsce | Za co odpowiada |
|---|---|
| `cmd/kreda` | [komendy](uruchamianie.md#pierwsze-konto-i-zapomniane-hasło) `konto` i `haslo`, a bez argumentów: czyta ustawienia, otwiera bazę, składa serwisy, uruchamia serwer HTTP i zamyka go po SIGTERM |
| `internal/serwer` | [tabela adresów HTTP](#kto-może-wejść) z wymaganym prawem, ciasteczko sesji, podawanie strony, przyjęcie WebSocketu, nagłówki bezpieczeństwa i odmowa zmian z obcych stron |
| `internal/konta` | hasła, spowalnianie zgadywania, sesje, tablice, zaproszenia i członkowie, przepustki |
| `internal/protokol` | kształt elementu i listy zmian, sprawdzanie danych od przeglądarki, wiadomości od serwera |
| `internal/pokoj` | [rozmowa na żywo](#pokój): kto jest na tablicy, co widzi i komu przekazać zmiany |
| `internal/obrazy` | [pliki obrazów](#obrazy) na dysku: przyjmowanie, sprawdzanie, limity i oddawanie |
| `internal/magazyn` | baza w pliku: połączenia, [migracje](dane.md#migracje), zapytania SQL, [elementy i kawałki](dane.md#elementy-i-wersje) |
| `buduj.sh` | jedyne miejsce z poleceniem budowania serwera, używane przez bramkę i Dockerfile z KredaEnvironment |

Serwer loguje osoby, tworzy tablice i pokazuje je tylko ich członkom. Właściciel zaprasza i usuwa osoby. Rysunki
serwer przyjmuje przez WebSocket, zapisuje i przekazuje innym, a pliki obrazów przyjmuje i oddaje przez HTTP.

Przy starcie serwer najpierw wykonuje migracje i wczytuje stronę, a dopiero potem przyjmuje ruch. Po SIGTERM
zamyka WebSockety, dopisuje listy zmian, które już odebrał, i czeka na trwające żądania. Ma na to wszystko razem 3 sekundy.
Potem przerywa żądania, a list, które jeszcze czekają, nie zapisuje i nie potwierdza, więc przeglądarki wyślą je ponownie.
Na końcu dokańcza zaczętą transakcję i zamyka bazę.

## Kto może wejść

Wszystkie adresy są w jednej tabeli w `internal/serwer/adresy.go`. Przy każdym stoi prawo: `kazdy`, `zalogowany`, `czlonek`
albo `wlasciciel`. Zakładanie konta jest dla każdego, bo zaproszenie z treści żądania sprawdza dopiero `konta`. Adres bez
prawa zatrzymuje start serwera. Test `cmd/kreda/dostep_test.go` przechodzi po całej tabeli bez sesji i jako obca osoba, więc
nowy adres trafia do niego sam.

Serwer liczy naraz najwyżej dwa skróty haseł, bo każdy zajmuje cały rdzeń. Konta z zaproszeń powstają po kolei i biorą
najwyżej jedno z tych miejsc, więc logowanie nie czeka na zakładanie kont. Skrót liczy się dopiero, gdy zaproszenie działa,
a nick jest wolny, i zawsze zużywa miejsce w zaproszeniu.

Członek tablicy dostaje **przepustkę** (`konta.Przepustka`): dowód, że `konta` sprawdziły, kto, na której tablicy i co może.
Inne pakiety przyjmują ją zamiast identyfikatora tablicy i nie umieją jej wypełnić, a pusta jest odrzucana.

Przepustka mówi, co było prawdą w chwili wydania. Kto trzyma otwartą tablicę, potrzebuje też kontekstu z `konta.DopokiMaPrawo`,
który kończy się w chwili usunięcia osoby albo wylogowania. Bierze go `serwer`, przyjmując WebSocket, i przekazuje pokojowi razem
z przepustką. Hasło zmienia osobna komenda, a sesja wygasa sama, więc `konta` co 20 sekund sprawdzają to w bazie.
Samo sprawdzanie nie przedłuża sesji. Pokój zgłasza każde
[działanie osoby](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#działanie-osoby-a-sesja) funkcją, którą dostał od
`serwera`, a `konta` odnotowują użycie sesji i tablicy: po pierwszym działaniu od razu, a potem przy następnym sprawdzeniu.
Gdy baza zawiedzie, kontekst kończy się z przyczyną, po której przeglądarka łączy się ponownie.

## Pokój

Wiadomości i limity opisuje [PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#rozmowa-na-żywo).

- **Pokój** to jedna otwarta tablica i jedna gorutyna, która po kolei wykonuje zlecenia kart. Tylko ona rusza listę kart i to, na co
  patrzą. Powstaje przy pierwszej osobie i znika minutę po ostatniej.
- **Karta** to jedno połączenie. Osobno czyta, wysyła, sprawdza, czy przeglądarka odpowiada, i co 10 sekund wysyła `puls`, po którym
  strona poznaje, że połączenie działa. Pokój nigdy na nią nie czeka: odkłada
  wiadomość do jej kolejki, a gdy ta jest pełna, pomija ruch na żywo albo rozłącza kartę.
- **Poczekalnia** liczy bajty we wszystkich kolejkach: karty, osoby i całego serwera. Gdy brakuje miejsca, wybiera
  osobę, na którą czeka najwięcej, i rozłącza tę z jej kart, która najdłużej nie odbiera. Czekające wiadomości mają więc stałą
  granicę, choćby takich kart było wiele i choćby od razu wracały, a osoba, która odbiera powoli, ale zajmuje mniej, zostaje.
  Zmianę, którą kilka kart widzi tak samo, pokój koduje raz i wstawia do ich kolejek, zanim zakoduje następną. Granica jest
  dobrana razem z celem pamięci dla Go w `cmd/kreda`, żeby cały serwer mieścił się w 60 MB.
- **Odrzucona karta**, na przykład ponad limit kart osoby, dostaje powód i chwilę na odpowiedź. Tak żegnanych jest naraz
  najwyżej 20, a następnym serwer od razu zrywa połączenie. Bez tego osoba, której karty wciąż wracają, zajmowałaby tym więcej
  pamięci, im szybszy jest komputer.
- **Lista zmian** czeka na zapis w gorutynie autora, więc baza nie wstrzymuje ruchu na żywo. Jedna tablica zapisuje i ogłasza listy
  po kolei, dzięki czemu wszyscy dostają je w kolejności wersji. Listy różnych tablic baza łączy w jedną transakcję.
  Wyjątkiem są listy, które przywracają usunięte elementy lub przesuwają elementy, choćby jeden. Są krótkie, bo nie mają wyglądu
  elementów, więc serwer czyta go z bazy, a to może być dużo danych. Dlatego naraz zapisuje i rozsyła tylko kilka takich list,
  a następne czekają, także na innych tablicach.
- **Kawałki** czyta gorutyna pokoju, porcjami, następną po wysłaniu poprzedniej. Ta sama gorutyna ogłasza zmiany, więc odczyt nie
  jest starszy od tego, co karta już dostała. Na miejsce w limicie osoby i na koniec wysyłania czeka osobna
  gorutyna karty, więc nieodbierająca karta wstrzymuje najwyżej pozostałe karty swojej osoby. Miejsce wspólne dla całego
  serwera pokój zajmuje dopiero na sam odczyt i zwalnia, gdy porcja jest w kolejce: nie trzyma go ani nieodbierająca karta, ani zajęta tablica.
  Liczby są w [protokole](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#limity).

## Obrazy

Odpowiedzi i limity opisuje [PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#obrazy), a układ plików
[dane.md](dane.md#obrazy).

- Treść idzie strumieniem do pliku, a skrót liczy się po drodze. Potem serwer czyta z pliku nagłówki i szuka danych o miejscu
  zdjęcia, też strumieniem. W pamięci nie ma więc nigdy całego obrazu, choćby wysyłających było wielu.
- Miejsce na dysku jest zarezerwowane od początku wysyłania. Żeby jedna osoba nie zajęła całego wysyłaniami, które stoją
  w połowie, ma limit wysyłań naraz, a po minucie serwer przerywa każde żądanie.
- Obraz, który osoba ma już na innej tablicy, dochodzi samym wpisem w bazie. Zapytanie zaczyna od jej tablic, więc czas
  odpowiedzi nie zdradza, że plik leży na cudzej.
- Dodawanie obrazu korzysta z tego samego kontekstu co rozmowa na żywo (`konta.DopokiMaPrawo`), więc osoba usunięta w trakcie nie doda
  już obrazu.

## Dziennik

Serwer pisze dziennik na standardowe wyjście: jedna linia JSON na zdarzenie, z polami `time`, `level` i `msg`.
Komendy `konto` i `haslo` dziennika nie prowadzą.

Zdarzenia, które właściciel śledzi własnymi narzędziami, mają też pole `zdarzenie`. Jego nazwy i wartości są stałe,
więc nie wolno ich zmieniać. Pole `msg` jest dla człowieka i może się zmienić.

| `zdarzenie` | Kiedy |
|---|---|
| `osoby` | zmieniła się liczba osób na wszystkich tablicach. Jest w polu `ile`, a osoba z kilkoma kartami liczy się raz. |
| `logowanie_nieudane` | każda odpowiedź 401 albo 429 na `POST /api/logowanie`. Wiele takich linii znaczy, że ktoś zgaduje hasła. |

W dzienniku celowo nie ma nicków, haseł, kluczy sesji ani adresów z zaproszeniem. Nieudane logowanie nie mówi więc,
czyje konto ani skąd.

## Granice serwisów

Kod w `internal/` dzieli się na serwisy rozdzielone jak osobne programy, ale działające w jednym procesie.
Kto kogo może wołać, zapisuje [.golangci.yml](https://github.com/Jacko0b/KredaServer/blob/rozwoj/.golangci.yml) w regule `depguard`.
Niedozwolony import zatrzymuje `szybka.sh`.

- Serwisy składa w całość tylko `cmd/kreda`.
- Nowy pakiet nie może wołać żadnego serwisu, dopóki nie dostanie własnej reguły.
- `pokoj` i `obrazy` mogą brać z `konta` tylko typ przepustki. Depguard widzi całe pakiety, więc tego jednego
  pilnuje ocena zmiany, a nie automat.
