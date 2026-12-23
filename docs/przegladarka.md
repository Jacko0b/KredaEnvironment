# Przeglądarka

Klient z repo [KredaClient](https://github.com/Jacko0b/KredaClient/tree/rozwoj): React, TypeScript i Vite.

## Dzisiaj

| Miejsce | Za co odpowiada |
|---|---|
| `src/main.tsx` | adresy stron: `/` i `/whiteboards/{id}` |
| `src/UserContext.tsx` | login zapamiętany w `localStorage`, bez hasła i konta |
| `src/Components/WelcomePage.tsx` | strona powitalna: login i utworzenie tablicy |
| `src/Components/Whiteboard.tsx` | ekran tablicy: warstwy, paski narzędzi, połączenie |
| `src/Components/useDrawing.ts` | ołówek, gumka, rysowanie i kursory innych osób, kropki w tle |
| `src/Components/useZoomPan.ts`, `usePanning.ts` | przybliżanie kółkiem i przesuwanie łapką |
| `src/App.scss` | wygląd całej aplikacji |

Tablica to trzy elementy `canvas` wielkości okna: rysunek, kursory innych osób i kropki. Kreska powstaje od razu na
rysunku i nie jest nigdzie zapamiętana.

Czego jeszcze nie ma, choć widać to na ekranie albo w kodzie:

- **Rysowania z innymi.** Klient łączy się przez SignalR, którego serwer w Go nie obsługuje.
- **Działania części przycisków.** Strzałka, obraz i tekst dają się wybrać, ale nic nie robią. Plus i minus oraz wybór
  koloru na stronie powitalnej nie reagują na kliknięcie.
- **Ustawianego adresu serwera.** Klient zawsze woła `http://localhost:5000`, a zmiennej `VITE_ADRES_SERWERA`, którą
  opisuje [UMOWA.md](https://github.com/Jacko0b/KredaE2E/blob/rozwoj/UMOWA.md), jeszcze nie czyta.

## Plan

- Rysowanie na żywo przez zwykły WebSocket zamiast SignalR.
- Tablica jako osobny moduł bez Reacta, a w React tylko panele i przyciski, żeby ruch myszy ich nie odświeżał.
- Nieskończona tablica podzielona na kawałki: ładuje się tylko to, co widać.
