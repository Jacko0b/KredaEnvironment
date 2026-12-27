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
| `tablice` | identyfikator tablicy, nazwa, czas utworzenia, numer wersji i wersja, od której są ślady |
| `czlonkowie` | kto jest na której tablicy i czy jest jej właścicielem |
| `odwiedziny` | kiedy która osoba ostatnio używała której tablicy i [na czym ją zostawiła](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#ostatni-widok). Znika razem z członkostwem. |
| `zaproszenia` | na którą tablicę, ile miejsc jest wolnych i do kiedy. Zamiast klucza z linku jest jego skrót SHA-256. |
| `elementy` | elementy tablic: położenie, kolejność, autor, wersja i wygląd jako JSON |
| `usuniete` | które z elementów są usunięte, przez kogo i kiedy |
| `kawalki` | który element jest w którym kawałku i ślady tych, które odeszły |
| `listy` | identyfikatory zapisanych list zmian i wersje, które dostały |
| `migracje` | nazwy plików SQL, które ta baza już wykonała |

Haseł, kluczy sesji i kluczy zaproszeń w bazie nie ma, są tylko ich skróty. Wygasłe zaproszenia kasuje porcjami tworzenie
następnych. Tablice utworzone, zanim powstały konta, nie mają członków, więc nikt ich nie otworzy.

Przeglądarka trzyma tylko ciasteczko z kluczem sesji.

### Elementy i wersje

Kształt elementu i listy zmian opisuje [PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#elementy-i-zmiany).
Baza zna z wyglądu tylko `x` i `y`, czyli punkt początkowy, który ma każdy rodzaj: przesunięcie zmienia go razem z kolumnami
położenia, jednym poleceniem. Do reszty nie zagląda, więc nowy rodzaj elementu nie wymaga zmiany tabel.

Listy zmian zapisuje jedna gorutyna, wspólna dla wszystkich tablic. Łączy te, które akurat czekają, w jedną transakcję,
a błędną wycofuje bez ruszania pozostałych. Gdy transakcja skasowała lub zmieniła już tyle wpisów w kawałkach, ile wynosi
[limit jednej listy](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#elementy-i-zmiany), reszta czeka na
następną. Każda zapisana lista podnosi wersję tablicy o 1. Tabela `listy` pamięta je bez
ograniczenia czasu, żeby także bardzo spóźniona powtórka niczego nie zmieniła.

Usunięty element znika z kawałków, ale w tabeli `elementy` zostaje jeszcze 7 dni, żeby osoba, która go usunęła, mogła go
[przywrócić](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#przywracanie). Potem znika na stałe, porcjami przy
kolejnych zapisach. Porcja liczy się do limitu transakcji tak samo jak skasowane ślady.

### Kawałki i różnice

Kawałek to kwadrat 1024×1024 jednostki. Element jest wpisany do każdego, przez który przechodzi jego obrys. Zajmujący więcej
niż 64 kawałki ma jeden wpis `wszystkie` i dostaje go każdy odczyt, więc przy kilku kawałkach naraz się powtarza.

Odczyt kawałka podaje całość albo różnice od wersji, którą czytający już zna: elementy dodane i zmienione oraz te, które
odeszły lub zostały usunięte. O tych drugich mówi ślad, czyli wpis z czasem odejścia. Ślady starsze niż 7 dni znikają
porcjami przy kolejnych zapisach, od najstarszych. Kto zna tylko wersję sprzed skasowanego śladu, dostaje cały kawałek od nowa.
Duży kawałek czyta się w kilku porcjach, w kolejności identyfikatorów elementów, bo tak leżą w kluczu głównym. Kolejność według
wersji wymagałaby drugiego indeksu, który spowalniałby każdy zapis.

### Połączenia

Serwer ma jedno połączenie do zapisu i jedno do odczytu. SQLite i tak przyjmuje jeden zapis naraz, więc zapisy czekają
na swoją kolej w programie, a nie na zajętej bazie. W trybie WAL odczyt nie czeka na zapis. Pamięć podręczna ma
razem 8 MB: 6 MB odczyt, z którego idą kawałki, i 2 MB zapis. Oba połączenia sprawdzają klucze obce.

### Migracje

Pliki z [internal/magazyn/migracje](https://github.com/Jacko0b/KredaServer/tree/rozwoj/internal/magazyn/migracje) są wbudowane w program.
Przy starcie serwer wykonuje w jednej transakcji te, których baza jeszcze nie zna, w kolejności nazw. Zasady dodawania
nowych opisuje [README serwera](https://github.com/Jacko0b/KredaServer/blob/rozwoj/README.md).

## Plan

- Obok, w folderze `obrazy/`, pliki obrazów nazwane skrótem swojej zawartości, więc ten sam obraz zajmuje miejsce tylko raz.
