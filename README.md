# Capstone App

A Flutter mobile application built with GetX state management for the Coursera Capstone Project.

## Features

- **User Authentication**: Sign-up and Login with form validation
- **Home Screen**: Browse posts from JSONPlaceholder API with pull-to-refresh
- **Detail Screen**: View full post details with favorite toggle
- **Favorites/Profile**: Persist favorite items using GetStorage
- **API Integration**: Fetch data from REST API with loading/error states
- **Settings Menu**: App configuration and navigation hub
- **Settings Screen**: Dark/Light theme toggle and profile info
- **Local Notifications**: Configure and trigger test notifications

## Tech Stack

- **Flutter** - UI Framework
- **GetX** - State Management, Dependency Injection, Routing
- **GetStorage** - Local Data Persistence
- **HTTP** - REST API Client
- **flutter_local_notifications** - Local Notification System

## Screenshots

Refer to the submission matrix in SUBMISSION_CHECKLIST.md for required screenshots.

## Project Structure

```
lib/
  main.dart                     # App entry point
  app/
    routes/                     # GetX routing configuration
    theme/                      # Light/Dark theme definitions
    bindings/                   # Dependency injection bindings
  controllers/                  # GetX controllers for business logic
  models/                       # Data models
  services/                     # API, Storage, Notification services
  views/
    auth/                       # Login & Signup screens
    home/                       # Home screen with post list
    detail/                     # Detail screen
    favorites/                  # Favorites screen (persistence)
    settings/                   # Settings menu & screen
    notifications/              # Notification settings
  widgets/                      # Reusable UI components
```

## Getting Started

1. Clone the repository
2. Run `flutter pub get`
3. Run `flutter run` on your device/emulator

## GitHub Repository Visibility

Ensure your repository is set to **Public**:
1. Go to your repository on GitHub
2. Click **Settings** > **General**
3. Scroll to **Danger Zone**
4. Click **Change visibility** > Make **Public**
