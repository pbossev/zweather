# zWeather

A mobile weather app built with Flutter in **December 2022**.

## License

This project’s code is under the [MIT](https://choosealicense.com/licenses/mit/) license.

## Features

- **Forecast Views**: Hourly, daily, and weekly forecasts with toggleable graph displays.
- **Weather Metrics**: Temperature, dew point, precipitation (snow & rain), wind, and more.
- **Geocoding**: Location-based weather lookup using Open-Meteo’s geocoding services.
- **Open-Meteo API**: Real-time weather data via [Open-Meteo](https://open-meteo.com/).
- **Responsive UI**: Simple and lightweight interface designed for mobile use.

> [!WARNING]
> ⚠️ This project was written when I was **13 years old** and is kept for **archival purposes only**.
>
> - The Flutter SDK, dependencies, and Gradle build configuration are **very outdated**.
> - It may **not build or run** on modern Flutter versions without significant updates.
> - API structures from Open-Meteo may have changed.
> - **No maintenance or support** will be provided.  
>   💡 If you want to run it, you may need to downgrade Flutter or update dependencies manually.

## Installation

After cloning the project, install Flutter dependencies:

```bash
flutter pub get
```

## Building

To build a release APK:

```bash
flutter build apk --release
```

The resulting file can be found at:

```
build/app/outputs/flutter-apk/app-release.apk
```

## Running Locally

To run the app on a connected device or emulator:

```bash
flutter run
```

## Configuration

No API keys are required. This app uses the free [Open-Meteo](https://open-meteo.com/) API for weather data and geocoding.

## Screenshots

![A Screenshot of the zWeather app](https://pbossev.pages.dev/assets/img/zweather.webp)

## Notes

This project represents an early stage of my development journey.
It is intentionally **archived** to preserve the original structure, code style, and design decisions made in 2022.
Treat it as a **time capsule**, not a production app.
