# Dane

## Dzisiaj

Serwer trzyma dane w Postgresie. Są tam dwie tabele:

| Tabela | Co zawiera |
|---|---|
| `whiteboards` | identyfikator tablicy i czas utworzenia |
| `migracje` | nazwy plików SQL, które ta baza już wykonała |

Rysunków serwer nie zapisuje. Login leży tylko w `localStorage` przeglądarki.

### Migracje

Pliki z [internal/serwer/migracje](https://github.com/Jacko0b/KredaServer/tree/rozwoj/internal/serwer/migracje) są wbudowane w program.
Przy starcie serwer wykonuje w jednej transakcji te, których baza jeszcze nie zna, w kolejności nazw. Zasady dodawania
nowych opisuje [README serwera](https://github.com/Jacko0b/KredaServer/blob/rozwoj/README.md).

## Plan

Wszystko w jednym folderze wskazanym przez `KREDA_DANE`:

- `kreda.db`: baza SQLite z kontami, tablicami i elementami rysunku,
- `obrazy/`: pliki obrazów nazwane skrótem swojej zawartości, więc ten sam obraz zajmuje miejsce tylko raz.
