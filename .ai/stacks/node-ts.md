# Stack: Node.js / TypeScript

## Quality gates — alla gröna innan review

```sh
npx tsc --noEmit
npx eslint src/
npm test
npm run build
```

## Testmönster

- Jest eller Vitest — `describe` / `it` / `expect`
- Mocka externa beroenden (HTTP, DB, fs) med `jest.mock()` eller `vi.mock()`
- Integrationstester mot in-memory-databas (SQLite via `better-sqlite3` eller Prisma test-env)

## Vanliga gotchas

- `undefined` vs `null` — välj en konvention och håll fast vid den (`undefined` föredras i TS)
- Async/await: glöm inte `await` — TypeScript fångar det inte alltid
- Environment-variabler: validera vid uppstart med `zod` eller liknande, krascha snabbt om de saknas
- `Date` är lokal tid — använd `Date.UTC()` eller ett bibliotek (date-fns, luxon) för exakta jämförelser
- ESM vs CJS: bestäm i `package.json` (`"type": "module"`) och håll konsekvent

## Kodstil (TypeScript)

- Föredra `type` framför `interface` om inte arv behövs
- Explicit returtyp på publika funktioner
- Undvik `any` — använd `unknown` och type guards
- Namnge callback-parametrar beskrivande: `users.map(user => ...)` inte `users.map(u => ...)`
