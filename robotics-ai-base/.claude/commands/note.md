# /note — Dodaj Notatkę (System V5)

Użycie: `/note --typ=etap|bledy|kody|arch|hw [--tytul="Tytuł"]`

## Typy Notatek

### `--typ=etap` — Kamień Milowy
Dopisz do `docs/sessions/` bieżącej sesji:
```markdown
### ETAP: {{tytuł}}
**Data**: {{DATA_CZAS}}
**Opis**: {{co zostało ukończone}}
**Stan**: ✓ ZAKOŃCZONY
```
Zaktualizuj `docs/_stan_projektu.md` sekcję "Ostatnio zrobione".

### `--typ=bledy` — Błąd i Rozwiązanie
Utwórz lub dopisz do `docs/knowledge/problems-solved/{{data}}-{{slug}}.md`:
```markdown
## Błąd: {{opis błędu}}
**Data**: {{DATA}}
**Kontekst**: {{co robiono gdy wystąpił błąd}}
**Komunikat błędu**: `{{pełny komunikat błędu}}`
**Przyczyna**: {{co było przyczyną}}
**Rozwiązanie**: {{jak naprawiono}}
**Weryfikacja**: {{jak potwierdzono naprawę}}
```
Zaktualizuj `docs/knowledge/_INDEX.md`.

### `--typ=kody` — Ważny Snippet/Konfiguracja
Utwórz `docs/knowledge/software/{{data}}-{{slug}}.md`:
```markdown
## {{Tytuł}}
**Data**: {{DATA}}
**Kontekst użycia**: {{kiedy tego używać}}
```{{język}}
{{kod}}
```
**Uwagi**: {{ważne uwagi dotyczące kodu}}
```
Zaktualizuj `docs/knowledge/_INDEX.md`.

### `--typ=arch` — Decyzja Architektoniczna (ADR)
Utwórz `docs/knowledge/architecture/adr-{{numer}}-{{slug}}.md`:
```markdown
# ADR-{{N}}: {{Tytuł Decyzji}}
**Data**: {{DATA}}
**Status**: Zaproponowany | Zaakceptowany | Odrzucony | Zastąpiony

## Kontekst
{{dlaczego ta decyzja jest potrzebna}}

## Rozważane Opcje
1. {{opcja 1}} — {{zalety/wady}}
2. {{opcja 2}} — {{zalety/wady}}

## Decyzja
{{co wybrano i dlaczego}}

## Konsekwencje
{{co to oznacza dla projektu}}
```

### `--typ=hw` — Odkrycie Hardware
Utwórz `docs/knowledge/hardware/{{data}}-{{slug}}.md`:
```markdown
## {{Komponent}}: {{Odkrycie}}
**Data**: {{DATA}}
**Sprzęt**: {{nazwa, wersja, S/N jeśli relevantne}}
**Środowisko**: {{OS, framework, wersje}}
**Odkrycie**: {{co znaleziono}}
**Weryfikacja**: {{jak zweryfikowano}}
**Źródło**: {{datasheet/doc link}}
```

---
*Wzorzec: V5 System Notatek + InfiAgent (file-centric state)*
