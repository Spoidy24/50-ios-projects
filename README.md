# 50 iOS Projects in SwiftUI

A learning collection of **50 iOS mini-projects** built with Swift and SwiftUI, covering productivity, finance, health, games, utilities, media UIs and education tools. Each project is self-contained with its own README, app entry point and `ContentView`.

This repository is a practice/learning collection put together for revision and portfolio building - the value is in reading, running and extending each project yourself.

## Projects

| # | Project | Category | Key Concepts |
|---|---|---|---|
| 1 | [Todo List](01-todo-list/) | Productivity | @State, List, ForEach with bindings |
| 2 | [Notes App](02-notes-app/) | Productivity | List, State management, Forms |
| 3 | [Habit Tracker](03-habit-tracker/) | Productivity | ProgressView, Bindings, State |
| 4 | [Pomodoro Timer](04-pomodoro-timer/) | Productivity | Timer publisher, onReceive, State |
| 5 | [Study Planner](05-study-planner/) | Education | List, State, ProgressView |
| 6 | [Expense Tracker](06-expense-tracker/) | Finance | Forms, Reduce, List |
| 7 | [EMI Calculator](07-emi-calculator/) | Finance | Sliders, Computed properties, Formatting |
| 8 | [SIP Calculator](08-sip-calculator/) | Finance | Pow function, Computed properties |
| 9 | [Currency Converter](09-currency-converter/) | Finance | Picker, Keyboard types, Computed properties |
| 10 | [Tip Calculator](10-tip-calculator/) | Finance | Sliders, Formatting |
| 11 | [Split Bill](11-split-bill/) | Finance | Sliders, Division safety |
| 12 | [BMI Calculator](12-bmi-calculator/) | Health | Computed properties, Health maths |
| 13 | [Water Tracker](13-water-tracker/) | Health | Circle trim, Animation, State |
| 14 | [Step Counter UI](14-step-counter/) | Health | Shapes, Animation, State |
| 15 | [Workout Logger](15-workout-logger/) | Health | List, Bindings |
| 16 | [Sleep Tracker](16-sleep-tracker/) | Health | List, State |
| 17 | [Tic Tac Toe](17-tic-tac-toe/) | Games | LazyVGrid, Game logic, State |
| 18 | [Memory Match](18-memory-match/) | Games | Grids, DispatchQueue delays, State |
| 19 | [Dice Roller](19-dice-roller/) | Games | SF Symbols, Random, State |
| 20 | [Quiz App](20-quiz-app/) | Games | State machines, Conditional styling |
| 21 | [Cricket Quiz](21-cricket-quiz/) | Games | Quiz logic, State |
| 22 | [Reaction Timer](22-reaction-timer/) | Games | Gestures, Date timing, AsyncAfter |
| 23 | [Typing Test](23-typing-test/) | Games | onChange, TextField, Date maths |
| 24 | [Password Generator](24-password-generator/) | Utilities | Random, Toggles, Forms |
| 25 | [Unit Converter](25-unit-converter/) | Utilities | Picker, Conversion maths |
| 26 | [Colour Picker](26-colour-picker/) | Utilities | Color, Sliders, String formatting |
| 27 | [Calculator](27-calculator/) | Utilities | Grid layout, State logic, Switch statements |
| 28 | [Stopwatch](28-stopwatch/) | Utilities | Timer publisher, Formatting |
| 29 | [Age Calculator](29-age-calculator/) | Utilities | DatePicker, Calendar API |
| 30 | [Flashcards](30-flashcards/) | Education | Animation, Gestures, State |
| 31 | [GPA Calculator](31-gpa-calculator/) | Education | Sliders, Computed properties |
| 32 | [Music Player UI](32-music-player-ui/) | Media | Timer, Lists, State |
| 33 | [Photo Gallery](33-photo-gallery/) | Media | LazyVGrid, Gradients, Gestures |
| 34 | [Chat UI](34-chat-ui/) | Media | ScrollView, AsyncAfter, State |
| 35 | [Weather UI](35-weather-ui/) | Media | Picker segmented, SF Symbols |
| 36 | [Movie List](36-movie-list/) | Media | Searchable, Sets, Lists |
| 37 | [Book Tracker](37-book-tracker/) | Media | Searchable, Lists |
| 38 | [Recipe List](38-recipe-list/) | Media | Lists, Search |
| 39 | [Shopping List](39-shopping-list/) | Productivity | List, State |
| 40 | [Grocery Budget](40-grocery-budget/) | Finance | Forms, Reduce |
| 41 | [Weekly Spending Chart](41-weekly-spending-chart/) | Finance | Shapes, Gestures, Data visualisation |
| 42 | [Study Hours Chart](42-study-hours-chart/) | Education | Custom charts, State |
| 43 | [Quote Generator](43-quote-generator/) | Utilities | RandomElement, Animation |
| 44 | [Decision Maker](44-decision-maker/) | Utilities | Random, State |
| 45 | [Breathing Exercise](45-breathing-exercise/) | Health | Animation, Shapes |
| 46 | [Drawing Canvas](46-drawing-canvas/) | Media | Canvas, DragGesture, Paths |
| 47 | [Piano Keys](47-piano-keys/) | Media | HStack layout, State arrays |
| 48 | [Metronome](48-metronome/) | Media | Async task, Animation timing |
| 49 | [Profile & Settings](49-profile-settings/) | Utilities | Forms, PreferredColorScheme, Toggles |
| 50 | [Mood Journal](50-mood-journal/) | Health | List, State, Wellbeing UI |

## How to Run a Project

1. Open Xcode (macOS) and create a new iOS App project with the SwiftUI lifecycle.
2. Copy the chosen project's `App.swift` and `ContentView.swift` into the project, replacing the generated files (keep only one `@main` entry point).
3. Run on an iPhone simulator, iOS 17 or later recommended.

No external packages, API keys or network access are required - every project uses offline/sample data.

## Notes

- Full compilation requires Xcode on macOS; the code targets modern SwiftUI (`NavigationStack`, `#Preview`, SF Symbols).
- Each folder README lists features, concepts and run steps for that project.
