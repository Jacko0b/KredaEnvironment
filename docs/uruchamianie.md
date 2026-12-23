# Uruchamianie

## Całość w Dockerze

Potrzebne są Git, Docker z Compose i dostęp do GitHuba po SSH.

```bash
git clone https://github.com/Jacko0b/KredaEnvironment.git
cd KredaEnvironment
git submodule update --init --remote
make up
```

| Co | Adres |
|---|---|
| strona | http://localhost:8080 |
| serwer | http://localhost:5000, stan pod `/zdrowie` |
| Postgres | `localhost:5432` |

Klient działa w trybie deweloperskim: zmiana w `client/` od razu trafia do przeglądarki. Pierwszy start trwa dłużej,
bo instaluje paczki. Zmiana w `server/` wymaga `docker compose up -d --build`.

| Polecenie | Co robi |
|---|---|
| `make up` | uruchamia całość w tle |
| `make stop` | zatrzymuje kontenery i je zostawia |
| `make down` | zatrzymuje i usuwa kontenery, dane bazy zostają |

To ustawienia do pracy nad kodem: hasło bazy jest wpisane w pliku, a porty są dostępne także z sieci. Nie wystawiaj ich
do internetu.

## Jedna część osobno

- Serwer: [README serwera](https://github.com/Jacko0b/KredaServer/blob/rozwoj/README.md).
- Klient: [README klienta](https://github.com/Jacko0b/KredaClient/blob/rozwoj/README.md).

## Bramka

Każda zmiana przechodzi przez skrypty z [KredaE2E](https://github.com/Jacko0b/KredaE2E#readme). Cztery repo leżą wtedy obok siebie.
Oprócz testów bramka pilnuje dwóch zasad:

- Każdy plik `.go`, `.ts`, `.tsx`, `.scss`, `.sql`, `.sh`, `.yml` i `.yaml` zaczyna się opisem, po co jest.
  Opis mówi więcej niż nazwa pliku. Wyżej może stać tylko to, co musi, na przykład `#!/usr/bin/env bash`.
- Serwisy w serwerze wołają się tylko tak, jak pozwalają [granice serwisów](serwer.md#granice-serwisów).

Pełne testy w Actions sprawdzają też znane luki w bibliotekach: `govulncheck` w Go oraz `npm audit` w kliencie i KredaE2E.
W npm zatrzymują je luki poważne i krytyczne (`high` i wyżej), a w Go każda, do której kod naprawdę dochodzi.

**Plan:** jeden program do uruchomienia, bez osobnej bazy i osobnego serwera strony.
