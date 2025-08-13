
# Flutter Login BLoC App

A Flutter application demonstrating BLoC state management, form validation, API integration, and navigation between Login and Home screens.

## Features

- **Login Screen**
	- Email and password fields
	- Validation for email format and password strength
	- BLoC-based state management for login
	- Navigates to Home screen on successful login

- **Home Screen**
	- Fetches and displays 10 images from [Picsum Photos](https://picsum.photos/v2/list?page=1&limit=10)
	- Images shown in a vertical list with proportional padding
	- Each cell displays:
		- Image (full width, dynamic height)
		- Title (author, Montserrat Semi-Bold)
		- Description (URL, Montserrat Regular, max 2 lines)

## Project Structure

```
lib/
	blocs/
		login_bloc.dart
		login_event.dart
		login_state.dart
		image_bloc.dart
		image_event.dart
		image_state.dart
	models/
		image_model.dart
	screens/
		login_screen.dart
		home_screen.dart
	main.dart
```

## Dependencies

- flutter_bloc
- http
- google_fonts
- equatable

## Android Setup

- Internet permission and network security config are set for API access.
- NDK version is set to `27.0.12077973` in `android/app/build.gradle.kts`.

## Getting Started

1. **Install dependencies:**
	 ```sh
	 flutter pub get
	 ```
2. **Run the app:**
	 ```sh
	 flutter run
	 ```
3. **Build APK:**
	 ```sh
	 flutter build apk --release
	 ```
	 The APK will be located at `build/app/outputs/flutter-apk/app-release.apk`.



## License

MIT
