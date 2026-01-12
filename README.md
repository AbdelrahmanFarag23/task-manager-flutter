# Task Manager Flutter Web Application

## Project Overview

This project is a **Task Manager web application** developed using **Flutter Web** as part of the *Mobile Application Development Final Exam Project (Fall 2025)*. The application allows users to manage tasks with full CRUD functionality, real-time data synchronization, and advanced features such as PDF export. The project demonstrates proper UI/UX design, state management, backend integration, and ethical AI-assisted development.

---


## Features

* Create, read, update, and delete tasks
* Real-time data synchronization using Firebase Firestore
* Task completion status tracking
* Search and filter tasks (completed / pending)
* Export task list as a **PDF report**
* Material Design 3 UI
* Responsive Flutter Web interface

---


## Authentication
The application implements Firebase email/password authentication. Users must be authenticated to access task data. Authentication state is managed using Provider and FirebaseAuth.

---

## Technology Stack

* **Frontend:** Flutter (Dart)
* **State Management:** Provider
* **Backend:** Firebase Firestore
* **Platform:** Flutter Web
* **PDF Generation:** pdf & printing packages
* **AI Assistance:** GitHub Copilot

---

## Project Structure

```
lib/
├── models/          # Task data model
├── providers/       # State management (Provider)
├── repositories/    # Firestore data access layer
├── screens/         # UI screens
├── utils/           # PDF export utilities
├── firebase_options.dart
└── main.dart
```

---

## Setup Instructions

1. Install Flutter SDK and ensure `flutter doctor` shows no issues
2. Clone or download the project repository
3. Run the following commands:

```bash
flutter pub get
flutter run -d chrome
```

4. Ensure Firebase is configured using `flutterfire configure`

---

## Firebase Configuration

* Firebase Firestore is used for task storage
* Real-time streams are used to reflect instant updates in the UI
* Firestore rules were set to permissive mode during development for testing purposes
* Firestore security rules restrict access to authenticated users only using request.auth != null

---

## Advanced Features

### PDF Export

Users can export the current task list into a downloadable PDF report. The report includes:

* Task title
* Completion status

This feature is implemented using Flutter-compatible PDF libraries and works fully on the web platform.

---

## Performance Considerations

* `ListView.builder` is used for lazy loading
* Provider minimizes unnecessary widget rebuilds
* Const constructors are used where possible

---

## AI Integration Log

### AI Tools Used

* **GitHub Copilot**



### Usage

AI assistance was used to:

* The UI uses reusable widgets including TaskTile, CustomButton     AppTextField, EmptyStateWidget, and LoadingIndicator.
* Generate initial model, provider, and UI boilerplate
* Suggest Firestore integration patterns
* Assist in PDF export utility creation

### Prompts Used

* Purpose: Generate Task model, Provider, and UI screens
* Prompts: "Create a Task model...", "Create a TaskProvider..."
* Modifications: Reviewed code, added comments, adjusted structure

* "Create a Flutter Task model with id, title, and completion status"
* "Create a ChangeNotifier provider for task CRUD operations"
* "Generate a Flutter Web PDF export utility for tasks"

### Human Modifications

* Verified and corrected logic
* Renamed variables for clarity
* Added comments and documentation
* Integrated AI-generated code into project architecture

### Ethical Considerations

* All AI-generated code was reviewed and understood
* No code was used blindly
* AI was used as an assistant, not a replacement for learning

---

## Conclusion

This project fulfills all requirements of the final exam by demonstrating practical Flutter development skills, backend integration, state management, advanced features, and responsible AI usage. The application is functional, scalable, and well-documented.
