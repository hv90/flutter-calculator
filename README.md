# Flutter Calculator

A small calculator built with Flutter, and a worked example of a
**BDD → TDD → development** workflow. It accompanies a build-along article on
[Suthraya](https://www.suthraya.com/learn/flutter/articles).

**Live web demo:** https://hv90.github.io/flutter-calculator/
No install required. The same code also runs on Android, iOS and desktop.

## The process, stage by stage

The article walks these three stages in order, and each stage is a file you can
open right here in the repo:

**1. BDD, describe the behaviour first.**
[`features/calculator.feature`](features/calculator.feature) states what the
calculator should do, in plain Gherkin, before a line of app code is written.

**2. TDD, turn each behaviour into a test.**
- [`test/calculator_engine_test.dart`](test/calculator_engine_test.dart)
  unit-tests the pure math engine, one test per scenario (fast, no UI).
- [`test/widget_test.dart`](test/widget_test.dart) tests the same scenarios
  through the real UI: tapping buttons and reading the display.

**3. Development, write just enough code to make the tests pass.**
- [`lib/calculator_engine.dart`](lib/calculator_engine.dart) is the pure,
  Flutter-free evaluation logic (built on `math_expressions`, so `3 + 4 × 2`
  is `11`, not `14`).
- [`lib/main.dart`](lib/main.dart) is the Material 3 UI that drives the engine.

## Running it

```bash
flutter pub get
flutter test                 # engine + widget tests
flutter run                  # Android / iOS device or emulator
flutter run -d chrome        # or straight in the browser
flutter build web --release  # production web build
```

Built with Flutter 3.44 / Dart 3.12. Targets Android, iOS, web and desktop.
The web demo above is built and published to GitHub Pages automatically by
[the Pages workflow](.github/workflows/deploy-web.yml) on every push to `master`.

## License

Released under the [MIT License](LICENSE), so you are free to use, fork and
adapt the code, including for your own learning and projects.

Flutter and the Flutter logo are trademarks of Google LLC. This project is an
independent educational resource and is not affiliated with or endorsed by
Google LLC.
