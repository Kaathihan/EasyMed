# EasyMed - Medication Reminder App

![post-it-branding (4)](https://github.com/user-attachments/assets/dd4b53d9-f4bd-434c-8e27-7de67a6c6ee0)

## Description
EasyMed is a mobile application designed to assist users in managing their medication schedules. The app addresses common issues such as forgetting to take medication or misunderstanding instructions. By offering features like medication reminders, instructions, and pharmacy connectivity, EasyMed aims to improve medication adherence, especially for individuals with chronic illnesses or complex medication regimens.

## Table of Contents
- [Overview](#overview)
- [Features](#features)
- [Installation](#installation)
- [Usage](#usage)
- [Architecture](#architecture)
- [Technologies Used](#technologies-used)
- [Contributors](#contributors)
- [Contributing](#contributing)

## Overview
EasyMed allows users to:
- Scan or manually enter medication information.
- Set up personalized medication schedules.
- Receive reminders and notifications for medication times.
- Connect with local pharmacists for medication review and refills.

## Features
- **Multiple Screens & Navigation**: Intuitive navigation across login, home, search, map, and profile pages.
- **Dialogs & Pickers**: User-friendly interfaces for adding medications.
- **Snackbars & Notifications**: Real-time updates and reminders for medication schedules.
- **Local & Cloud Storage**: Data persistence using SQLite for local storage and Firebase for cloud storage.
- **Geolocation & Geocoding**: Locate nearby pharmacies and display them on an interactive map.
- **Internationalization**: Support for multiple languages on the profile page.

## Installation

### Prerequisites
- Android Studio or a compatible IDE
- Flutter SDK
- Firebase account for backend services

### Steps
1. **Clone the repository and enter the Flutter project:**
   ```bash
   git clone https://github.com/Kaathihan/EasyMed.git
   cd EasyMed/reminder
   ```
2. **(Optional) Add your Firebase config** for Google sign-in and cloud sync. Without it, Firebase setup is skipped and only guest mode is available. Create a Firebase project, register the Android app (`com.example.reminder`) with your SHA-1 and SHA-256 fingerprints, then download `google-services.json` into `android/app/`. `android/app/google-services.example.json` shows the expected shape. The real file is git-ignored.
3. **Add your Google Maps key** to `android/local.properties` (also git-ignored):
   ```properties
   google.maps.apiKey=YOUR_GOOGLE_MAPS_API_KEY
   ```
4. **Install dependencies:**
   ```bash
   flutter pub get
   ```
5. **Run the app, passing the map keys at build time:**
   ```bash
   flutter run \
     --dart-define=MAPBOX_ACCESS_TOKEN=YOUR_MAPBOX_PUBLIC_TOKEN \
     --dart-define=GOOGLE_MAPS_API_KEY=YOUR_GOOGLE_MAPS_API_KEY
   ```

> **Toolchain note:** this was a 2022 course project built on Flutter 2.x / Dart 2.18 (`sdk: '>=2.18.0 <3.0.0'`). Current Flutter 3 / Dart 3 releases will refuse to resolve it, so use Flutter 3.3.x or earlier (e.g. via [fvm](https://fvm.app)) to build it as-is.

### Usage
- Login with Google: Add SHA keys to Firebase and log in using your Google account.
- Guest Access: Explore the app's features without logging in, except for the profile page.
- Medication Management: Add medications to your schedule and receive timely reminders.
- Pharmacy Locator: Use the map feature to find nearby pharmacies.

### Architecture
- Frontend: Developed using Flutter for a seamless cross-platform experience.
- Backend: Firebase for authentication, cloud storage, and real-time database.

### Technologies Used
- Languages: Dart
- Framework: Flutter
- Backend: Firebase
- APIs: Google Maps API for geolocation and geocoding, Mapbox for map tiles

### Contributors
- Fadi Chamas 
- Chanuka Goonetileke 
- Kaathihan Luxmachandran
- Preet Panchal 
- Eihab Syed
  
### Contributing
Contributions are welcome:

1. Fork the repository.
2. Create a branch: `git checkout -b feature/YourFeature`
3. Commit your changes: `git commit -m "Add some feature"`
4. Push the branch: `git push origin feature/YourFeature`
5. Open a pull request.

## Security

How this project is secured, its known limits, and how to report a vulnerability privately: [SECURITY.md](SECURITY.md).
