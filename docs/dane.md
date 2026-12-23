# Dane

## Dzisiaj

Serwer trzyma dane w bazie SQLite: w pliku `kreda.db` w folderze wskazanym przez `KREDA_DANE`. Folder tworzy sam,
z prawami tylko dla siebie. Gdy istniejący folder jest dostępny dla innych użytkowników, serwer nie startuje.

Gdy serwer działa, obok leżą `kreda.db-wal` i `kreda.db-shm`. To część bazy, więc nie wolno ich usuwać, a kopię folderu
robi się po zatrzymaniu serwera.

W bazie są tabele:

| Tabela | Co zawiera |
|---|---|
| `konta` | nick i skrót hasła (bcrypt) |
| `sesje` | kto jest zalogowany i kiedy ostatnio się odezwał. Zamiast klucza sesji jest jego skrót SHA-256. |
| `tablice` | identyfikator tablicy, nazwa i czas utworzenia |
| `czlonkowie` | kto jest na której tablicy i czy jest jej właścicielem |
| `migracje` | nazwy plików SQL, które ta baza już wykonała |

Haseł i kluczy sesji w bazie nie ma, są tylko ich skróty. Tablice utworzone, zanim powstały konta, nie mają członków, więc
nikt ich nie otworzy.

Rysunków serwer nie zapisuje. Przeglądarka trzyma tylko ciasteczko z kluczem sesji.

### Połączenia

Serwer ma jedno połączenie do zapisu i jedno do odczytu. SQLite i tak przyjmuje jeden zapis naraz, więc zapisy czekają
na swoją kolej w programie, a nie na zajętej bazie. W trybie WAL odczyt nie czeka na zapis. Każde połączenie ma najwyżej 8 MB
pamięci podręcznej i sprawdza klucze obce.

### Migracje

Pliki z [internal/magazyn/migracje](https://github.com/Jacko0b/KredaServer/tree/rozwoj/internal/magazyn/migracje) są wbudowane w program.
Przy starcie serwer wykonuje w jednej transakcji te, których baza jeszcze nie zna, w kolejności nazw. Zasady dodawania
nowych opisuje [README serwera](https://github.com/Jacko0b/KredaServer/blob/rozwoj/README.md).

## Plan

- W `kreda.db` także zaproszenia i elementy rysunku.
- Obok, w folderze `obrazy/`, pliki obrazów nazwane skrótem swojej zawartości, więc ten sam obraz zajmuje miejsce tylko raz.
