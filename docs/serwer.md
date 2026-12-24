# Serwer

Program w Go z repo [KredaServer](https://github.com/Jacko0b/KredaServer/tree/rozwoj). Adresy i odpowiedzi opisuje
[PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md), a zmienne środowiska
[UMOWA.md](https://github.com/Jacko0b/KredaE2E/blob/rozwoj/UMOWA.md).

## Dzisiaj

| Miejsce | Za co odpowiada |
|---|---|
| `cmd/kreda` | [komendy](uruchamianie.md#pierwsze-konto-i-zapomniane-hasło) `konto` i `haslo`, a bez argumentów: czyta ustawienia, otwiera bazę, składa serwisy, uruchamia serwer HTTP i zamyka go po SIGTERM |
| `internal/serwer` | [tabela adresów HTTP](#kto-może-wejść) z wymaganym prawem, ciasteczko sesji, podawanie strony, nagłówki bezpieczeństwa i odmowa zmian z obcych stron |
| `internal/konta` | hasła, spowalnianie zgadywania, sesje, tablice, zaproszenia i członkowie, przepustki |
| `internal/protokol` | kształt elementu i listy zmian, sprawdzanie danych od przeglądarki. Nikt go jeszcze nie woła. |
| `internal/magazyn` | baza w pliku: połączenia, [migracje](dane.md#migracje), zapytania SQL, [elementy i kawałki](dane.md#elementy-i-wersje) |
| `buduj.sh` | jedyne miejsce z poleceniem budowania serwera, używane przez bramkę i Dockerfile z KredaEnvironment |

Serwer loguje osoby, tworzy tablice i pokazuje je tylko ich członkom. Właściciel zaprasza i usuwa osoby. Rysunków serwer
nie przyjmuje.

Przy starcie serwer najpierw wykonuje migracje i wczytuje stronę, a dopiero potem przyjmuje ruch. Po SIGTERM czeka do
3 sekund na trwające żądania, niedokończone przerywa i zamyka bazę.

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

Przepustka mówi, co było prawdą w chwili wydania. Kto trzyma otwartą tablicę, bierze z `konta.DopokiCzlonek` kontekst, który
kończy się w chwili usunięcia osoby. Tak o usunięciu dowie się `pokoj`: kontekst weźmie `serwer`, przyjmując WebSocket,
i przekaże go razem z przepustką. Dziś nikt go jeszcze nie woła.

## Dziennik

Serwer pisze dziennik na standardowe wyjście: jedna linia JSON na zdarzenie, z polami `time`, `level` i `msg`.
Komendy `konto` i `haslo` dziennika nie prowadzą.

Zdarzenia, które właściciel śledzi własnymi narzędziami, mają też pole `zdarzenie`. Jego nazwy i wartości są stałe,
więc nie wolno ich zmieniać. Pole `msg` jest dla człowieka i może się zmienić.

| `zdarzenie` | Kiedy |
|---|---|
| `logowanie_nieudane` | każda odpowiedź 401 albo 429 na `POST /api/logowanie`. Wiele takich linii znaczy, że ktoś zgaduje hasła. |

W dzienniku celowo nie ma nicków, haseł, kluczy sesji ani adresów z zaproszeniem. Nieudane logowanie nie mówi więc,
czyje konto ani skąd.

## Plan: serwisy w jednym programie

Kod w `internal/` dzieli się na serwisy rozdzielone jak osobne programy, ale działające w jednym procesie.
Na razie istnieją `serwer`, `konta`, `protokol` i `magazyn`.

| Serwis | Za co ma odpowiadać |
|---|---|
| `serwer` | dodatkowo przyjęcie WebSocketu. Bez dostępu do bazy. |
| `pokoj` | życie jednej otwartej tablicy: osoby, kursory, widoki, zmiany na żywo |
| `obrazy` | pliki obrazów na dysku |
| `protokol` | kształt wiadomości i sprawdzanie danych od przeglądarki |
| `magazyn` | jedyne miejsce z SQL |

## Granice serwisów

Kto kogo może wołać, zapisuje [.golangci.yml](https://github.com/Jacko0b/KredaServer/blob/rozwoj/.golangci.yml) w regule `depguard`.
Reguła działa już dziś, także dla serwisów, których jeszcze nie ma. Niedozwolony import zatrzymuje `szybka.sh`.

- Serwisy składa w całość tylko `cmd/kreda`.
- Nowy pakiet nie może wołać żadnego serwisu, dopóki nie dostanie własnej reguły.
- `pokoj` i `obrazy` mogą brać z `konta` tylko typ przepustki. Depguard widzi całe pakiety, więc tego jednego
  pilnuje ocena zmiany, a nie automat.
