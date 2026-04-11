# robotics-ai-base

Bazowy szablon do pracy z AI (Claude Code) dla projektów robotycznych i embedded.

**Przeznaczenie**: Skopiuj ten repo do nowego projektu i wypełnij `{{...}}` placeholders.

---

## Szybki Start

```bash
# 1. Sklonuj do nowego projektu
git clone https://github.com/MSKN-SENSO/ai-instructions.git
cd ai-instructions/robotics-ai-base

# 2. Utwórz nowy projekt
./scripts/init-project.sh --name="MójProjekt" --type="ros2"

# 3. Przejdź do projektu i edytuj CLAUDE.md
cd MójProjekt
# Wypełnij wszystkie {{...}} placeholders w CLAUDE.md

# 4. Otwórz Claude Code
claude
# Pierwsza komenda: /session-start
```

---

## Struktura Repo

```
robotics-ai-base/
├── CLAUDE.md                    ← Główny plik konfiguracji AI (wypełnij!)
├── README.md
│
├── .claude/commands/            ← Komendy slash (13 komend)
│   ├── session-start.md         /session-start
│   ├── session-end.md           /session-end
│   ├── knowledge-add.md         /knowledge-add
│   ├── knowledge-search.md      /knowledge-search
│   ├── project-index.md         /project-index
│   ├── note.md                  /note
│   ├── analyze-file.md          /analyze-file
│   ├── adr-new.md               /adr-new
│   ├── debug-hw.md              /debug-hw
│   ├── build-check.md           /build-check
│   ├── ros2-check.md            /ros2-check
│   ├── scif-add.md              /scif-add
│   └── research-synthesis.md    /research-synthesis
│
├── .ai/
│   ├── prompts/
│   │   ├── session-init.md      ← Szablon 02_prompt (statyczny, generuj raz)
│   │   ├── session-message.md   ← Szablon 01_wiadomosc (dynamiczny, każda sesja)
│   │   └── code-review.md       ← Prompt do code review
│   ├── context/
│   │   ├── ros2-conventions.md  ← Konwencje ROS2 Jazzy
│   │   └── embedded-patterns.md ← Wzorce STM32/ESP32
│   └── research/
│       └── knowledge-and-large-files.md ← Synteza badań (InfiAgent, RLM, LLMs)
│
├── docs/
│   ├── _stan_projektu.md        ← Stan projektu (aktualizuj co sesję!)
│   └── knowledge/
│       ├── _INDEX.md            ← Indeks bazy wiedzy
│       ├── _TOC.md              ← Spis treści
│       ├── _KNOWLEDGE_BASE.md   ← Skompilowana wiedza
│       ├── hardware/
│       ├── software/
│       ├── problems-solved/
│       └── architecture/
│
├── scripts/
│   └── init-project.sh          ← Inicjalizacja nowego projektu
│
└── templates/
    ├── ros2/CLAUDE.md           ← Uproszczony CLAUDE.md dla ROS2
    ├── stm32/CLAUDE.md          ← Uproszczony CLAUDE.md dla STM32
    ├── esp32/
    ├── arduino/
    └── python/
```

---

## Kluczowe Koncepty

### Framework V5
System współpracy z AI oparty na 4 rolach (Ekspert/Nauczyciel/Partner/Asystent),
Zasadzie Krytyczności, SCIF (Structured Code Insertion Format) i TCR-EI.

### Zarządzanie Wiedzą (InfiAgent pattern)
Wiedza żyje w plikach `docs/knowledge/`, nie w kontekście rozmowy.
Zawsze szukaj w bazie wiedzy PRZED implementacją: `/knowledge-search`.

### Praca z Dużymi Plikami (RLM pattern)
Adaptive chunking: czytaj strukturę → identyfikuj sekcje → czytaj relevantne.
Wyniki analizy trafiają do pliku, nie rozrastają kontekstu.

### Logi Sesji (LLMs-aren't-Scientists pattern)
Append-only logi bez sekcji "następne kroki".
Format: Co zrobiono → Wynik (PASS/FAIL) → Problemy → Wiedza dodana.

---

## Komendy Slash

| Komenda | Kiedy używać |
|---------|-------------|
| `/session-start` | Na początku KAŻDEJ sesji |
| `/session-end` | Na końcu KAŻDEJ sesji |
| `/knowledge-search` | PRZED implementacją nowej funkcji |
| `/knowledge-add` | Po rozwiązaniu problemu |
| `/note --typ=bledy` | Po naprawieniu buga |
| `/debug-hw` | Gdy coś nie działa na hardware |
| `/ros2-check` | Gdy ROS2 nie odpowiada |
| `/analyze-file` | Gdy plik > 500 linii |
| `/adr-new` | Przy ważnej decyzji architektonicznej |

---

## Podstawa Merytoryczna

Szablon oparty na:
- **V5 Framework** (własny system współpracy z AI)
- **przeprogramowani/claude-code-gha** (CLAUDE.md pattern, GHA workflows)
- **"Why LLMs Aren't Scientists Yet"** (arXiv 2601.03315) — 6 trybów awarii, Verify Everything
- **"Recursive Language Models"** (arXiv 2512.24601) — adaptive chunking, bounded context
- **"InfiAgent"** (arXiv 2601.03204) — file-centric state, O(1) context, External Attention Pipeline

---

*robotics-ai-base v5.1 | MSKN-SENSO | 2026*
