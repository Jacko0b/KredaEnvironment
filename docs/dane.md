# Dane

## Dzisiaj

Serwer trzyma dane w folderze wskazanym przez `KREDA_DANE`: w bazie SQLite, czyli w pliku `kreda.db`, i w folderze
[`obrazy/`](#obrazy). Folder danych tworzy sam, z prawami tylko dla siebie. Gdy istniejący folder jest dostępny dla innych
użytkowników, serwer nie startuje.

Gdy serwer działa, obok leżą `kreda.db-wal` i `kreda.db-shm`. To część bazy, więc nie wolno ich usuwać, a kopię folderu
robi się po zatrzymaniu serwera.

W bazie są tabele:

| Tabela | Co zawiera |
|---|---|
| `konta` | nick i skrót hasła (bcrypt) |
| `sesje` | kto jest zalogowany i kiedy ostatnio się odezwał. Zamiast klucza sesji jest jego skrót SHA-256. |
| `tablice` | identyfikator tablicy, nazwa, czas utworzenia, numer wersji, wersja, od której są ślady, i ostatnie miejsca wydane w kolejności elementów |
| `czlonkowie` | kto jest na której tablicy i czy jest jej właścicielem |
| `odwiedziny` | kiedy która osoba ostatnio używała której tablicy i [na czym ją zostawiła](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#ostatni-widok). Znika razem z członkostwem. |
| `zaproszenia` | na którą tablicę, ile miejsc jest wolnych i do kiedy. Zamiast klucza z linku jest jego skrót SHA-256. |
| `elementy` | elementy tablic: położenie, kolejność, autor, wersja i wygląd jako JSON |
| `usuniete` | które z elementów są usunięte, przez kogo i kiedy |
| `dawne_kolejnosci` | jakie miejsce w kolejności miał element przed listą, która je zmieniła |
| `kawalki` | który element jest w którym kawałku i ślady tych, które odeszły |
| `przypiecia` | który koniec której strzałki leży na obrysie którego elementu i w jakim jego miejscu |
| `pliki` | na której tablicy jest który obraz, jego typ i rozmiar |
| `oryginaly` | z którego oryginału każda osoba zrobiła który plik |
| `miejsce_plikow` | jedna liczba: ile bajtów zajmują razem wszystkie obrazy |
| `listy` | identyfikatory zapisanych list zmian i wersje, które dostały |
| `migracje` | nazwy plików SQL, które ta baza już wykonała |

Haseł, kluczy sesji i kluczy zaproszeń w bazie nie ma, są tylko ich skróty. Wygasłe zaproszenia kasuje porcjami tworzenie
następnych. Tablice utworzone, zanim powstały konta, nie mają członków, więc nikt ich nie otworzy.

Przeglądarka trzyma tylko ciasteczko z kluczem sesji.

### Elementy i wersje

Kształt elementu i listy zmian opisuje [PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#elementy-i-zmiany).
Baza zna z wyglądu tylko `x` i `y`, czyli punkt początkowy, który ma każdy rodzaj: przesunięcie zmienia go razem z kolumnami
położenia, jednym poleceniem. Do reszty zagląda tylko przy [przypięciach](#przypięcia-strzałek), więc nowy rodzaj elementu
nie wymaga zmiany tabel elementów. Skrót obrazu dostaje osobno i przed zapisem sprawdza w tabeli `pliki`, czy ten obraz jest
na tej tablicy.

Listy zmian zapisuje jedna gorutyna, wspólna dla wszystkich tablic. Łączy te, które akurat czekają, w jedną transakcję,
a błędną wycofuje bez ruszania pozostałych. Gdy transakcja skasowała lub zmieniła już tyle wpisów w kawałkach, ile wynosi
[limit jednej listy](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#elementy-i-zmiany), reszta czeka na
następną. Każda zapisana lista podnosi wersję tablicy o 1. Tabela `listy` pamięta je bez
ograniczenia czasu, żeby także bardzo spóźniona powtórka niczego nie zmieniła.

Usunięty element znika z kawałków, ale w tabeli `elementy` zostaje jeszcze 7 dni, żeby osoba, która go usunęła, mogła go
[przywrócić](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#przywracanie). Potem znika na stałe, porcjami przy
kolejnych zapisach. Porcja liczy się do limitu transakcji tak samo jak skasowane ślady.

Miejsca w kolejności wydają dwa liczniki w tabeli `tablice`: nad wszystkimi rosnący, a pod wszystkimi malejący. Zwolnione nie wraca do
użycia, więc element, który po [cofnięciu](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#kolejność) odzyskuje dawne miejsce, nikogo
na nim nie zastaje. Dawne miejsca czekają na to 7 dni w tabeli `dawne_kolejnosci` i znikają tak samo jak usunięte elementy.

### Przypięcia strzałek

O tym, że koniec strzałki jest [przypięty](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#przypięte-końce), mówi tylko tabela `przypiecia`. W wyglądzie
strzałki tego nie ma, a odczyt dołącza przypięcia osobnym zapytaniem. Po wszystkich zmianach listy zapisujący
znajduje strzałki przypięte do ruszonych elementów i w tej samej transakcji przesuwa ich końce, więc nikt nie zobaczy kształtu bez
strzałki, a jedno cofnięcie oddaje miejsce obu.

Po usunięciu kształtu wpis zostaje i czeka na jego przywrócenie, a odczyt go pomija. Znika razem z kształtem albo strzałką, gdy te po
7 dniach są kasowane na stałe.

### Kawałki i różnice

Kawałek to kwadrat 1024×1024 jednostki. Element jest wpisany do każdego, przez który przechodzi jego obrys. Zajmujący więcej
niż 64 kawałki ma jeden wpis `wszystkie` i dostaje go każdy odczyt, więc przy kilku kawałkach naraz się powtarza.

Odczyt kawałka podaje całość albo różnice od wersji, którą czytający już zna: elementy dodane i zmienione oraz te, które
odeszły lub zostały usunięte. O tych drugich mówi ślad, czyli wpis z czasem odejścia. Ślady starsze niż 7 dni znikają
porcjami przy kolejnych zapisach, od najstarszych. Kto zna tylko wersję sprzed skasowanego śladu, dostaje cały kawałek od nowa.
Duży kawałek czyta się w kilku porcjach, w kolejności identyfikatorów elementów, bo tak leżą w kluczu głównym. Kolejność według
wersji wymagałaby drugiego indeksu, który spowalniałby każdy zapis.

### Obrazy

Plik obrazu leży w `obrazy/` pod nazwą równą skrótowi SHA-256 swojej treści, więc ten sam obraz na wielu tablicach zajmuje
miejsce raz. Tabela `pliki` ma wtedy po jednym wierszu na tablicę. Limity i powody odmowy są
w [PROTOKOL.md](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#obrazy).

Tabela `oryginaly` pozwala tej samej osobie [nie wysyłać drugi raz](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#obrazy)
zdjęcia, które inna przeglądarka zmniejszyła do innych bajtów. Dostęp i tak wynika tylko z tabel `pliki` i `czlonkowie`. Każda osoba
ma najwyżej jeden wpis na plik, więc tabela nie urośnie bez końca.

Zajęte miejsce to jedna liczba w tabeli `miejsce_plikow`. Rośnie w tej samej transakcji, w której powstaje pierwszy wpis
o danym pliku, więc sprawdzenie limitu trwa tyle samo przy każdej liczbie obrazów.

Obraz, który dopiero przychodzi, ma nazwę zaczynającą się od `wysylany-`. Ostateczną dostaje po sprawdzeniu, a wpis w bazie
powstaje dopiero potem, więc każdy wpis ma swój plik. Przerwane wysyłanie kasuje plik od razu, a to, co zostało po nagłym
zatrzymaniu serwera, znika przy następnym starcie. Gdy serwer padnie dokładnie między nadaniem nazwy a wpisem, zostaje plik
bez wpisu. Nikt go nie pobierze, a ponowne wysłanie tego obrazu go wykorzysta.

### Połączenia

Serwer ma jedno połączenie do zapisu i jedno do odczytu. SQLite i tak przyjmuje jeden zapis naraz, więc zapisy czekają
na swoją kolej w programie, a nie na zajętej bazie. W trybie WAL odczyt nie czeka na zapis. Pamięć podręczna ma
razem 8 MB: 6 MB odczyt, z którego idą kawałki, i 2 MB zapis. Oba połączenia sprawdzają klucze obce.

### Migracje

Pliki z [internal/magazyn/migracje](https://github.com/Jacko0b/KredaServer/tree/rozwoj/internal/magazyn/migracje) są wbudowane w program.
Przy starcie serwer wykonuje w jednej transakcji te, których baza jeszcze nie zna, w kolejności nazw. Zasady dodawania
nowych opisuje [README serwera](https://github.com/Jacko0b/KredaServer/blob/rozwoj/README.md).

## Plan

- Kasowanie obrazów, których nie pokazuje już żaden element. Dziś zostają na dysku i liczą się do limitu 5 GB.
  Kasowanie ostatniego wpisu o pliku musi w tej samej transakcji zmniejszyć `miejsce_plikow` i skasować wpisy o nim w `oryginaly`.
