# Przeglądarka

Klient z repo [KredaClient](https://github.com/Jacko0b/KredaClient/tree/rozwoj): React, TypeScript i Vite.

## Dzisiaj

| Miejsce | Za co odpowiada |
|---|---|
| `src/main.tsx` | adresy stron: `/` i `/whiteboards/{id}` |
| `src/UserContext.tsx` | login zapamiętany w `localStorage`, bez hasła i konta |
| `src/Components/WelcomePage.tsx` | strona powitalna: login i utworzenie tablicy |
| `src/Components/Whiteboard.tsx` | ekran tablicy: warstwy i paski narzędzi |
| `src/Components/useDrawing.ts` | ołówek, gumka i kropki w tle |
| `src/Components/useZoomPan.ts`, `usePanning.ts` | przybliżanie kółkiem i przesuwanie łapką |
| `src/polaczenie/` | wszystko, co rozmawia z serwerem. Na razie utworzenie tablicy. |
| `src/App.scss` | wygląd całej aplikacji |

Tablica to dwa elementy `canvas` wielkości okna: rysunek i kropki. Kreska powstaje od razu na
rysunku i nie jest nigdzie zapamiętana.

Czego jeszcze nie ma, choć widać to na ekranie albo w kodzie:

- **Rysowania z innymi.** Klient nie wysyła rysunku i nie pokazuje innych osób.
- **Działania części przycisków.** Strzałka, obraz i tekst dają się wybrać, ale nic nie robią. Plus i minus oraz wybór
  koloru na stronie powitalnej nie reagują na kliknięcie.

## Plan

- Rysowanie na żywo przez zwykły WebSocket, także w `src/polaczenie/`.
- Tablica jako osobny moduł bez Reacta, a w React tylko panele i przyciski, żeby ruch myszy ich nie odświeżał.
- Nieskończona tablica podzielona na kawałki: ładuje się tylko to, co widać.
