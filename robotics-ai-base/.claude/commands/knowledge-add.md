# /knowledge-add — Dodaj Wiedzę do Bazy

Użycie: `/knowledge-add [--kategoria=hardware|software|problems-solved|architecture] [--temat="Opis"] [--tagi="#tag1 #tag2"]`

## Protokół Dodawania Wiedzy

### Krok 1: Określ Kategorię
Jeśli nie podano kategorii, zapytaj:
- `hardware` — konfiguracja sprzętu, pinouty, kalibracje
- `software` — API, konfiguracje, snippety kodu
- `problems-solved` — rozwiązane błędy/problemy
- `architecture` — decyzje architektoniczne (ADR)

### Krok 2: Stwórz Plik Wiedzy
Utwórz plik `docs/knowledge/{{kategoria}}/{{data}}-{{slug-tematu}}.md`:

```markdown
# {{Temat}}
**Data**: {{YYYY-MM-DD}}
**Kategoria**: {{kategoria}}
**Tagi**: {{tagi}}
**Projekt**: {{NAZWA_PROJEKTU}}

## Problem / Kontekst
{{co było problemem lub dlaczego ta wiedza jest ważna}}

## Rozwiązanie / Odkrycie
{{co znaleziono, jak rozwiązano}}

## Kod / Konfiguracja
```{{język}}
{{kod lub konfiguracja}}
```

## Weryfikacja
{{jak potwierdzono że to działa}}

## Linki / Źródła
- {{link do dokumentacji}}
- {{link do datasheet}}
```

### Krok 3: Zaktualizuj _INDEX.md
Dopisz (append) do `docs/knowledge/_INDEX.md`:
```markdown
### [{{DATA}}] {{Temat}}
- **Plik**: `docs/knowledge/{{ścieżka}}`
- **Tagi**: {{tagi}}
- **Streszczenie**: {{jedno zdanie}}
```

### Krok 4: Zaktualizuj _TOC.md
Dodaj wpis w odpowiedniej sekcji `docs/knowledge/_TOC.md`.

### Krok 5: Potwierdź
"Wiedza dodana: `{{ścieżka do pliku}}`. Indeks zaktualizowany."

---
*Wzorzec: InfiAgent (file-centric state) + Append-only logs*
