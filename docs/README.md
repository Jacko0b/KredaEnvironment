# Dokumentacja Kredy

Kreda to tablica do wspólnego rysowania w przeglądarce. Ten katalog opisuje ją jako całość. To, czego jeszcze nie ma,
jest zawsze oznaczone słowem **Plan**.

## Jak to działa dzisiaj

```
przeglądarka: klient w React
  │ POST /whiteboards (nowa tablica)
  ▼
serwer w Go ──► Postgres (lista tablic)
```

1. Na stronie powitalnej wpisujesz login. Klient prosi serwer o nową tablicę i przechodzi pod jej adres.
2. Na tablicy rysujesz i mażesz, ale tylko u siebie. Klient próbuje połączyć się na żywo przez SignalR, a serwer w Go tego
   nie obsługuje. Rysunek znika po odświeżeniu strony.

**Plan:** jeden program w Go podaje stronę, prowadzi rysowanie na żywo i trzyma dane w plikach. Tablicę widzą tylko
zaproszone osoby. Powody są w [decyzjach](decyzje.md).

## Gdzie co jest

| Repo | Co zawiera | Opis |
|---|---|---|
| [KredaClient](https://github.com/Jacko0b/KredaClient/tree/rozwoj) | strona: React i TypeScript | [przegladarka.md](przegladarka.md) |
| [KredaServer](https://github.com/Jacko0b/KredaServer/tree/rozwoj) | serwer w Go i migracje bazy | [serwer.md](serwer.md), [dane.md](dane.md) |
| [KredaEnvironment](https://github.com/Jacko0b/KredaEnvironment/tree/rozwoj) | docker compose i ta dokumentacja | [uruchamianie.md](uruchamianie.md) |
| [KredaE2E](https://github.com/Jacko0b/KredaE2E) | testy całości i bramka, przez którą przechodzi każda zmiana | [uruchamianie.md](uruchamianie.md#bramka) |

Dwie umowy leżą przy kodzie, którego dotyczą:

- [PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md): rozmowa klienta z serwerem.
- [UMOWA.md](https://github.com/Jacko0b/KredaE2E/blob/rozwoj/UMOWA.md): zmienne środowiska i zasady, według których bramka uruchamia aplikację.

Ważne wybory i ich powody zbiera [decyzje.md](decyzje.md).
