# Stack: Flutter (macOS / mobile)

## Quality gates — alla gröna innan review

```sh
flutter analyze lib/
dart fix --dry-run lib/
flutter build macos --release   # eller: flutter build apk --release
flutter test
```

## Testmönster

```dart
// In-memory DB för enhetstester:
AppDatabase.forTesting(NativeDatabase.memory())

// Widget-test kräver localizationsDelegates:
MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  locale: const Locale('sv'),
  home: widgetUnderTest,
)
```

Kod med `MethodChannel`, systemdialog eller filsystem: kommentera `// Kräver manuell test på macOS`.

## Vanliga gotchas

- `replace_string_in_file` kan duplicera kod om `oldString` inte är unik — kontrollera radantal efteråt
- `DropdownButtonFormField` kräver `initialValue` (inte `value`) i nyare Flutter
- L10n: kör `flutter gen-l10n` efter varje ARB-ändring
- Riverpod: `ref.watch` i `build()`, `ref.read` i callbacks/handlers
- DB-migreringar: schema-ändring + migrationsscript i samma branch; uppdatera `test/fixtures/production.db`

## Kodstil (Dart)

- `final` för allt som inte muteras
- `ConsumerStatefulWidget + ConsumerState<T>` för stateful Riverpod-widgets
- `FutureProvider.autoDispose` för kortlivade providers
- Namngivna konstruktorparametrar framför positionella
