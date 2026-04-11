# /session-start — Rozpocznij Sesję Pracy

Wykonaj następujące kroki na początku każdej sesji pracy:

## Krok 1: Wczytaj Stan Projektu
Przeczytaj plik `docs/_stan_projektu.md`. Podaj krótkie podsumowanie:
- Co było zrobione ostatnio?
- Co jest aktualnie w toku?
- Jakie są znane problemy?

## Krok 2: Sprawdź Bazę Wiedzy
Przeczytaj `docs/knowledge/_INDEX.md`. Czy jest coś relevantnego do dzisiejszego celu?

## Krok 3: Zapytaj o Cel Sesji
"Jaki jest cel tej sesji? Co chcesz osiągnąć?"

## Krok 4: Zaloguj Rozpoczęcie Sesji
Dopisz (append) do `docs/sessions/session_YYYY-MM-DD_HH-MM.md`:
```markdown
## Sesja: {{DATA_CZAS}}
**Cel**: {{podany przez użytkownika cel}}
**Stan wejściowy**: {{krótkie podsumowanie z _stan_projektu.md}}
**Wykonano**:
```

## Krok 5: Potwierdź Gotowość
"Gotowy do pracy. Zaczynam od: {{pierwszy krok do celu}}."

---
*Wzorzec: InfiAgent (file-centric state) + LLMs-aren't-Scientists (session logging)*
