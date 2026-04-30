# ai-starter

GitHub template repo för projekt med AI-agenter (GitHub Copilot och Claude Code).

Innehåller ett beprövat arbetsflöde med review-pass, feature branches, quality gates och en AI-läsbar `PLAN.md`.

## Kom igång

```sh
gh repo create my-project --template granlov/ai-starter --private --clone
cd my-project
chmod +x setup.sh && ./setup.sh
```

`setup.sh` frågar om projektnamn, stack och valfria delar — sedan är projektet redo.

## Vad som ingår

| Fil/mapp | Syfte |
| --- | --- |
| `.github/copilot-instructions.md` | Workflow-regler för GitHub Copilot |
| `CLAUDE.md` | Pekar Claude Code på samma regler |
| `.ai/stack.md` | Stack-specifika quality gates (sätts av setup.sh) |
| `.ai/stacks/` | Mallar för Flutter, Node/TS, Python, Go, Infra |
| `PLAN.md` | AI-läsbar projektplan med `[ ]`/`[~]`/`[x]`-konvention |
| `docs/business/` | Valfritt: affärskontext, prismodell, konkurrenter |

## Arbetsflöde i korthet

1. Agenten läser `PLAN.md` + `.ai/stack.md` vid sessionsstart
2. Plockar nästa `[ ]`-uppgift, markerar `[~]`, skapar feature branch
3. Kör quality gates (stack-specifika kommandon i `.ai/stack.md`)
4. Review-pass: *"Kan detta krascha? Vad händer om input är tom eller saknas?"*
5. Godkänd → merge till `main`, markera `[x]`

## Multi-repo

Varje repo har egna `.github/copilot-instructions.md` och `PLAN.md`. Koordinering sker via GitHub Issues eller ett parent-PLAN.md i ett separat meta-repo.

## Stacks som stöds

- Flutter (macOS / mobile)
- Node.js / TypeScript
- Python
- Go
- Infra / DevOps (Terraform, Docker, Ansible)

Fler stacks: kopiera en befintlig fil i `.ai/stacks/` och kör `setup.sh` igen.

## User memory (en gång, globalt)

Kopiera kodstilsreglerna till din AI-agents user memory:

**GitHub Copilot** — skapa `/memories/coding_style.md` och `/memories/tools.md` (se katalogen i Copilot-agentens workspace).

**Claude Code** — `setup.sh` skriver `~/.claude/CLAUDE.md` automatiskt om du väljer det.
