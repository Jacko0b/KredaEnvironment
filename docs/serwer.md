# Serwer

Program w Go z repo [KredaServer](https://github.com/Jacko0b/KredaServer/tree/rozwoj). Adresy i odpowiedzi opisuje
[PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md), a zmienne środowiska
[UMOWA.md](https://github.com/Jacko0b/KredaE2E/blob/rozwoj/UMOWA.md).

## Dzisiaj

| Miejsce | Za co odpowiada |
|---|---|
| `cmd/kreda` | czyta ustawienia, otwiera bazę, składa serwisy, uruchamia serwer HTTP i zamyka go po SIGTERM |
| `internal/serwer` | adresy HTTP i lista stron, które mogą wołać API |
| `internal/konta` | tworzenie tablic i sprawdzanie, czy istnieją |
| `internal/protokol` | kształt elementu i listy zmian, sprawdzanie danych od przeglądarki. Nikt go jeszcze nie woła. |
| `internal/magazyn` | baza w pliku: połączenia, [migracje](dane.md#migracje), [elementy i kawałki](dane.md#elementy-i-wersje) |
| `buduj.sh` | jedyne miejsce z poleceniem budowania, używane przez Dockerfile i bramkę |

Serwer potrafi utworzyć tablicę i sprawdzić, czy istnieje. Nie ma kont ani uprawnień: kto może połączyć się z serwerem,
ten może tworzyć tablice i pytać o nie. Rysunków nie przyjmuje.

Przy starcie serwer najpierw wykonuje migracje, a dopiero potem przyjmuje ruch. Po SIGTERM czeka do 3 sekund na trwające
żądania, niedokończone przerywa i zamyka bazę.

## Plan: serwisy w jednym programie

Kod w `internal/` dzieli się na serwisy rozdzielone jak osobne programy, ale działające w jednym procesie.
Na razie istnieją `serwer`, `magazyn`, `protokol` i początek `konta`.

| Serwis | Za co ma odpowiadać |
|---|---|
| `serwer` | adresy HTTP, podawanie strony, przyjęcie WebSocketu. Bez dostępu do bazy. |
| `konta` | hasła, sesje, zaproszenia, członkowie tablic i przepustki mówiące, kto co może |
| `pokoj` | życie jednej otwartej tablicy: osoby, kursory, widoki, zmiany na żywo |
| `obrazy` | pliki obrazów na dysku |
| `protokol` | kształt wiadomości i sprawdzanie danych od przeglądarki |
| `magazyn` | jedyne miejsce z SQL |

Cały program razem ze stroną będzie budował `bramka/buduj.sh` w KredaE2E. Tego skryptu jeszcze nie ma. Gdy powstanie,
wywoła `buduj.sh` serwera, żeby flagi budowania zostały w jednym miejscu.

## Granice serwisów

Kto kogo może wołać, zapisuje [.golangci.yml](https://github.com/Jacko0b/KredaServer/blob/rozwoj/.golangci.yml) w regule `depguard`.
Reguła działa już dziś, także dla serwisów, których jeszcze nie ma. Niedozwolony import zatrzymuje `szybka.sh`.

- Serwisy składa w całość tylko `cmd/kreda`.
- Nowy pakiet nie może wołać żadnego serwisu, dopóki nie dostanie własnej reguły.
- `pokoj` i `obrazy` mogą brać z `konta` tylko typ przepustki. Depguard widzi całe pakiety, więc tego jednego
  pilnuje ocena zmiany, a nie automat.
