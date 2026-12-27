# Decyzje

Ważne wybory i ich powody. Nową decyzję dopisz na końcu. Gdy zmienia starszą, zaznacz to przy tamtej.

## Obowiązują dzisiaj

**Serwer w Go zamiast .NET.** Kreda ma działać na osobnym, małym serwerze, więc musi być lekka. Go daje jeden mały
plik bez środowiska uruchomieniowego i zajmuje mało pamięci.

**Biblioteka standardowa zamiast frameworka i ORM.** Adresów i zapytań jest mało, a zwykłe HTTP i SQL można przeczytać bez
znajomości dodatkowych narzędzi.

**Migracje wykonuje sam serwer.** Program i baza zawsze do siebie pasują, a uruchomienie nie wymaga dodatkowego kroku.

**Jeden program podzielony na serwisy, z granicami pilnowanymi przez linter.** Osobne programy byłyby cięższe
i trudniejsze w obsłudze. Bez automatu granice w jednym programie szybko by się zatarły.
Zobacz [granice serwisów](serwer.md#granice-serwisów).

**Każdy plik źródłowy zaczyna się opisem.** Nowa osoba od razu widzi, po co jest plik, bez czytania całego kodu.
Bramka sprawdza, czy opis jest, a czy jest dobry, ocenia człowiek albo recenzent.

**SQLite w pliku zamiast osobnego serwera bazy.** Kreda działa na jednym komputerze, więc drugi program byłby tylko
kolejną rzeczą do pilnowania. Kopia danych to kopia folderu. Ceną jest kompilator C przy budowaniu.

**Znane luki sprawdzają pełne testy w Actions, a nie szybka bramka.** Lista luk zmienia się bez zmian w kodzie i wymaga
internetu, więc szybka bramka raz by przechodziła, a raz nie.

**Jeden program podaje stronę i API.** Strona pod osobnym adresem wymagała zgody serwera na obce źródła, adresu serwera
wpisanego w klienta i drugiego programu do pilnowania. Pod jednym adresem nic z tego nie jest potrzebne.

**Serwer trzyma stronę w pamięci.** To kilkaset kilobajtów. Kompresja odbywa się raz, przy starcie, a adres z przeglądarki
nigdy nie jest ścieżką na dysku. Nowa strona wymaga ponownego uruchomienia serwera.

**Sesja w bazie zamiast podpisanego żetonu.** Wylogowanie i zmiana hasła działają od razu, bo wystarczy usunąć wpis. Żeton
byłby ważny do końca swojego terminu.

**Ciasteczko `__Host-kreda` ma `Secure` zawsze, także na komputerze programisty.** Chromium przyjmuje je na
`http://localhost`, więc nie ma osobnych ustawień do pracy i na serwer, które można pomylić.

**Prawo do adresu jest wpisane w tabeli obok niego.** Sprawdzanie w środku każdej funkcji łatwo pominąć, a tego nie
widać. Tu brak prawa zatrzymuje start.

**Pierwsze konto i zapomniane hasło obsługuje komenda.** Kto może ją uruchomić, ma już dostęp do danych, a Kreda nie
wysyła e-maili.

**Zaproszenia jako link zamiast listy kont.** Kreda nie wysyła e-maili i nie pokazuje, kto ma konto. Właściciel sam przekazuje
link, a klucz po `#` nie trafia do dzienników serwerów po drodze. W bazie jest tylko skrót, więc link widać raz.

**O utracie prawa do tablicy mówi zakończony kontekst.** `konta.DopokiMaPrawo` daje kontekst, który trwa tak długo jak członkostwo
i sesja. Pokój nie musi przez to znać identyfikatorów osób ani pytać bazy, a przerwanie połączenia kontekstem jest w Go
zwyczajne.

**WebSocket i JSON zamiast SignalR.** SignalR był częścią serwera .NET i został usunięty, bo serwer w Go go nie obsługiwał.
Zwykły WebSocket nie wymaga po stronie klienta żadnej biblioteki. Po stronie serwera obsługuje go `github.com/coder/websocket`,
bo biblioteka standardowa Go tego nie umie.

**Jedna tablica zapisuje listy zmian po kolei.** Gdyby zapisywała kilka naraz, wyniki mogłyby dotrzeć do kart w złej kolejności
i po zerwaniu połączenia karta prosiłaby o różnice od zbyt nowej wersji. Ceną jest osobna transakcja na każdą listę tej tablicy.

**Przesunięcie podaje nowe miejsce, a nie odcinek.** Dwie osoby mogą przesuwać to samo naraz, a wygrywać ma późniejsza zmiana.
Odcinki by się sumowały i element trafiłby tam, gdzie nikt go nie położył. Osobna, krótka operacja istnieje dlatego, że
całych elementów [mieści się w wiadomości](https://github.com/Jacko0b/KredaServer/blob/rozwoj/PROTOKOL.md#przesuwanie) kilka razy
mniej.

**Cofnięcie kolejności podaje listę, a nie numer miejsca.** Numery wybiera serwer, więc bez połączenia przeglądarka ich nie zna,
a cofnąć trzeba umieć od razu. Ceną jest tabela dawnych miejsc, sprzątana po 7 dniach. Gdyby numer wysyłała przeglądarka,
cofnięcie musiałoby czekać na potwierdzenia, a serwer pilnować, żeby nikt nie zajął cudzego miejsca.

**Końce przypiętych strzałek liczą serwer i przeglądarka.** Prawdą jest wynik serwera, bo tylko on zna strzałki, których
przeglądarka nie wczytała. Gdyby jednak autor na niego czekał, po puszczeniu kształtu strzałka wracałaby na chwilę w stare miejsce, a bez
połączenia zostałaby tam na długo. Ceną jest to samo zaokrąglenie w dwóch językach. Zobacz
[przypięte strzałki](przegladarka.md#przypięte-strzałki).

**Ruszane elementy mają czwartą warstwę płótna.** Architektura mówi o trzech: tło, gotowe elementy i ruch na żywo. Rysowanie
500 kresek od nowa zajmuje kilka klatek, więc przy przesuwaniu trzeba ruszać gotowym obrazem, a w warstwie na żywo leżą też ramki
i cudzy ruch, które mają zostać na miejscu. Ceną jest pamięć na jedno płótno więcej. Warstwę widać tylko
w trakcie przesuwania i zmiany rozmiaru. Zobacz [zaznaczanie](przegladarka.md#zaznaczanie).

**Wszystko zamknięte, dopóki nie zostanie jawnie otwarte.** Kreda może stać w internecie, więc zapomniane ustawienie ma
blokować dostęp, a nie go dawać.
