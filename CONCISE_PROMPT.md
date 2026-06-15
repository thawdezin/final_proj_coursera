Act as an expert Senior Mobile Application Architect and Full-Stack Developer. I am completing a comprehensive Capstone Project that is worth 100 points and includes 28 specific validation tasks across 10 modules. 

I need you to generate the complete production-ready source code, documentation, and asset architecture for a mobile application built using the Flutter framework and GetX for State Management & Dependency Injection. 

The architecture must satisfy all 28 evaluation criteria listed below. Please provide the output organized by sections, including full file contents, complete codebase implementations (no placeholders, no "todo" comments), and a clear roadmap detailing exactly what each required screenshot must capture.

---

### PART 1: PROJECT SPECIFICATIONS & USER STORIES
1. Generate a comprehensive `README.md` and a separate `USER_STORIES.md` file. The `USER_STORIES.md` file must contain exactly 9 highly detailed User Stories covering User Authentication, Core Navigation, Local Storage Persistence, API Integration, Settings, and Local Notifications.
2. Outline the steps to ensure the GitHub repository visibility is set to "Public".

### PART 2: FIGMA DESIGN & SCREENSHOT BLUEPRINTS
Provide precise layout, UI components, and typographic descriptions for 9 screens so I can map them to my Figma designs perfectly. Divide them into two exact groupings for my submission evidence:
- Group 1 Evidence (`figma-evidence1.png`): Login page, Registration page, Home page, Detail page, and Favorites/Profile page (featuring persistent storage design).
- Group 2 Evidence (`figma-evidence2.png`): External API integration component, Settings menu, Settings screen, and Notifications configuration screen.

### PART 3: COMPLETE CODEBASE IMPLEMENTATION (FLUTTER + GETX)
Please generate the complete code for the following structures, ensuring clean architecture, proper directory separation, and reactive GetX programming:

1. AUTHENTICATION MODULE (Sign-up & Login)
   - Sign-Up Screen Code: Implement a screen containing exactly three input fields (Username, Email, Password), a prominent "Sign-Up" button, and a clickable link to navigate back to the Login page. Include robust form validation and error handling. Show how the error state triggers UI alerts.
   - Login Screen Code: Implement a screen containing exactly two input fields (Email, Password), a "Login" button, and a clickable "Sign-Up" link. Include authentication error state handling (e.g., incorrect credentials) that displays a clean error banner/message.

2. CORE NAVIGATION & MAIN SCREENS
   - Home Screen Code: Implement a beautifully designed Home screen layout using a responsive grid or list. The application header MUST explicitly feature the app's Logo Asset widget.
   - Detail Screen Code: Implement a dedicated Detail screen that accepts data parameters. It must perfectly render full item information.
   - Detail Navigation: Implement the structural navigation icon/button on the Home screen that routes the user seamlessly to this Detail screen using GetX routing (`Get.to()`).

3. DATA PERSISTENCE MODULE (Local Storage)
   - Local Storage Implementation Code: Use `GetStorage` or `shared_preferences` to implement data persistence. Write clean controller logic to save, read, and delete state data (e.g., marking items as favorites or user profile status).
   - Frontend Integration: Show the exact Flutter code where this local storage service synchronizes dynamically with the UI state, displaying stored data seamlessly on both the front-end view and verified within the device storage layer.

4. NETWORKING MODULE (External API Integration)
   - API Service Code: Implement an asynchronous network service utilizing the `http` or `dio` package to fetch dynamic data from a public REST API.
   - API UX/UI Display Code: Implement a reactive view that handles loading states, fetches the remote data, and cleanly maps/renders the JSON response array onto the UI elements.

5. SETTINGS & CUSTOMIZATION MODULE
   - Settings Menu & Icon Code: Implement an accessible settings menu trigger (e.g., a specific gear icon in the AppBar or a Drawer).
   - Menu Items Code: Implement the list containing individual menu items inside the settings panel/page.
   - Settings Screen UI Code: Implement the target Settings screen containing explicit configuration toggles (e.g., Theme switching, Profile management).

6. LOCAL NOTIFICATION MODULE
   - Configuration Setup Code: Implement the initialization and configuration system for the `flutter_local_notifications` package.
   - Test Alert Notification Trigger Code: Create an interactive function/button handler that successfully fires an immediate, visible local test alert notification on the device screen.

---

### PART 4: EVALUATION SUBMISSION MATRIX
To ensure I do not lose any points during peer review, output a clean markdown checklist tracking all 28 artifacts alongside their precise file names, required paths, and exact visual validation rules based on the criteria above.