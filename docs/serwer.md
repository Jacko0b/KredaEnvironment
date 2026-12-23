# Serwer

Program w Go z repo [KredaServer](https://github.com/Jacko0b/KredaServer/tree/rozwoj). Adresy i odpowiedzi opisuje
[PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md), a zmienne środowiska
[UMOWA.md](https://github.com/Jacko0b/KredaE2E/blob/rozwoj/UMOWA.md).

## Dzisiaj

| Miejsce | Za co odpowiada |
|---|---|
| `cmd/kreda` | czyta ustawienia, otwiera bazę, uruchamia serwer HTTP i zamyka go po SIGTERM |
| `internal/serwer/serwer.go` | adresy HTTP, zapytania o tablice i lista stron, które mogą wołać API |
| `internal/serwer/baza.go` | połączenie z Postgresem i migracje |

Serwer potrafi utworzyć tablicę i sprawdzić, czy istnieje. Nie ma kont ani uprawnień: kto może połączyć się z serwerem,
ten może tworzyć tablice i pytać o nie. Rysunków nie przyjmuje.

Przy starcie serwer najpierw wykonuje migracje, a dopiero potem przyjmuje ruch. Po SIGTERM czeka do 3 sekund na trwające
żądania, a niedokończone przerywa.

## Plan: serwisy w jednym programie

Kod w `internal/` dzieli się na serwisy rozdzielone jak osobne programy, ale działające w jednym procesie.
Na razie istnieje tylko `serwer`.

| Serwis | Za co ma odpowiadać |
|---|---|
| `serwer` | adresy HTTP, podawanie strony, przyjęcie WebSocketu. Bez dostępu do bazy. |
| `konta` | hasła, sesje, zaproszenia, członkowie tablic i przepustki mówiące, kto co może |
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
