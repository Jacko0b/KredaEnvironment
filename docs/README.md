# Dokumentacja Kredy

Kreda to tablica do wspólnego rysowania w przeglądarce. Ten katalog opisuje ją jako całość. To, czego jeszcze nie ma,
jest zawsze oznaczone słowem **Plan**.

## Jak to działa dzisiaj

```
przeglądarka: klient w React
  │ strona, /api i WebSocket pod jednym adresem
  ▼
serwer w Go ──► kreda.db (konta, sesje, tablice, zaproszenia i elementy)
            └─► obrazy/  (pliki obrazów)
```

1. Serwer podaje przeglądarce zbudowaną stronę.
2. Logujesz się nickiem i hasłem. Pierwsze konto zakłada właściciel serwera
   [komendą](uruchamianie.md#pierwsze-konto-i-zapomniane-hasło).
3. Widzisz listę swoich tablic. Otwierasz jedną z nich albo tworzysz nową. Cudzej tablicy nie zobaczysz.
4. Na swoją tablicę zapraszasz inne osoby linkiem. Kto nie ma konta, zakłada je z zaproszenia. Możesz cofnąć
   zaproszenie albo usunąć osobę.
5. Na tablicy rysujecie razem: cudze kreski widać już w trakcie rysowania, a gotowe zapisuje [pokój](serwer.md#pokój). Bez
   połączenia można rysować dalej, a zmiany [wyślą się po jego powrocie](przegladarka.md#rozmowa-na-żywo).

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
