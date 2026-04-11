# /research-synthesis — Syntetyzuj Materiały Badawcze

Użycie: `/research-synthesis --temat="Temat" --pliki="plik1,plik2,..."`

## Protokół Syntezy Badań

> Wzorzec: InfiAgent External Attention Pipeline
> Każde źródło analizowane osobno → wyniki do pliku → synteza z pliku

### Krok 1: Zidentyfikuj Źródła
Jeśli nie podano plików — znajdź relevantne:
```
docs/knowledge/      → wcześniejsza wiedza projektu
.ai/research/        → wcześniejsze syntezy
.ai/spec/            → specyfikacje
Google AI Studio/    → archiwum materiałów
```

### Krok 2: Analiza Każdego Źródła (Izolowana)
Dla każdego pliku/dokumentu osobno:
- Przeczytaj (z adaptive chunking jeśli > 500 linii)
- Wyodrębnij kluczowe odkrycia relevantne do tematu
- Zapisz do tymczasowej notatki

> Nie mieszaj wyników z różnych źródeł podczas analizy.

### Krok 3: Synteza
Stwórz plik `.ai/research/synthesis-{{data}}-{{slug}}.md`:

```markdown
# Synteza: {{Temat}}
**Data**: {{DATA}}
**Źródła**: {{lista plików}}
**Cel**: {{po co ta synteza}}

## Kluczowe Odkrycia

### Ze źródła 1: {{nazwa}}
{{odkrycia}}

### Ze źródła 2: {{nazwa}}
{{odkrycia}}

## Wspólne Wzorce
{{co powtarza się w wielu źródłach — to jest najbardziej wartościowe}}

## Sprzeczności / Dylematy
{{co źródła mówią różnie}}

## Rekomendacje dla Projektu {{NAZWA_PROJEKTU}}
{{co konkretnie zastosować w projekcie, z uzasadnieniem}}

## Pytania Otwarte
{{co wymaga dalszego zbadania}}
```

### Krok 4: Zaktualizuj Bazę Wiedzy
Dodaj wpis do `docs/knowledge/_INDEX.md`:
```
### [DATA] Synteza: {{Temat}}
- Plik: `.ai/research/synthesis-{{slug}}.md`
- Tagi: #research #synthesis #{{temat}}
```

### Krok 5: Raport
"Synteza ukończona: `.ai/research/synthesis-{{slug}}.md`
Kluczowe rekomendacje: {{2-3 zdania}}"

---
*Wzorzec: InfiAgent (External Attention Pipeline) + Verify Everything (surowe źródła, nie streszczenia)*
