# Synteza Badań: Praca z Dużymi Plikami i Budowanie Bazy Wiedzy

> Opracowano na podstawie 3 badań naukowych (2026-03).
> Zastosowanie: wytyczne dla pracy AI w projektach robotycznych/inżynieryjnych.

---

## Badanie 1: "Why LLMs Aren't Scientists Yet" (arXiv 2601.03315)

### 6 Trybów Awarii LLM w Pracy Naukowej/Inżynieryjnej

| # | Tryb awarii | Opis | Zastosowanie w robotyce |
|---|-------------|------|------------------------|
| 1 | **Bias on Training Data** | LLM faworyzuje popularne rozwiązania, nawet błędne | Nie ufaj domyślnym sugestiom dla niszowych hardware (UWB, LiDAR) |
| 2 | **Implementation Drift** | Implementacja odchodzi od specyfikacji podczas sesji | Używaj SCIF + TCR-EI przy każdym kodzie |
| 3 | **Memory/Context Issues** | Szczegóły gubią się w długich sesjach | Zapisuj stan do pliku po każdej ważnej decyzji |
| 4 | **Overexcitement** | AI "halucynuje" postęp, zakłada sukces zanim zweryfikowany | Weryfikuj każdy krok na prawdziwym hardware |
| 5 | **Lack of Domain Intelligence** | Brak rozumienia fizyki/elektroniki za kodem | Hierarchia Zaufania Źródeł — zawsze sprawdzaj datasheets |
| 6 | **Lack of Scientific Taste** | AI nie wie co jest ważne vs. trywialne | Ty decydujesz priorytety — AI implementuje |

### 4 Zasady Projektowe

```
1. START ABSTRACT, GROUND LATER
   → Zacznij od architektury/algorytmu, dopiero potem szczegóły implementacyjne
   → Nie rób przedwczesnej optymalizacji

2. VERIFY EVERYTHING
   → Weryfikuj surowe dane, nie podsumowania AI
   → Każde odkrycie hardware → test na fizycznym urządzeniu
   → Każde twierdzenie o API → sprawdź w oficjalnej dokumentacji

3. PLAN FOR FAILURE
   → Zakładaj że coś nie zadziała
   → Miej plan B dla każdego krytycznego komponentu
   → Loguj błędy szczegółowo

4. LOG EVERYTHING (append-only)
   → Logi sesji bez sekcji "następne kroki" (by uniknąć halucynacji postępu)
   → Tylko: Co zrobiono, Co zadziałało, Co nie zadziałało, Dlaczego
```

### Format Logu Sesji (bez "następne kroki")
```markdown
## Sesja: {{DATA}}
**Cel**: {{cel}}
**Wykonano**:
- [x] akcja → wynik (PASS/FAIL)
**Problemy**: {{opis + przyczyna}}
**Wiedza**: {{link do knowledge base}}
```

---

## Badanie 2: "Recursive Language Models (RLM)" (arXiv 2512.24601)

### Kluczowe Odkrycia

**Problem**: LLM z ograniczonym kontekstem nie może przetwarzać dużych zbiorów informacji.

**Rozwiązanie RLM**: REPL z symbolicznymi uchwytami do promptów + sub-wywołania LLM.

```
Wyniki: 91.3% (RLM+GPT-5) vs 0.0% (base GPT-4o) na BrowseComp+
```

### Wzorce do Zastosowania w Projektach

#### 1. Ograniczony kontekst przez metadane
```python
# Zamiast ładować cały plik do kontekstu:
context = {
    "file": "path/to/large_file.cpp",
    "size": "2400 lines",
    "structure": ["namespace X", "class Y", "methods: a, b, c"],
    "relevant_section": "lines 450-520"  # tylko to ładuj
}
```

#### 2. Wyniki do zmiennych/plików, nie do kontekstu
```
Wzorzec RLM:
  wynik = subagent_analyze(plik)  # wynik trafia do pliku
  kontekst += ref(wynik)          # do kontekstu trafia tylko referencja

Nie:
  kontekst += cały_wynik          # rozrasta kontekst
```

#### 3. Adaptive Chunking przez Kod
```python
def analyze_large_ros_package(package_path):
    # Krok 1: Struktura (mały chunk)
    structure = read_package_xml(package_path)

    # Krok 2: Identyfikacja relevantnych plików
    relevant = grep_for_topic(structure, target_topic)

    # Krok 3: Analiza tylko relevantnych (małe chunki)
    for file in relevant:
        analysis = analyze_file(file)
        save_to_knowledge_base(analysis)  # wyniki do pliku

    # Krok 4: Syntetyzuj z pliku, nie z kontekstu
    return load_synthesis(knowledge_base_path)
```

#### 4. Sub-LM Calls dla Zadań Intensywnych Informacyjnie
Gdy masz > 10 plików do przeanalizowania:
- Uruchom osobne sesje/subagenty dla każdego pliku
- Każdy subagent zapisuje wyniki do `docs/knowledge/`
- Główna sesja syntetyzuje z plików, nie z kontekstu

---

## Badanie 3: "InfiAgent" (arXiv 2601.03204)

### Kluczowe Odkrycia

**Problem**: Agent traci kontekst w długich zadaniach (80 papierów = 0.1% coverage).

**Rozwiązanie InfiAgent**: File-centric state + O(1) bounded context + External Attention Pipeline.

```
Wyniki: 80.0% coverage (InfiAgent) vs 0.1% (baseline) na 80-paper task
```

### Wzorce do Zastosowania

#### 1. File-Centric State Management
```
ZASADA: Stan projektu żyje w plikach, nie w kontekście rozmowy.

docs/_stan_projektu.md     ← jedyne źródło prawdy o stanie
docs/knowledge/_INDEX.md   ← mapa całej zgromadzonej wiedzy
docs/sessions/             ← historia sesji (append-only)
```

#### 2. Bounded Reasoning Context O(1)
```
Kontekst rozmowy powinien zawierać:
  ✓ Ostatnie k=10 działań
  ✓ Snapshot stanu z _stan_projektu.md
  ✓ Referencje do plików (nie zawartość)

Kontekst NIE powinien zawierać:
  ✗ Pełne zawartości dużych plików
  ✗ Historia wszystkich poprzednich sesji
  ✗ Pełne logi debugowania
```

#### 3. External Attention Pipeline
```
Wzorzec dla analizy dużych zbiorów:

[Główny Agent]
    │
    ├─[Subagent 1: plik A] ──→ knowledge/analysis_A.md
    ├─[Subagent 2: plik B] ──→ knowledge/analysis_B.md
    ├─[Subagent 3: plik C] ──→ knowledge/analysis_C.md
    │
    └─[Synteza z plików] ──→ knowledge/_SYNTHESIS.md

Główny agent widzi tylko ścieżki, nie zawartość.
```

#### 4. Periodic State Consolidation
```
Co N sesji (N=5 lub gdy _stan_projektu.md > 500 linii):
1. Stwórz snapshot: docs/sessions/snapshot_YYYY-MM.md
2. Kompaktuj _stan_projektu.md do essencji
3. Przenieś historię do sessions/
4. Zaktualizuj _INDEX.md
```

#### 5. Multi-Level Hierarchy (Alpha/Domain/Atomic)
```
Alpha (projekt):   CLAUDE.md, _stan_projektu.md, _INDEX.md
Domain (moduł):    docs/knowledge/{hardware,software,architecture}/
Atomic (zadanie):  docs/sessions/session_DATE.md, problems-solved/
```

---

## Synteza: Wzorce dla Robotyki

### Kiedy Używać Których Wzorców

| Sytuacja | Wzorzec | Źródło |
|----------|---------|--------|
| Analiza nowego hardware | Verify Everything + Hierarchia Zaufania | Badanie 1 |
| Duży plik do analizy | Adaptive Chunking + External Attention | Badania 2, 3 |
| Wiele plików naraz | Sub-LM Calls + File-Centric State | Badania 2, 3 |
| Długa sesja debugowania | Bounded Context + Session Log | Badania 1, 3 |
| Szukanie wcześniej rozwiązanego problemu | Knowledge Base + INDEX | Badania 1, 3 |
| Nowa architektura systemu | Start Abstract + ADR | Badanie 1 |

### Złota Reguła
> **Wiedza gromadzona przez AI trafia do plików — nie do kontekstu rozmowy.**
> Kontekst rozmowy = roboczy scratchpad. Pliki = trwała pamięć projektu.

---

## Narzędzia Implementacyjne w robotics-ai-base

| Narzędzie | Lokalizacja | Cel |
|-----------|-------------|-----|
| Knowledge base | `docs/knowledge/` | Trwała wiedza projektu |
| Session logs | `docs/sessions/` | Historia append-only |
| Project state | `docs/_stan_projektu.md` | Pamięć między sesjami |
| Research synthesis | `.ai/research/` | Synteza materiałów badawczych |
| Slash commands | `.claude/commands/` | Automatyzacja wzorców |

---

*Badania: 2601.03315 (LLMs Scientists), 2512.24601 (RLM), 2601.03204 (InfiAgent)*
*Opracowano: 2026-03-14 | robotics-ai-base v5.1*
