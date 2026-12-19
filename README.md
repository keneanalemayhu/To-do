# Todo App

A simple two-screen Flutter todo app built to practice theming, routing,
animation, state management and navigation.

## Features
- Todo list (`/`): checkbox to mark done (strikethrough), due date, delete with
  Undo, add button, empty state with "Add your first todo".
- Todo detail (`/todo/:id` and `/todo/new`): title (required), note, due date
  (`showDatePicker`), Save (disabled while the title is empty), Delete, and
  "Todo not found" for an unknown id.

## Tech
- Flutter / Dart
- `go_router` for routing, `provider` (`ChangeNotifier`) for state, `intl` for
  date formatting
- Material 3 theme from a seed color; fade screen transition and animated
  strikethrough

## Run
    flutter pub get
    flutter run -d chrome

## AI usage
I used Claude (Anthropic's AI assistant) for this project in two ways:

1. **Setup:** configuring the Flutter project, git-flow branching, dependencies, 
    and folder structure.
2. **Code:** Claude generated the initial app code (model, provider, and router). 
    I then wrote some of the screens myself using what I learned from
    [Learn Dart](https://dart.dev/learn)(labels, spacing, and button layout), ran the app, 
    and tested the full flow (add, mark done, delete with Undo, and edit).

**Justification:** I'm new to Flutter and had a difficulties switching from react, so I used AI
to get a working structure and learn from it. I can explain how the pieces fit:
`TodoProvider` holds the list and notifies the UI, `go_router` maps the three
routes (`/todo/new` is declared before `/todo/:id`), and Delete + Undo keeps
the removed todo's index so it is restored in the same place.
