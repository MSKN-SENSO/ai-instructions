# /adr-new — Nowa Architecture Decision Record

Użycie: `/adr-new --temat="Temat Decyzji"`

## Protokół ADR

Architecture Decision Records dokumentują ważne decyzje architektoniczne.
Gdy raz podjęta decyzja — jest zapisana na zawsze (append-only).

### Krok 1: Znajdź Następny Numer ADR
Sprawdź `docs/knowledge/architecture/` — ile jest plików `adr-*.md`?
Następny numer = max + 1 (zaczynamy od ADR-001).

### Krok 2: Utwórz Plik ADR
Utwórz `docs/knowledge/architecture/adr-{{NNN}}-{{slug}}.md`:

```markdown
# ADR-{{NNN}}: {{Tytuł Decyzji}}

**Data**: {{YYYY-MM-DD}}
**Status**: Zaproponowany
**Autor**: {{użytkownik}}

## Kontekst

{{Opisz problem który wymaga decyzji. Co się dzieje? Jakie są ograniczenia?
Jakie siły działają na tę decyzję (techniczne, czasowe, zasobowe)?}}

## Rozważane Opcje

### Opcja 1: {{Nazwa}
**Opis**: {{opis}}
**Zalety**:
- {{zaleta 1}}
**Wady**:
- {{wada 1}}

### Opcja 2: {{Nazwa}}
**Opis**: {{opis}}
**Zalety**:
- {{zaleta 1}}
**Wady**:
- {{wada 1}}

## Decyzja

Wybrano: **Opcja {{N}}: {{Nazwa}}**

**Uzasadnienie**: {{dlaczego ta opcja, z uwzględnieniem kontekstu projektu}}

## Konsekwencje

**Pozytywne**:
- {{co zyskujemy}}

**Negatywne / Ryzyka**:
- {{czego się wyrzekamy, jakie ryzyka}}

**Akcje wymagane**:
- [ ] {{co trzeba zrobić w wyniku tej decyzji}}
```

### Krok 3: Zaktualizuj Indeks
Dodaj wpis do `docs/knowledge/_INDEX.md` i `_TOC.md`.

### Krok 4: Potwierdź
"ADR-{{NNN}} utworzone: `docs/knowledge/architecture/adr-{{NNN}}-{{slug}}.md`"

---
*Wzorzec: V5 (Hierarchia Zaufania) + LLMs-aren't-Scientists (Plan For Failure)*
