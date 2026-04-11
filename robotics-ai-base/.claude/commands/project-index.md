# /project-index — Zaktualizuj Indeks Projektu

Użycie: `/project-index [--full]`

## Protokół Indeksowania

> Cel: Mapa projektu aktualnie odzwierciedlająca stan plików.
> Uruchamiaj: po dodaniu nowych modułów/pakietów lub gdy `_INDEX.md` jest nieaktualny.

### Tryb Domyślny (bez --full)
Zaktualizuj tylko `docs/knowledge/_INDEX.md` i `_TOC.md` na podstawie ostatnich zmian.

### Tryb Pełny (--full)
Wykonaj pełny re-scan projektu:

**Krok 1: Struktura ROS2 (jeśli projekt ROS2)**
```bash
# Znajdź wszystkie pakiety ROS2
find . -name "package.xml" -not -path "*/build/*" -not -path "*/install/*"

# Wylistuj wszystkie node'y
find . -name "*.cpp" -path "*/src/*" | head -30
find . -name "*.py" -path "*/scripts/*" | head -30
```

**Krok 2: Przejrzyj docs/knowledge/**
Przejrzyj wszystkie pliki w `docs/knowledge/` i zaktualizuj `_INDEX.md` i `_TOC.md`.

**Krok 3: Wygeneruj Mapę Projektu**
Stwórz/zaktualizuj `docs/architecture/project-map.md`:
```markdown
# Mapa Projektu: {{NAZWA}}
**Data**: {{DATA}}

## Pakiety/Moduły
{{lista pakietów z opisem}}

## Topiki ROS2 (jeśli relevantne)
{{główne topiki}}

## Serwisy / Akcje
{{lista}}

## Pliki Konfiguracyjne
{{lista z opisem}}
```

**Krok 4: Zaktualizuj _KNOWLEDGE_BASE.md**
Sprawdź czy `docs/knowledge/_KNOWLEDGE_BASE.md` wymaga aktualizacji.

### Wynik
```
Indeks zaktualizowany:
- Nowe wpisy: N
- Zaktualizowane: M
- Mapa projektu: docs/architecture/project-map.md
```

---
*Wzorzec: InfiAgent (multi-level hierarchy) + periodic state consolidation*
