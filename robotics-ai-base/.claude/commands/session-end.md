# /session-end — Zakończ Sesję Pracy

Wykonaj następujące kroki na końcu każdej sesji:

## Krok 1: Podsumuj Wykonane Działania
Wypisz wszystko co zostało zrobione w tej sesji (z wynikami PASS/FAIL).

## Krok 2: Zaktualizuj Log Sesji
Dopisz do `docs/sessions/session_YYYY-MM-DD_HH-MM.md`:
```markdown
**Wykonano**:
- [x] {{akcja 1}} → {{wynik}}
- [x] {{akcja 2}} → {{wynik}}
- [ ] {{nieukończone zadanie}} → PRZERWANE: {{powód}}

**Problemy napotkane**:
{{opis problemów, przyczyny, obejścia}}

**Wiedza dodana**:
{{linki do nowych plików w docs/knowledge/}}

**Czas sesji**: {{czas trwania}}
```

> **WAŻNE**: Nie dodawaj sekcji "Następne kroki" — to prowadzi do halucynacji postępu.

## Krok 3: Zaktualizuj Stan Projektu
Nadpisz `docs/_stan_projektu.md` nowym stanem:
- Sekcja "Ostatnio zrobione": z tej sesji
- Sekcja "W toku": co jest aktualnie niezakończone
- Sekcja "Następne zadania": co należy zrobić (priorytetyzowane)
- Sekcja "Znane problemy": aktualna lista

## Krok 4: Zaktualizuj Bazę Wiedzy (jeśli były odkrycia)
Jeśli w sesji rozwiązano problem lub odkryto coś ważnego:
- Użyj `/knowledge-add` aby zalogować odkrycie
- Zaktualizuj `docs/knowledge/_INDEX.md`

## Krok 5: Potwierdź Zamknięcie
"Sesja zakończona. Stan projektu zapisany. Do zobaczenia!"

---
*Wzorzec: InfiAgent (file-centric state) + LLMs-aren't-Scientists (no next-steps hallucination)*
