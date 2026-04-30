# Stack: Go

## Quality gates — alla gröna innan review

```sh
go vet ./...
staticcheck ./...
go test ./...
go build ./...
```

## Testmönster

- Standardbiblioteket `testing` — `TestXxx(t *testing.T)`
- Table-driven tests: `[]struct{ name, input, want string }{ ... }`
- Mocka interfaces, inte konkreta typer
- Integrationstester i `_test`-paket för tydlig separation

## Vanliga gotchas

- `nil` slice och tom slice är inte samma sak i JSON-serialisering (`null` vs `[]`)
- Goroutine-läckor: se till att alla goroutines har en exit-väg
- `defer` körs vid return, inte vid scope-slut — var noggrann med loopar
- Error-wrapping: `fmt.Errorf("kontextuell info: %w", err)` — använd `%w` för att behålla stack
- Undvik globalt tillstånd — skicka dependencies via konstruktorn/parametrar

## Kodstil (Go)

- Följ `gofmt` / `goimports` — formattering är inte diskuterbart
- Exporterade funktioner har godoc-kommentarer: `// FunctionName does X.`
- Returna `(value, error)` — aldrig panic i bibliotekskod
- Namnge receiver konsekvent och kort: `func (s *Server)` — men `s` är OK i Go (konvention)
- Interface-namn: beteende + `-er`: `Reader`, `UserStorer`, `EventPublisher`
