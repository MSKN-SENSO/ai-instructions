# Indeks Bazy Wiedzy Projektu
# Projekt: {{NAZWA_PROJEKTU}} | Ostatnia aktualizacja: {{DATA}}

> **Jak używać**: Przeszukaj ten plik ZANIM zaczniesz implementację.
> Każdy wpis zawiera: temat, ścieżkę do pliku, datę dodania, tagi.
> Aktualizuj po każdej sesji komendą `/knowledge-add`.

---

## Szybkie Wyszukiwanie

| Tag | Liczba wpisów |
|-----|--------------|
| #hardware | 0 |
| #ros2 | 0 |
| #slam | 0 |
| #sensor | 0 |
| #bug-fix | 0 |
| #config | 0 |
| #architecture | 0 |

---

## Wpisy Chronologiczne

<!-- FORMAT WPISU:
### [YYYY-MM-DD] Temat
- **Plik**: `docs/knowledge/kategoria/nazwa-pliku.md`
- **Tagi**: #tag1 #tag2
- **Streszczenie**: Jedno zdanie co tam jest.
-->

<!-- Przykład (usuń po dodaniu pierwszego wpisu):
### [2026-03-14] Konfiguracja UWB DW3000 z SPI na RPi5
- **Plik**: `docs/knowledge/hardware/uwb-dw3000-rpi5-config.md`
- **Tagi**: #hardware #uwb #spi #rpi5
- **Streszczenie**: Pinout, konfiguracja SPI, drzewo urządzeń, test połączenia.
-->

*(baza wiedzy jest pusta — dodaj pierwszy wpis po rozwiązaniu pierwszego problemu)*

---

## Indeks Kategorii

### hardware/
*(brak wpisów)*

### software/
*(brak wpisów)*

### problems-solved/
*(brak wpisów)*

### architecture/
*(brak wpisów)*

---

## Instrukcja Aktualizacji

```bash
# Dodaj wpis do indeksu:
/knowledge-add --kategoria=hardware --temat="Opis" --tagi="#tag1 #tag2"

# Szukaj w indeksie:
/knowledge-search <słowo_kluczowe>

# Aktualizuj indeks automatycznie:
/project-index
```
