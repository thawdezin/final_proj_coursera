# Capstone Project - Submission Checklist

## GitHub Repository
| # | Task | Artifact | File/Path | Status |
|---|------|----------|-----------|--------|
| 1 | Public GitHub Repo | Repository URL | `https://github.com/<your-username>/<repo>` | |
| 2 | User Stories (9) | USER_STORIES.md | `USER_STORIES.md` | |

## Figma Designs
| # | Task | Screenshot | Screens Included | Status |
|---|------|-----------|------------------|--------|
| 3 | Figma Screen Designs 1 | `figma-evidence1.png` | Login, Registration, Home, Detail, Favorites/Profile | |
| 4 | Figma Screen Designs 2 | `figma-evidence2.png` | External API Integration, Settings Menu, Settings Screen, Notifications | |

## Authentication - Signup
| # | Task | Artifact | File/Path | Status |
|---|------|----------|-----------|--------|
| 5 | Signup Code | Repository File URL | `lib/views/auth/signup_view.dart` + `lib/controllers/auth_controller.dart` | |
| 6 | Signup Screen Evidence | `signup_screen_evidence.png` | Shows: Username, Email, Password fields, Sign-Up button, Login link | |
| 7 | Signup Error | `signup_error.png` | Shows validation/error state on signup | |

## Authentication - Login
| # | Task | Artifact | File/Path | Status |
|---|------|----------|-----------|--------|
| 8 | Login Code | Repository File URL | `lib/views/auth/login_view.dart` + `lib/controllers/auth_controller.dart` | |
| 9 | Login Screen Evidence | `login_screen_evidence.png` | Shows: Email, Password fields, Login button, Sign Up link | |
| 10 | Login Error | `login_error.png` | Shows invalid credentials error banner | |

## Home Screen
| # | Task | Artifact | File/Path | Status |
|---|------|----------|-----------|--------|
| 11 | Home Screen Code | Repository File URL | `lib/views/home/home_view.dart` + `lib/controllers/home_controller.dart` | |
| 12 | Home Screen Evidence | `home-screen-evidence.png` | Shows home layout with logo in app header | |

## Detail Screen
| # | Task | Artifact | File/Path | Status |
|---|------|----------|-----------|--------|
| 13 | Detail Screen Code | Repository File URL | `lib/views/detail/detail_view.dart` + `lib/controllers/detail_controller.dart` | |
| 14 | Detail Navigation | `evidence-detail-navigation.png` | Shows navigation icon on main screen | |
| 15 | Detail Screen Info | `evidence-detail-screen.png` | Shows detail screen with item information | |

## Local Storage / Persistence
| # | Task | Artifact | File/Path | Status |
|---|------|----------|-----------|--------|
| 16 | Local Storage Code | Repository File URL | `lib/services/storage_service.dart` + `lib/controllers/favorites_controller.dart` | |
| 17 | Persistence Evidence | `evidence-persistence.png` | Shows data stored in local storage | |
| 18 | Integrated Persistence | `evidence-integrateScreen-persistence.png` | Shows data in front-end & local storage | |

## API Integration
| # | Task | Artifact | File/Path | Status |
|---|------|----------|-----------|--------|
| 19 | API Code | Repository File URL | `lib/services/api_service.dart` + `lib/controllers/home_controller.dart` | |
| 20 | API UX Evidence | `evidence-api-ux.png` | Shows fetched data from API displayed in app | |

## Settings Menu
| # | Task | Artifact | File/Path | Status |
|---|------|----------|-----------|--------|
| 21 | Settings Menu Code | Repository File URL | `lib/views/settings/settings_menu_view.dart` | |
| 22 | Menu Icon Evidence | `evidence-menu-icon.png` | Shows gear/settings icon in the app | |
| 23 | Menu Items Evidence | `evidence-menu-items.png` | Shows menu items inside settings page | |

## Settings Screen
| # | Task | Artifact | File/Path | Status |
|---|------|----------|-----------|--------|
| 24 | Settings Screen Code | Repository File URL | `lib/views/settings/settings_screen_view.dart` + `lib/controllers/settings_controller.dart` | |
| 25 | Settings Screen Evidence | `evidence-settings-screen.png` | Shows the settings screen with toggles | |

## Notifications
| # | Task | Artifact | File/Path | Status |
|---|------|----------|-----------|--------|
| 26 | Notification Code | Repository File URL | `lib/views/notifications/notification_settings_view.dart` + `lib/services/notification_service.dart` | |
| 27 | Notification Config Evidence | `evidence-notification-configure.png` | Shows notification configuration setup | |
| 28 | Notification Alert Evidence | `evidence-notification-alert.png` | Shows successfully triggered test notification | |

## Visual Validation Rules

| Screenshot | Must Include |
|------------|-------------|
| `figma-evidence1.png` | Login, Registration, Home, Detail, Favorites/Profile screens (5 total) |
| `figma-evidence2.png` | External API Integration component, Settings Menu, Settings Screen, Notifications (4 total) |
| `signup_screen_evidence.png` | 3 fields (Username, Email, Password), Sign-Up button, Login link |
| `signup_error.png` | Error message on invalid signup attempt |
| `login_screen_evidence.png` | 2 fields (Email, Password), Login button, Sign Up link |
| `login_error.png` | Error banner on invalid credentials |
| `home-screen-evidence.png` | Post list/grid layout, Logo in app header |
| `evidence-detail-navigation.png` | Tappable list item/navigation on main screen |
| `evidence-detail-screen.png` | Full post details (title, body, ID) |
| `evidence-persistence.png` | GetStorage data visible (favorites saved) |
| `evidence-integrateScreen-persistence.png` | Data shown in UI and stored in local storage |
| `evidence-api-ux.png` | API-fetched content displayed in app |
| `evidence-menu-icon.png` | Settings icon (gear) in AppBar or Drawer |
| `evidence-menu-items.png` | List of menu items in settings panel |
| `evidence-settings-screen.png` | Dark Mode toggle, profile info |
| `evidence-notification-configure.png` | Notification config toggles setup |
| `evidence-notification-alert.png` | Test notification alert on device screen |
