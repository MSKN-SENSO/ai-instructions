# /analyze-file — Analizuj Duży Plik (Adaptive Chunking)

Użycie: `/analyze-file <ścieżka_do_pliku> [--cel="co chcesz znaleźć"]`

## Protokół Analizy Dużych Plików

> Zasada: Nigdy nie ładuj całego dużego pliku do kontekstu.
> Wzorzec RLM: adaptive chunking + wyniki do pliku.

### Krok 1: Sprawdź Rozmiar
```
< 200 linii   → czytaj całość od razu
200-500 linii → czytaj w 2-3 sekcjach
500-2000 linii → adaptive chunking (poniżej)
> 2000 linii  → rozważ subagenta (External Attention Pipeline)
```

### Krok 2: Adaptive Chunking
Dla pliku > 500 linii:

**2a. Przeczytaj strukturę** (pierwsze 50 linii + ostatnie 20 linii)
- Jaki to typ pliku?
- Jakie są główne sekcje/klasy/funkcje?
- Czy jest TOC/spis treści w pliku?

**2b. Zidentyfikuj relevantne sekcje**
Na podstawie podanego celu (`--cel`), znajdź które sekcje są potrzebne.
Użyj grep/search aby zlokalizować kluczowe słowa.

**2c. Czytaj tylko relevantne sekcje**
Czytaj sekcje od-do, nie cały plik.

**2d. Zapisz wyniki do pliku**
Utwórz `docs/knowledge/software/{{data}}-analysis-{{slug}}.md` z wynikami analizy.

### Krok 3: Dla Pliku > 2000 linii (External Attention Pipeline)
Zaproponuj: "Ten plik jest bardzo duży ({{N}} linii). Zalecam uruchomienie dedykowanej analizy.
Wyniki zapiszę do `docs/knowledge/`. Kontynuować?"

### Krok 4: Raport
```
Analizowany plik: {{ścieżka}}
Rozmiar: {{N}} linii
Cel: {{cel}}

Wyniki:
{{podsumowanie odkryć}}}

Szczegóły zapisane w: {{ścieżka do pliku wyników}}
```

### Przykłady Użycia
```
/analyze-file src/navigation/path_planner.cpp --cel="algorytm wyznaczania ścieżki"
/analyze-file config/robot_params.yaml --cel="parametry PID"
/analyze-file logs/ros2_bag_2026-03-14.db3 --cel="błędy komunikacji"
```

---
*Wzorzec: RLM (adaptive chunking) + InfiAgent (External Attention Pipeline)*
