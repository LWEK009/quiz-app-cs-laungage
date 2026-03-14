# FlashQuiz – CS Language Quiz App

A modern **flashcard and quiz app** for learning **computer science programming languages**. Study Python, Java, JavaScript, C++, and Rust with flip-card style learning and multiple-choice quizzes. Built with **Flutter** for Android, iOS, and web.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)

---

## Features

- **Multiple decks** – Python, JavaScript, Java, C++, Rust (syntax, types, OOP, memory, ownership, etc.)
- **Flashcards** – Tap to flip between question and answer with smooth 3D-style animation
- **Quiz mode** – Multiple-choice questions with instant correct/incorrect feedback and score tracking
- **Results screen** – See your score (correct/incorrect) and percentage after each quiz
- **Modern UI** – Dark theme, gradients, Space Grotesk font, and subtle animations (splash, list, cards)
- **Splash screen** – App logo and brief loading animation before the home screen

---

## Screens

| Home (decks) | Deck options | Flashcards | Quiz |
|--------------|--------------|------------|------|
| Choose a language deck | Flashcards or Quiz | Flip cards, prev/next | Multiple choice, score |

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel)
- Android Studio / Xcode (for mobile) or Chrome (for web)

### Run the app

```bash
git clone https://github.com/LWEK009/quiz-app-cs-laungage.git
cd quiz-app-cs-laungage
flutter pub get
flutter run
```

- **Android:** `flutter run -d <device-id>` (emulator or connected device)  
- **iOS:** `flutter run -d <device-id>` (simulator or device)  
- **Web:** `flutter run -d chrome`

### Build release

```bash
flutter build apk        # Android
flutter build ios        # iOS
flutter build web        # Web
```

---

## Project structure

```
lib/
├── main.dart              # App entry, theme, splash as home
├── theme/
│   └── app_theme.dart     # Dark theme, colors, typography
├── data/
│   └── quiz_data.dart    # Decks & cards (Python, Java, JS, C++, Rust)
├── screens/
│   ├── splash_screen.dart
│   ├── home_screen.dart
│   ├── deck_screen.dart
│   ├── flashcard_screen.dart
│   ├── quiz_screen.dart
│   └── result_screen.dart
└── widgets/
    └── flip_card_widget.dart   # 3D flip animation for cards
```

---

## Tech stack

- **Flutter** – Cross-platform UI
- **Dart** – Language
- **google_fonts** – Space Grotesk
- **flutter_animate** – Entrance and list animations

---

## Android emulator (slow first run)

The first run on an emulator is slow (Gradle + NDK). Later runs are faster.

- Use an **x86_64** system image (not ARM on Intel/AMD) for best performance.
- In AVD Manager, give the emulator at least 2 GB RAM and 2–4 CPU cores.
- Keep the emulator open between runs and use **hot reload** (`r` in the terminal) during development.

---

## License

This project is open source. Use it for learning or as a base for your own quiz app.

---

## Repository

**GitHub:** [github.com/LWEK009/quiz-app-cs-laungage](https://github.com/LWEK009/quiz-app-cs-laungage)
