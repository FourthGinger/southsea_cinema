# Southsea Cinema - Flutter Coursework

A mobile application developed using Flutter for the Southsea Cinema
and Arts Centre, as part of coursework at the University of Portsmouth.

## Overview

The application recreates parts of the Southsea Cinema website,
allowing users to browse films, select tickets, manage their basket
and complete bookings.

Reference website:
[Southsea Cinema](https://southseacinema.savoysystems.co.uk/SouthseaCinema.dll/)

## Features

- Browse films loaded from a local JSON file.
- View film descriptions, posters, screening times and ticket prices.
- Select ticket quantities.
- Add and remove tickets from the basket.
- Calculate ticket subtotals, service charges and order totals.
- Complete bookings and receive a booking number.
- Store completed bookings in a local SQLite database.
- View past bookings after restarting the application.
- Navigate between pages using a navigation drawer.
- Custom dark theme based on the Southsea Cinema website.

## Technologies

- Flutter
- Dart
- JSON
- SQLite
- Flutter unit and widget testing

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio and Android SDK
- Android emulator or physical Android device
- Git

### Install Dependencies

Open a terminal in the project directory and run:

```bash
flutter pub get
```

### Run the Application

Start an Android emulator and check that Flutter can detect it:

```bash
flutter devices
```

Run the application:

```bash
flutter run
```

Select the Android device if prompted.

## Project Structure

```text
southsea_cinema/
├── assets/
│   ├── data/
│   └── images/
├── lib/
│   ├── database/
│   ├── models/
│   ├── repositories/
│   ├── views/
│   ├── widgets/
│   ├── constants.dart
│   └── main.dart
├── test/
│   ├── database/
│   ├── models/
│   ├── repositories/
│   ├── views/
│   └── widgets/
├── pubspec.yaml
└── README.md
```

## Database

The application uses SQLite to store completed bookings locally.

Each booking contains a unique database ID, booking number,
ticket summary, total price and booking date.

Bookings are retained when the application is closed and reopened.
Past bookings are displayed below the basket in descending booking
number order.

## Testing

The application includes unit and widget tests covering models,
repositories, database operations and user interface functionality.

Run all tests:

```bash
flutter test
```

Run static analysis:

```bash
dart analyze
```

Format the source code and tests:

```bash
dart format lib test
```

## Coursework

Developed as part of the following modules at the University
of Portsmouth:

- Programming Applications and Programming Languages (M30235)
- User Experience Design and Implementation (M32605)
