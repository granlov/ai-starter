# Stack: Python

## Quality gates — alla gröna innan review

```sh
ruff check src/
mypy src/
pytest
```

Valfritt (om projektet bygger en distribuerbar):
```sh
python -m build
```

## Testmönster

- pytest med fixtures
- `pytest-mock` / `unittest.mock` för externa beroenden
- Databas: `pytest-postgresql` eller SQLite in-memory (`sqlite:///:memory:`)
- Namnkonvention: `test_<funktion>_<scenario>.py`

## Vanliga gotchas

- Muterbara default-argument: `def fn(items=[])` är en bugg — använd `None` och initiera inuti
- `datetime.now()` returnerar naiv tid — använd `datetime.now(tz=timezone.utc)` konsekvent
- Importordning: stdlib → tredjepartsbibliotek → lokala imports (ruff sköter detta)
- `pathlib.Path` framför `os.path` för filhantering
- Pydantic för extern input-validering (API-requests, config-filer)

## Kodstil (Python)

- Type hints på alla publika funktioner
- `dataclass` eller Pydantic-modell framför ad-hoc-dict för strukturerad data
- Undvik `*args`/`**kwargs` i publika API:er — explicit är bättre
- Namnge variablar i loopar beskrivande: `for user in users` inte `for u in lst`
- f-strängar framför `.format()` och `%`
