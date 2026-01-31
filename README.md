# Flutter Debugging Übung: Todo App

## Aufgabenstellung

Du hast eine Todo-App erhalten, die von einem anderen Entwickler geschrieben wurde. Die App kompiliert ohne Fehler, aber sie funktioniert nicht wie erwartet. Deine Aufgabe ist es, die Fehler zu finden und zu beheben.

## Erwartete Funktionalität

Die App soll folgende Features haben:

1. **Todos hinzufügen**: Über den FAB (Floating Action Button) kann ein Dialog geöffnet werden, um neue Todos mit Titel, Beschreibung und Priorität zu erstellen.

2. **Todos abhaken**: Durch Tippen auf die Checkbox soll ein Todo als erledigt markiert werden können.

3. **Todos löschen**: Durch Wischen nach links soll ein Todo gelöscht werden können.

4. **Filtern**: Die SegmentedButtons sollen die Liste filtern:
   - "All" zeigt alle Todos
   - "Active" zeigt nur nicht erledigte Todos
   - "Completed" zeigt nur erledigte Todos

5. **Sortieren**: Der Sort-Button in der AppBar soll die Todos nach Priorität sortieren (Hoch → Mittel → Niedrig).

6. **Erledigte löschen**: Der "Clear completed" Button soll alle erledigten Todos entfernen.

## Deine Aufgabe

1. Starte die App und teste alle oben genannten Funktionen
2. Dokumentiere das fehlerhafte Verhalten, das du beobachtest
3. Finde die Fehler im Code und behebe sie
4. Teste erneut, ob alle Funktionen korrekt arbeiten

## Hinweise

- Die App hat mehrere Fehler
- Alle Fehler sind logische Fehler, keine Syntaxfehler
- Lies den Code sorgfältig und vergleiche ihn mit dem erwarteten Verhalten
- Nutze den Flutter DevTools Debugger, um den Zustand der App zu untersuchen

## Projektstruktur

```
lib/
├── main.dart                 # App Einstiegspunkt
├── models/
│   └── todo.dart             # Todo Datenmodell
├── screens/
│   └── todo_screen.dart      # Hauptbildschirm
└── widgets/
    ├── todo_item.dart        # Todo Listenelement
    └── add_todo_dialog.dart  # Dialog zum Hinzufügen
```

## App starten

```bash
flutter pub get
flutter run
```
