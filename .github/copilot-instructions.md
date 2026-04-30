# Copilot-instruktioner

Dessa regler gäller alla AI-agenter i detta projekt. Läs dem innan du gör något.

## Arbetsflöde

1. Läs `PLAN.md` i sin helhet innan du startar.
2. Läs `.ai/stack.md` — den innehåller stack-specifika quality gates och gotchas.
3. Om `docs/business/` finns, läs filerna där för affärskontext (mål, prismodell, konkurrenter).
4. Påbörja nästa `[ ]`-uppgift i `### Nästa` utan att fråga användaren.
5. Markera `[~]` vid start. Sätt aldrig `[x]` förrän review-passet är godkänt.
6. Skapa en feature branch (`feat/namn`) för varje uppgift. Merge till `main` när klar.

## Quality gates — alla gröna innan review

Se `.ai/stack.md` för stack-specifika kommandon.

## Review-pass (innan [x])

En separat agent läser ny/ändrad kod och svarar på:
*"Kan detta krascha? Vad händer om input är tom, null eller filen saknas?"*
Inte godkänd → åtgärda och repetera.

## Tester

Varje feature: minst happy path + ett felfall.

## Övrigt

- **UI-val** — gör ett enkelt val, notera `> Designbeslut: [val] — kan ändras` i PLAN.md.
- **Blockeringar** — kör klart allt annat, samla frågor i slutet av sessionen.
- **Nya paket** — lägg till fritt.
- **Commits** — semantisk message (`feat:`, `fix:`, `chore:`).
- **Session-avslut** — skriv summary i `/memories/session/summary.md`.
- **PLAN.md** — uppdatera "Senast uppdaterad" och "Aktuell status". Flytta klara versioner till `CHANGELOG.md` när klar-sektioner överstiger ~100 rader.
- **Tokeneffektivitet** — genomtänkt lagom kod. Inga boilerplate-kommentarer, onödiga wrappers eller oefterfråkade features.
- Fråga bara användaren vid genuint oklara designbeslut eller destruktiva operationer.

## Konventioner

`[ ]` = ej påbörjat · `[~]` = pågår · `[x]` = klart

## Kodstil

- Metoder läses som meningar: `createUserAccount(email)` — aldrig `create(e)`
- Inga förkortningar i namn: `userRepository` inte `userRepo`/`ur`
- Extrahera namngivna privata metoder istället för inline-logik
- En sak per metod
- `bool`-metoder är frågor: `isValid()`, `hasAccess()` — inte `valid()`, `access()`
- Undvik "smarta" one-liners om en tydlig 3-radare är lättare att läsa
