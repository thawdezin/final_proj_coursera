# User Stories

## Story 1: User Registration
As a new user, I want to create an account by providing my username, email, and password so that I can access the app's features.

**Acceptance Criteria:**
- Sign-up screen contains three input fields: Username, Email, Password
- Sign-up button validates all fields before submission
- Username must be at least 3 characters
- Email must be in valid format
- Password must be at least 6 characters
- Successful registration saves user data and navigates to Home
- Error messages display inline for invalid inputs
- A login link is available for existing users

## Story 2: User Login
As a registered user, I want to log in with my email and password so that I can access my personalized content.

**Acceptance Criteria:**
- Login screen contains two input fields: Email and Password
- Login button validates credentials against stored data
- Invalid credentials display a clear error banner
- Successful login navigates to the Home screen
- A sign-up link is available for new users
- Form validation prevents empty submissions

## Story 3: Browse Posts
As a user, I want to browse a list of posts on the Home screen so that I can discover content.

**Acceptance Criteria:**
- Home screen displays a scrollable list of posts from the API
- Each post shows its ID, title, and a preview of the body
- Posts are fetched from JSONPlaceholder API
- Pull-to-refresh reloads the data
- Loading indicator appears while fetching
- Error state with retry button appears on failure

## Story 4: View Post Details
As a user, I want to tap on a post to view its full details so that I can read the complete content.

**Acceptance Criteria:**
- Tapping a post on Home navigates to the Detail screen
- Detail screen displays the post ID, full title, and complete body
- Post data is passed via GetX routing parameters
- A back button returns to the Home screen
- The app header logo is visible on the Detail screen

## Story 5: Favorite Posts
As a user, I want to mark posts as favorites so that I can save them for later reference.

**Acceptance Criteria:**
- A heart icon on the Detail screen toggles favorite status
- Favorite state persists after restarting the app (GetStorage)
- Favorited items show a filled heart icon; non-favorited show an outline
- Favorite status is visually indicated on the Home screen list
- Snackbar feedback confirms add/remove actions

## Story 6: View Favorites
As a user, I want to view all my favorited posts in one place so that I can easily access saved content.

**Acceptance Criteria:**
- Favorites screen displays all saved items from local storage
- Each item shows ID, title, and description preview
- Empty state with guidance message when no favorites exist
- Delete button removes individual items
- Clear All button removes all favorites
- Navigate to Detail screen by tapping a favorite item

## Story 7: API Integration
As a user, I want the app to fetch data from an external REST API so that I can see dynamic content.

**Acceptance Criteria:**
- App fetches posts from JSONPlaceholder API (https://jsonplaceholder.typicode.com/posts)
- API service uses the HTTP package for asynchronous requests
- Loading state shows a progress indicator
- Error state with retry option on network failure
- JSON response is parsed into model objects
- First 10 posts are displayed on the Home screen

## Story 8: Settings & Customization
As a user, I want to access a settings menu and customize my app experience so that I can control appearance and preferences.

**Acceptance Criteria:**
- Settings menu is accessible via a gear icon on the Home AppBar
- Settings menu lists: Appearance, Notifications, Favorites, About
- Settings screen contains Dark Mode toggle
- Theme changes apply instantly using GetX reactive state
- Profile section displays Username and Email
- Logout option is available in settings

## Story 9: Local Notifications
As a user, I want to configure and receive local notifications so that I can stay informed.

**Acceptance Criteria:**
- Notification settings screen shows configuration toggles
- Push Notifications, Sound, and Vibration toggles are available
- "Send Test Notification" button triggers an immediate notification
- Notification appears as a system alert on the device
- Notification service is initialized at app startup
- Tapping the notification shows a snackbar response
