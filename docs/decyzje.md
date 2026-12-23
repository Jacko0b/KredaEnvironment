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

## Plan

**WebSocket i JSON zamiast SignalR.** SignalR został po serwerze .NET. Zwykły WebSocket nie wymaga po stronie klienta
żadnej biblioteki.

**Wszystko zamknięte, dopóki nie zostanie jawnie otwarte.** Kreda może stać w internecie, więc zapomniane ustawienie ma
blokować dostęp, a nie go dawać.
