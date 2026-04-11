# CLAUDE.md — Szablon Python Project
# Projekt: {{NAZWA_PROJEKTU}} | Python | {{DATA}}

## Konfiguracja

```yaml
python: "3.12"
env: venv  # lub conda
type: {{script | package | service | ml}}
```

## CRISPY RULES — Python

1. **TYPE HINTS** — Zawsze type hints w nowym kodzie
2. **VENV** — Zawsze w virtualenv, nigdy globalnie
3. **LOGGING** — Używaj logging, nie print()
4. **PATHLIB** — Używaj pathlib.Path, nie os.path
5. **SCIF MANDATORY** — Każdy kod z nagłówkiem SCIF

## Środowisko

```bash
python -m venv .venv
source .venv/bin/activate  # Linux/Mac
pip install -r requirements.txt
```

## Struktura

```
{{projekt}}/
├── src/{{projekt}}/
│   ├── __init__.py
│   └── main.py
├── tests/
├── requirements.txt
├── pyproject.toml
└── CLAUDE.md
```
