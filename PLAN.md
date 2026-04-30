# [PROJEKTNAMN] — Plan

> **För AI-agenter — läs detta först:**
>
> 1. Läs hela denna fil innan du gör något.
> 2. Läs `.ai/stack.md` — stack-specifika quality gates och gotchas.
> 3. Om `docs/business/` finns, läs filerna där för affärskontext.
> 4. Påbörja nästa `[ ]`-uppgift i `### Nästa` utan att fråga användaren.
> 5. Markera `[~]` vid start. Sätt aldrig `[x]` förrän review-agenten godkänt (se regel 7).
> 6. **Branches** — varje feature i egen branch (`feat/namn`), merge till `main` när klar och godkänd.
> 7. **Review-pass** — separat agent läser ny/ändrad kod: *"Kan detta krascha? Vad händer om input är tom, null eller saknas?"* Ej godkänd → åtgärda och repetera.
> 8. **Test för varje feature** — minst happy path + ett felfall.
> 9. **UI-val** — gör ett enkelt val, notera det som `> Designbeslut: [val] — kan ändras`.
> 10. **Blockeringar** — kör klart allt annat, samla frågor och flagga dem tydligt i slutet av sessionen.
> 11. Committa med semantisk message (`feat:`, `fix:`, `chore:`).
> 12. **Session-avslut** — skriv en kort summary i `/memories/session/summary.md`: vad gjordes, vad är kvar, eventuella blockeringar.
> 13. Uppdatera "Senast uppdaterad" och "Aktuell status" nedan.
> 14. **Tokeneffektivitet** — en genomtänkt 20-raders lösning är bättre än en generisk 80-raders.
> 15. Fråga bara vid genuint oklara designbeslut eller destruktiva operationer.
>
> **Konventioner:** `[ ]` = ej påbörjat · `[~]` = pågår · `[x]` = klart

**Senast uppdaterad:** [DATUM]
**Aktuell status:** [KORT BESKRIVNING AV VAR PROJEKTET ÄR]

---

## Mål

[Beskriv vad projektet ska åstadkomma. Vem är användaren? Vilket problem löses?]

---

## Fas 1 — [FASNAMN]

### Nästa

- [ ] [Uppgift 1]
- [ ] [Uppgift 2]
- [ ] [Uppgift 3]

### Klar

*(tom)*

---

## Roadmap / Backlog

- [ ] [Framtida feature]
- [ ] [Framtida feature]

---

## Teknisk referens

| Område | Detalj |
| --- | --- |
| Stack | [t.ex. Flutter macOS, Node.js/TypeScript, Python FastAPI] |
| DB | [t.ex. SQLite/Drift, PostgreSQL/Prisma] |
| State | [t.ex. Riverpod, Zustand, Redux] |
| Auth | [t.ex. ingen, Clerk, Auth.js] |
| Deploy | [t.ex. Fly.io, Hetzner, App Store] |

---

## Beslut och designval

*(Lägg till beslut allt eftersom: `> Designbeslut: [val] — kan ändras`)*
