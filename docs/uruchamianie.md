# Uruchamianie

## Całość w Dockerze

Potrzebne są Git i Docker z Compose.

```bash
git clone --branch rozwoj https://github.com/Jacko0b/KredaEnvironment.git
cd KredaEnvironment
git submodule update --init --remote
make up
```

Serwer i klient to submoduły w `server/` i `client/`. Trzecie polecenie pobiera ich najnowszą wersję z gałęzi `rozwoj`.

Powstaje jeden kontener ze stroną i serwerem: http://localhost:8080, a stan serwera pod `/zdrowie`. Program działa w nim bez
uprawnień administratora. Pierwszy start trwa dłużej, bo pobiera paczki i kompiluje SQLite.

| Polecenie | Co robi |
|---|---|
| `make up` | buduje i uruchamia całość w tle, także po zmianie w kodzie |
| `make stop` | zatrzymuje kontener i go zostawia |
| `make down` | zatrzymuje i usuwa kontener, dane w woluminie `dane` zostają |

Dziennik pokazuje `docker compose logs kreda`. Co w nim jest i po czym poznać zgadywanie haseł, opisuje
[serwer.md](serwer.md#dziennik).

Port jest otwarty tylko na `127.0.0.1`, więc z innego komputera Kreda nie jest dostępna.

### Pierwsze konto i zapomniane hasło

Nowa Kreda nie ma żadnego konta. Pierwsze zakłada komenda, przy działającym kontenerze:

```bash
read -rs HASLO && echo "$HASLO" | docker compose exec -T kreda /kreda konto ola
```

Hasło wpisz i zatwierdź Enterem, nie będzie go widać. Musi mieć od 10 znaków do 72 bajtów i nie może być jednym
z najpopularniejszych. Zapomniane hasło zmienia ta sama komenda z `haslo` zamiast `konto` i kończy wszystkie sesje tej osoby.

Następne osoby zakładają konto same, [z zaproszenia na tablicę](przegladarka.md#zaproszenie).

## Praca nad kodem

Bez Dockera, z klientem, który od razu pokazuje zmiany: uruchom serwer według
[README serwera](https://github.com/Jacko0b/KredaServer/blob/rozwoj/README.md), a potem `npm run dev` według
[README klienta](https://github.com/Jacko0b/KredaClient/blob/rozwoj/README.md).

## Bramka

Każda zmiana przechodzi przez skrypty z [KredaE2E](https://github.com/Jacko0b/KredaE2E#readme). Cztery repo leżą wtedy obok siebie.
Oprócz testów bramka pilnuje pięciu zasad:

- Każdy plik `.go`, `.ts`, `.tsx`, `.scss`, `.sql`, `.sh`, `.yml` i `.yaml` zaczyna się opisem, po co jest.
  Opis mówi więcej niż nazwa pliku. Wyżej może stać tylko to, co musi, na przykład `#!/usr/bin/env bash`.
- Serwisy w serwerze wołają się tylko tak, jak pozwalają [granice serwisów](serwer.md#granice-serwisów).
- Kod strony pobierany przy otwarciu tablicy ma po kompresji najwyżej 150 KB. Nie liczą się edytor tekstu i czcionka, które
  przychodzą [dopiero wtedy, gdy są potrzebne](przegladarka.md#tekst). Mierzy to `testy/tekst.spec.ts`.
- Tablica z 50 000 kresek na ekranie 1920×1080 pokazuje rysunek w ciągu sekundy od otwarcia linku, a widoczny fragment ma
  najwyżej 500 KB. Mierzy to `testy/duza-tablica.spec.ts`.
- Po przejściu przez ponad 200 kawałków takiej tablicy przesuwanie, rysowanie i gumka są płynne, a strona pamięta najwyżej
  200 kawałków. Mierzy to `testy/wedrowka.spec.ts`.

Pełne testy w Actions sprawdzają też znane luki w bibliotekach: `govulncheck` w Go oraz `npm audit` w kliencie i KredaE2E.
W npm zatrzymują je luki poważne i krytyczne (`high` i wyżej), a w Go każda, do której kod naprawdę dochodzi.
