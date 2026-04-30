#!/usr/bin/env bash
# setup.sh — bootstrappar ett nytt projekt från ai-starter-mallen
# Körs en gång efter `gh repo create my-project --template granlov/ai-starter`
set -euo pipefail

# ── Färger ──────────────────────────────────────────────────────────────────
GREEN='\033[0;32m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; RESET='\033[0m'

echo -e "${CYAN}ai-starter setup${RESET}"
echo "──────────────────────────────────────"

# ── Projektnamn ──────────────────────────────────────────────────────────────
read -rp "Projektnamn (används i PLAN.md): " PROJECT_NAME
if [[ -z "$PROJECT_NAME" ]]; then
  echo "Projektnamn kan inte vara tomt."
  exit 1
fi

# ── Stack ───────────────────────────────────────────────────────────────────
echo ""
echo "Välj stack:"
echo "  1) Flutter (macOS / mobile)"
echo "  2) Node.js / TypeScript"
echo "  3) Python"
echo "  4) Go"
echo "  5) Infra / DevOps (Terraform, Docker, Ansible)"
read -rp "Val [1-5]: " STACK_CHOICE

case "$STACK_CHOICE" in
  1) STACK_FILE="flutter" ;;
  2) STACK_FILE="node-ts" ;;
  3) STACK_FILE="python" ;;
  4) STACK_FILE="go" ;;
  5) STACK_FILE="infra" ;;
  *)
    echo "Ogiltigt val."
    exit 1
    ;;
esac

# ── Affärsanalys ─────────────────────────────────────────────────────────────
echo ""
read -rp "Skapa docs/business/ (affärskontext, konkurrenter, prismodell)? [j/N]: " BUSINESS_CHOICE
CREATE_BUSINESS=false
if [[ "$BUSINESS_CHOICE" =~ ^[jJyY] ]]; then
  CREATE_BUSINESS=true
fi

# ── Claude Code ──────────────────────────────────────────────────────────────
echo ""
read -rp "Kör du Claude Code? (skriver ~/.claude/CLAUDE.md med kodstilsregler) [j/N]: " CLAUDE_CHOICE

# ── Sätt stack ───────────────────────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STACK_SOURCE="${SCRIPT_DIR}/.ai/stacks/${STACK_FILE}.md"

if [[ ! -f "$STACK_SOURCE" ]]; then
  echo "Stack-fil saknas: $STACK_SOURCE"
  exit 1
fi

cp "$STACK_SOURCE" "${SCRIPT_DIR}/.ai/stack.md"
echo -e "${GREEN}✓${RESET} .ai/stack.md satt till ${STACK_FILE}"

# ── Uppdatera PLAN.md ────────────────────────────────────────────────────────
TODAY=$(date +%Y-%m-%d)
PLAN_FILE="${SCRIPT_DIR}/PLAN.md"

# Byt ut platshållare med sed (kompatibel med macOS BSD sed)
sed -i '' \
  "s/\[PROJEKTNAMN\]/${PROJECT_NAME}/g" \
  "$PLAN_FILE"

sed -i '' \
  "s/\[DATUM\]/${TODAY}/g" \
  "$PLAN_FILE"

echo -e "${GREEN}✓${RESET} PLAN.md uppdaterad"

# ── Skapa docs/business/ ────────────────────────────────────────────────────
if [[ "$CREATE_BUSINESS" == "true" ]]; then
  mkdir -p "${SCRIPT_DIR}/docs/business"
  cat > "${SCRIPT_DIR}/docs/business/README.md" <<'EOF'
# Affärskontext

## Mål och vision

[Beskriv produkten och vem den är till för]

## Prismodell

[t.ex. engångslicens 299 SEK, SaaS månadsvis, freemium]

## Konkurrenter

| Produkt | Pris | Plattform | Styrkor | Svagheter |
| --- | --- | --- | --- | --- |
| [Konkurrent] | [pris] | [platform] | [+] | [-] |

## Strategiska beslut

- [Beslut 1]
- [Beslut 2]
EOF
  echo -e "${GREEN}✓${RESET} docs/business/ skapad"
fi

# ── Claude Code global config ────────────────────────────────────────────────
if [[ "$CLAUDE_CHOICE" =~ ^[jJyY] ]]; then
  CLAUDE_DIR="${HOME}/.claude"
  mkdir -p "$CLAUDE_DIR"
  cat > "${CLAUDE_DIR}/CLAUDE.md" <<'EOF'
# Global kodstil

## Principer (gäller alla projekt och språk)

- Metoder läses som meningar: `createUserAccount(email)` — aldrig `create(e)`
- Inga förkortningar i namn: `userRepository` inte `userRepo`/`ur`
- Extrahera namngivna privata metoder istället för inline-logik
- En sak per metod — om ett block behöver en kommentar, bryt ut det som namngiven metod
- `bool`-metoder är frågor: `isValid()`, `hasAccess()` — inte `valid()`, `access()`
- Undvik "smarta" one-liners om en tydlig 3-radare är lättare att läsa
- Välj uttrycksfulla variabelnamn i loopar: `for user in users` inte `for u in lst`

## Git

- Semantiska commit-messages: `feat:`, `fix:`, `chore:`
- En sak per commit
- Aldrig force-push på main utan bekräftelse från användaren
EOF
  echo -e "${GREEN}✓${RESET} ~/.claude/CLAUDE.md skapad"
fi

# ── Klart ────────────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}Setup klar!${RESET}"
echo ""
echo "Nästa steg:"
echo "  1. Öppna projektet i VS Code eller Claude Code"
echo "  2. Fyll i mål och första uppgifter i PLAN.md"
if [[ "$CREATE_BUSINESS" == "true" ]]; then
  echo "  3. Fyll i docs/business/README.md med affärskontext"
fi
echo ""
echo -e "${YELLOW}Tips:${RESET} Agenten läser PLAN.md + .ai/stack.md automatiskt vid start."
