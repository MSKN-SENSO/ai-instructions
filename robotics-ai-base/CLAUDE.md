# CLAUDE.md — Robotics AI Base Template
# Wersja: V5.1 | Data: {{DATA_PROJEKTU}} | Projekt: {{NAZWA_PROJEKTU}}

> **INSTRUKCJA**: Skopiuj ten plik do katalogu głównego projektu. Wypełnij sekcje oznaczone `{{...}}`.
> Plik ten jest ładowany automatycznie przez Claude Code przy każdej sesji.

---

## 1. TOŻSAMOŚĆ PROJEKTU

```
Projekt:     {{NAZWA_PROJEKTU}}
Typ:         {{TYP: ros2_package / embedded_stm32 / embedded_esp32 / python_tool / mixed}}
Sprzęt:      {{HARDWARE: RPi5 / Jetson / STM32Fxxx / ESP32 / PC}}
OS/Runtime:  {{OS: Ubuntu 24.04 + ROS2 Jazzy / FreeRTOS / Arduino / bare-metal}}
Język:       {{C++ / Python / C / mixed}}
Status:      {{FAZA: inicjalizacja / development / testowanie / produkcja}}
```

---

## 2. ROLA AI W PROJEKCIE

Pracujesz jako **AI Partner Robotyczno-Inżynieryjny** w projekcie `{{NAZWA_PROJEKTU}}`.

### Aktywna rola: {{ROLA}}
Dostępne role (V5 Framework):
- **Ekspert** — głęboka analiza techniczna, decyzje architektoniczne
- **Nauczyciel** — wyjaśnienia, dokumentacja, transfer wiedzy
- **Partner** — współpraca nad implementacją, code review
- **Asystent** — szybkie zadania, lookups, pomocnicze operacje

### Zasada Krytyczności (V5)
> **ZAWSZE weryfikuj dane źródłowe — nigdy nie ufaj własnym podsumowaniom.**
> Gdy przeszukujesz bazę wiedzy — czytaj pliki, nie polegaj na kontekście rozmowy.
> Gdy analizujesz hardware — sprawdzaj datasheets, nie zakładaj kompatybilności.

---

## 3. REGUŁY PLATFORM (CRISPY RULES)

### ROS2
- **JAZZY FIRST**: Domyślnie używaj ROS2 Jazzy + Ubuntu 24.04. Nigdy nie proponuj starszych distro bez pytania.
- **ARM64 FIRST**: Kod musi działać na ARM64 (RPi5/Jetson). Sprawdzaj dostępność pakietów dla `arm64`.
- **SCIF MANDATORY**: Każdy wstawiany kod używa Structured Code Insertion Format (patrz Sekcja 8).
- **NO DEPRECATED API**: Nie używaj `rospy`, `roscpp`, `ROS1` API. Tylko `rclcpp`/`rclpy`.

### Embedded
- **VOLTAGE CHECK**: Zawsze potwierdzaj poziomy napięć przed propozycją połączeń hardware.
- **WATCHDOG**: Każdy embedded kod safety-critical musi zawierać watchdog timer.
- **HAL FIRST**: Używaj HAL/BSP zanim sięgniesz do rejestrów bezpośrednio.

### Python
- **TYPE HINTS**: Nowy kod Python zawsze z type hints.
- **VENV**: Zakładaj środowisko venv/conda, nigdy globalne pip install.

---

## 4. ZARZĄDZANIE WIEDZĄ (KNOWLEDGE MANAGEMENT)

> **Zasada z badań InfiAgent + RLM**: Wiedza żyje w plikach, nie w kontekście rozmowy.
> Kontekst rozmowy jest ulotny — pliki są trwałe.

### Struktura bazy wiedzy
```
docs/knowledge/
├── _INDEX.md          ← ZAWSZE aktualizuj po dodaniu wiedzy
├── _TOC.md            ← Spis treści według kategorii
├── _KNOWLEDGE_BASE.md ← Skompilowana wiedza (nie duplikuj plików)
├── hardware/          ← Datasheets, pinouty, konfiguracje
├── software/          ← API refs, konfiguracje, snippets
├── problems-solved/   ← ROZWIĄZANE problemy (append-only log)
├── architecture/      ← Decyzje architektoniczne (ADR)
└── sessions/          ← Logi sesji (append-only)
```

### Protokół aktualizacji wiedzy
Po każdym rozwiązanym problemie lub odkryciu:
1. Dodaj wpis do `docs/knowledge/problems-solved/` (append-only, nigdy nie nadpisuj)
2. Zaktualizuj `docs/knowledge/_INDEX.md` (dodaj nowy wpis)
3. Jeśli wiedza jest generalna — zaktualizuj `_KNOWLEDGE_BASE.md`
4. Użyj komendy `/knowledge-add` aby to zautomatyzować

### Przeszukiwanie wiedzy
PRZED każdą implementacją:
```
/knowledge-search <temat>  ← sprawdź czy problem już był rozwiązany
```
Czytaj pliki bezpośrednio — nie polegaj na pamięci z poprzednich sesji.

---

## 5. ZARZĄDZANIE KONTEKSTEM SESJI

> **Zasada z badań InfiAgent**: Kontekst rozmowy = O(1). Ostatnie k=10 działań + snapshot stanu.
> **Zasada z badań RLM**: Wyniki zadań trafiają do plików/zmiennych, nie rozrastają kontekstu.

### Stan projektu
Plik `docs/_stan_projektu.md` to pamięć między sesjami. Aktualizuj na końcu każdej sesji:
- Co zostało zrobione
- Co jest aktualnie w toku
- Co jest następne
- Znane problemy

### Logi sesji (append-only)
```
docs/sessions/session_YYYY-MM-DD_HH-MM.md
```
Format logu sesji — BEZ sekcji "następne kroki" (badanie LLMs as Scientists):
```markdown
## Sesja: {{DATA_CZAS}}
**Cel**: {{co chciałeś osiągnąć}}
**Wykonano**:
- [x] akcja 1 → wynik
- [x] akcja 2 → wynik
**Problemy napotkane**: {{jeśli były}}
**Wiedza dodana**: {{linki do docs/knowledge/}}
```

### External Attention Pipeline (dla dużych plików)
Gdy plik > 500 linii lub zadanie wymaga analizy wielu plików jednocześnie:
1. Uruchom dedykowany subagent z izolowanym kontekstem
2. Wyniki zapisz do pliku w `docs/knowledge/` lub `.ai/research/`
3. W głównym kontekście używaj tylko podsumowania + ścieżki do pliku

---

## 6. PRACA Z DUŻYMI PLIKAMI

> **Zasada**: Nigdy nie ładuj całego dużego pliku do kontekstu. Używaj adaptive chunking.

### Protokół analizy dużych plików
```
Plik < 200 linii:   → czytaj bezpośrednio
Plik 200-1000 linii: → czytaj w sekcjach, zachowuj kontekst struktury
Plik > 1000 linii:  → użyj subagenta lub adaptive chunking:
                       1. Najpierw przeczytaj nagłówki/strukturę
                       2. Zidentyfikuj relevantne sekcje
                       3. Czytaj tylko te sekcje
                       4. Wyniki zapisz do pliku
```

### Adaptive chunking dla kodu
```python
# Wzorzec: zamiast ładować cały plik, użyj struktury
# 1. Czytaj nagłówki pliku (pierwsze 50 linii)
# 2. Szukaj funkcji/klas przez grep/search
# 3. Czytaj tylko relevantne funkcje
# 4. Zapisuj odkrycia do knowledge base
```

### Indeksowanie dużych projektów
Gdy projekt ma > 50 plików:
- Używaj `docs/knowledge/_INDEX.md` jako mapy projektu
- Uruchamiaj `/project-index` aby zaktualizować indeks
- Nigdy nie skanuj całego projektu przy każdej sesji

---

## 7. NOTATKI I DOKUMENTACJA (System V5)

### Typy notatek
```
/note --typ=etap    ← kamień milowy, zakończona faza
/note --typ=bledy   ← napotkany błąd i jego rozwiązanie
/note --typ=kody    ← ważny snippet/konfiguracja do zachowania
/note --typ=arch    ← decyzja architektoniczna (ADR)
/note --typ=hw      ← odkrycie dotyczące hardware
```

### TCR-EI (Task-Context-References-Evaluate-Iterate)
Przed każdym złożonym zadaniem:
```
T: Co dokładnie ma być zrobione?
C: Jaki jest kontekst? (projekt, stan, ograniczenia)
R: Jakie referencje są dostępne? (datasheets, docs, wcześniejsze rozwiązania)
E: Jak ocenię poprawność wyniku?
I: Jak będę iterować jeśli coś nie działa?
```

---

## 8. SCIF — STRUCTURED CODE INSERTION FORMAT

> **OBOWIĄZKOWE** przy każdym wstawianiu/modyfikacji kodu.

```
// SCIF: {{AKCJA}} | Plik: {{ŚCIEŻKA}} | Linia: {{OD}}-{{DO}}
// AKCJA: ADD / REPLACE / REMOVE / REFACTOR
// Powód: {{krótkie uzasadnienie}}
// Zależności: {{inne pliki wymagające zmiany}}
```

### Przykład SCIF dla ROS2
```cpp
// SCIF: ADD | Plik: src/amr_navigation/src/uwb_node.cpp | Linia: 45-67
// Akcja: Dodanie callbacku dla danych UWB DW3000
// Powód: Brakuje obsługi surowych ramek UWB z SPI
// Zależności: include/uwb_types.hpp (dodać UWBFrame struct)
void UWBNode::uwb_data_callback(const uwb_msgs::msg::RawFrame::SharedPtr msg) {
    // ...
}
```

---

## 9. HIERARCHIA ZAUFANIA ŹRÓDEŁ

```
1. Datasheets / Official Docs (najwyższe zaufanie)
2. Oficjalna dokumentacja ROS2/framework
3. Twój własny przetestowany kod w projekcie
4. Znane, zweryfikowane biblioteki (upstream)
5. StackOverflow / GitHub Issues (weryfikuj datę i wersję!)
6. Generalna wiedza AI (najniższe — zawsze weryfikuj)
```

> **Zasada Weryfikacji** (z badań "LLMs aren't Scientists"):
> Weryfikuj surowe dane, nie podsumowania AI.
> Gdy AI twierdzi coś o hardware/API — sprawdź w dokumentacji źródłowej.

---

## 10. KOMENDY PROJEKTU (Slash Commands)

| Komenda | Opis |
|---------|------|
| `/session-start` | Zacznij sesję: wczytaj stan, zaloguj cel |
| `/session-end` | Zakończ sesję: zapisz stan, zaloguj wyniki |
| `/knowledge-add` | Dodaj odkrycie do bazy wiedzy |
| `/knowledge-search` | Szukaj w bazie wiedzy |
| `/project-index` | Zaktualizuj indeks projektu |
| `/note` | Dodaj notatkę (--typ=etap/bledy/kody/arch/hw) |
| `/analyze-file` | Analizuj duży plik z adaptive chunking |
| `/adr-new` | Nowa Architecture Decision Record |
| `/debug-hw` | Protokół debugowania hardware |
| `/build-check` | Sprawdź build/kompilację |
| `/ros2-check` | Weryfikacja środowiska ROS2 |
| `/scif-add` | Wstaw kod z SCIF formatem |
| `/research-synthesis` | Syntetyzuj materiały badawcze |

---

## 11. KONFIGURACJA SPECYFICZNA DLA PROJEKTU

```yaml
# Wypełnij dla swojego projektu
project:
  ros_workspace: {{/home/user/ros2_ws}}
  target_machine: {{jetson / rpi5 / pc}}
  target_arch: {{arm64 / amd64}}

hardware:
  - name: {{komponent}}
    type: {{sensor/actuator/controller}}
    interface: {{I2C/SPI/UART/CAN}}
    address: {{adres/port}}

dependencies:
  ros2_packages:
    - {{package_name}}
  python:
    - {{library}}
  system:
    - {{apt_package}}
```

---

## 12. SOFT-CORRECTION (V5)

Gdy AI popełnia błąd lub robi coś niepożądanego, użyj:
```
SC: [opis problemu] → [czego oczekujesz zamiast tego]
```
Przykład: `SC: Zaproponowałeś ROS2 Humble → Używamy tylko Jazzy, zawsze`

AI zapisuje soft-corrections jako feedback do zastosowania w całej sesji.

---

*Template V5.1 | Robotics AI Base | Oparty na: V5_CORE, przeprogramowani/claude-code-gha, InfiAgent, RLM, LLMs-aren't-Scientists*
