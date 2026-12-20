Mausam – Weather App

A cross-platform Flutter app that shows real-time weather for any city in the world, powered by the OpenWeatherMap API. Invalid or non-existent cities are handled gracefully instead of crashing the app.

Features:-

Search weather for any city worldwide (tap the search icon or press Enter on the keyboard)
Shows temperature (°C), humidity (%), wind speed (km/h), weather description, and icon
Blank-search validation
Error handling for non-existent cities and failed network requests, with a "Can't find data" fallback state
Loading screen with a spinner while data is fetched
Clean gradient UI with translucent cards
Random suggested city in the search hint (Mumbai, Chennai, Delhi, Kerala)

Tech Stack:-

Flutter and Dart
http for REST API calls
flutter_spinkit for loading animations
OpenWeatherMap Current Weather API

Project Structure:-

lib/
├── main.dart          # App entry point and named routes
└── Activity/
    ├── home.dart      # Main weather screen and search
    ├── loading.dart   # Loading screen that fetches data
    └── location.dart  # Location screen
images/                # App icon and logo assets

How It Works

The app starts on the loading screen and fetches weather for a default city.
The data is passed to the home screen through named-route arguments.
Searching a city returns to the loading screen, which fetches the new data.
If the API returns an error (for example, city not found), the app shows a fallback message instead of crashing.

Credits:-

Weather data provided by OpenWeatherMap.
