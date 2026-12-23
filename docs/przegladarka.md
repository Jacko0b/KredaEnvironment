# Przeglądarka

Klient z repo [KredaClient](https://github.com/Jacko0b/KredaClient/tree/rozwoj): React, TypeScript i Vite.

## Dzisiaj

| Miejsce | Za co odpowiada |
|---|---|
| `src/main.tsx` | adresy stron: `/` i `/tablica/{id}` tylko dla zalogowanych oraz `/zaproszenie` dla każdego |
| `src/Components/TylkoZalogowani.tsx`, `Logowanie.tsx` | [logowanie](#logowanie) w miejscu ekranu, który go wymaga |
| `src/Components/MojeTablice.tsx` | lista moich tablic, nowa tablica i wylogowanie |
| `src/Components/Tablica.tsx` | wejście na tablicę: ładowanie, brak dostępu albo `Whiteboard.tsx` |
| `src/Components/Zaproszenie.tsx`, `NoweKonto.tsx` | [wejście z linku](#zaproszenie): dołączenie albo założenie konta |
| `src/Components/Zapros.tsx`, `OknoZaproszen.tsx` | przycisk „Zaproś” właściciela i jego okno. Części okna: `TworzenieLinku.tsx`, `ListaZaproszen.tsx`, `ListaCzlonkow.tsx`. |
| `src/Components/Okienko.tsx`, `Pole.tsx`, `Komunikat.tsx` | wspólne części ekranów: wąski panel, pole formularza, ramka z komunikatem |
| `src/Components/Whiteboard.tsx` | ekran tablicy: warstwy, nazwa i paski narzędzi |
| `src/Components/useDrawing.ts` | ołówek, gumka i kropki w tle |
| `src/Components/useZoomPan.ts`, `usePanning.ts` | przybliżanie kółkiem i przesuwanie łapką |
| `src/polaczenie/` | wszystko, co rozmawia z serwerem: żądania, stan sesji i pobieranie danych ekranu |
| `src/App.scss` | wygląd całej aplikacji |

Tablica to dwa elementy `canvas` wielkości okna: rysunek i kropki. Kreska powstaje od razu na
rysunku i nie jest nigdzie zapamiętana.

Czego jeszcze nie ma, choć widać to na ekranie albo w kodzie:

- **Rysowania z innymi.** Klient nie wysyła rysunku i nie pokazuje innych osób.
- **Działania części przycisków.** Strzałka, obraz i tekst dają się wybrać, ale nic nie robią. Plus i minus
  nie reagują na kliknięcie.

### Logowanie

Logowanie nie ma własnego adresu. Gdy sesji nie ma, pokazuje się zamiast ekranu, a adres strony zostaje, więc po zalogowaniu
wraca ta sama tablica. Klucza sesji strona nie widzi, bo ciasteczko ma `HttpOnly`. O braku sesji decyduje wyłącznie odpowiedź
401 na żądanie, które jej wymaga. Rozpoznaje ją jedno miejsce: `src/polaczenie/sesja.ts`.

### Zaproszenie

Link ma postać `/zaproszenie#KLUCZ`. Ekran pyta serwer tylko o to, kto jest zalogowany, i według stanu sesji pokazuje przycisk
„Dołącz do tablicy”, formularz nowego konta albo zwykłe logowanie. Klucz wysyła dopiero przycisk, w treści żądania, i dopiero
wtedy okazuje się, czy zaproszenie działa. Wejście na tablicę zastępuje wpis w historii, żeby klucz nie został pod „Wstecz”.

## Plan

- Rysowanie na żywo przez zwykły WebSocket, także w `src/polaczenie/`.
- Tablica jako osobny moduł bez Reacta, a w React tylko panele i przyciski, żeby ruch myszy ich nie odświeżał.
- Nieskończona tablica podzielona na kawałki: ładuje się tylko to, co widać.
