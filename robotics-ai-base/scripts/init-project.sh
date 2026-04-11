#!/bin/bash
# init-project.sh — Inicjalizacja Nowego Projektu z Szablonu robotics-ai-base
# Użycie: ./scripts/init-project.sh --name="NazwaProjektu" --type="ros2|embedded|python"

set -euo pipefail

# --- Konfiguracja ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$(dirname "$SCRIPT_DIR")"

# --- Parsowanie argumentów ---
PROJECT_NAME=""
PROJECT_TYPE="ros2"

for arg in "$@"; do
    case $arg in
        --name=*)
            PROJECT_NAME="${arg#*=}"
            ;;
        --type=*)
            PROJECT_TYPE="${arg#*=}"
            ;;
        --help|-h)
            echo "Użycie: $0 --name=NazwaProjektu [--type=ros2|embedded|python]"
            echo ""
            echo "Tworzy nowy projekt na podstawie szablonu robotics-ai-base."
            echo "Plik CLAUDE.md i struktura docs/ zostaną skopiowane i zaktualizowane."
            exit 0
            ;;
    esac
done

if [ -z "$PROJECT_NAME" ]; then
    echo "BŁĄD: Podaj nazwę projektu: --name=NazwaProjektu"
    exit 1
fi

TARGET_DIR="${PROJECT_NAME}"
TODAY=$(date +%Y-%m-%d)

echo "=== Inicjalizacja projektu: $PROJECT_NAME ==="
echo "Typ: $PROJECT_TYPE"
echo "Katalog docelowy: $TARGET_DIR"
echo ""

# --- Tworzenie struktury ---
mkdir -p "$TARGET_DIR"/{.claude/commands,.ai/{prompts,research,spec,context},docs/{knowledge/{hardware,software,problems-solved,architecture},sessions},scripts,templates}

# --- Kopiowanie szablonów ---
echo "Kopiowanie szablonów..."

# CLAUDE.md
cp "$TEMPLATE_DIR/CLAUDE.md" "$TARGET_DIR/CLAUDE.md"
# Podmień placeholders
sed -i "s/{{NAZWA_PROJEKTU}}/$PROJECT_NAME/g" "$TARGET_DIR/CLAUDE.md"
sed -i "s/{{DATA_PROJEKTU}}/$TODAY/g" "$TARGET_DIR/CLAUDE.md"
sed -i "s/{{TYP: ros2_package .*/{{TYP: $PROJECT_TYPE}}/g" "$TARGET_DIR/CLAUDE.md" 2>/dev/null || true

# docs/
cp "$TEMPLATE_DIR/docs/_stan_projektu.md" "$TARGET_DIR/docs/_stan_projektu.md"
cp "$TEMPLATE_DIR/docs/knowledge/_INDEX.md" "$TARGET_DIR/docs/knowledge/_INDEX.md"
cp "$TEMPLATE_DIR/docs/knowledge/_TOC.md" "$TARGET_DIR/docs/knowledge/_TOC.md"
cp "$TEMPLATE_DIR/docs/knowledge/_KNOWLEDGE_BASE.md" "$TARGET_DIR/docs/knowledge/_KNOWLEDGE_BASE.md"

# Podmień DATE w docs
for f in "$TARGET_DIR/docs/"**/*.md "$TARGET_DIR/docs/"*.md; do
    [ -f "$f" ] && sed -i "s/{{NAZWA_PROJEKTU}}/$PROJECT_NAME/g" "$f" && \
                   sed -i "s/{{DATA}}/$TODAY/g" "$f"
done 2>/dev/null || true

# .claude/commands/
cp "$TEMPLATE_DIR/.claude/commands/"*.md "$TARGET_DIR/.claude/commands/"

# .ai/prompts/
cp "$TEMPLATE_DIR/.ai/prompts/"*.md "$TARGET_DIR/.ai/prompts/"

# .ai/context/ — kopiuj relevantny kontekst
if [ "$PROJECT_TYPE" = "ros2" ]; then
    cp "$TEMPLATE_DIR/.ai/context/ros2-conventions.md" "$TARGET_DIR/.ai/context/"
fi
cp "$TEMPLATE_DIR/.ai/context/embedded-patterns.md" "$TARGET_DIR/.ai/context/" 2>/dev/null || true

# .ai/research/
cp "$TEMPLATE_DIR/.ai/research/knowledge-and-large-files.md" "$TARGET_DIR/.ai/research/"

# --- Git init ---
echo ""
echo "Inicjalizacja git..."
cd "$TARGET_DIR"
git init
cat > .gitignore << 'EOF'
# ROS2
build/
install/
log/
*.pyc
__pycache__/

# Python
.venv/
*.egg-info/

# IDE
.vscode/
.idea/
*.swp

# OS
.DS_Store
Thumbs.db

# Dane tymczasowe
*.bag
*.db3
*.log
EOF

git add -A
git commit -m "init: projekt $PROJECT_NAME z szablonu robotics-ai-base

Typ: $PROJECT_TYPE
Data: $TODAY
Szablon: robotics-ai-base v5.1"

echo ""
echo "=== Projekt $PROJECT_NAME zainicjalizowany w ./$TARGET_DIR ==="
echo ""
echo "Następne kroki:"
echo "1. Edytuj ./$TARGET_DIR/CLAUDE.md — uzupełnij sekcje {{...}}"
echo "2. Edytuj ./$TARGET_DIR/docs/_stan_projektu.md"
echo "3. Wygeneruj 02_prompt (sesja inicjalizacyjna z AI)"
echo "4. Zacznij pierwszą sesję: /session-start"
