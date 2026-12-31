# Rally

A fitness tracking app UI built with Flutter and Dart. Plan workouts, run a session with a rest timer and review your progress, in light or dark theme.

This is a front end showcase. All screens run on dummy data, and sign in is not connected to a backend.

## Screenshots

| Onboarding | Home (light) | Home (dark) |
|:---:|:---:|:---:|
| <img src="screenshots/01-onboarding.png" width="220" alt="Onboarding"> | <img src="screenshots/02-home-light.png" width="220" alt="Home in light theme"> | <img src="screenshots/03-home-dark.png" width="220" alt="Home in dark theme"> |

| Workouts | Active workout | Settings |
|:---:|:---:|:---:|
| <img src="screenshots/04-workouts.png" width="220" alt="Workouts list"> | <img src="screenshots/05-active-workout.png" width="220" alt="Active workout with rest timer"> | <img src="screenshots/06-settings.png" width="220" alt="Settings"> |

## Features

* Onboarding, log in, sign up and password recovery screens
* Home dashboard with streak, weekly activity and next workout
* Workout search and category filtering
* Active workout screen with set table and rest timer
* Progress charts and profile with badges
* Light, dark and system themes, saved between launches

## Built with

* Flutter and Dart
* `ThemeExtension` for theming
* `shared_preferences` for saving settings
* `fl_chart` for charts
* `google_fonts` for typography

## Getting started

```bash
git clone https://github.com/Caleb2006-Iheosonye/Rally.git
cd Rally
flutter pub get
flutter run
```
