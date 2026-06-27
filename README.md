# Student Firebase Database App

A Flutter application that stores and displays student information in real time using Firebase Cloud Firestore.

---

## Features

- Add students with Name, Roll Number, and Department
- Data is saved to Firebase Cloud Firestore
- Student list updates in real time using StreamBuilder
- TextFields clear automatically after saving
- Success and error messages displayed via SnackBar
- Clean and organized Material 3 UI

---

## Project Structure

```
lib/
├── main.dart              → App entry point and Firebase initialization
├── firebase_options.dart  → Auto-generated Firebase configuration
├── home_screen.dart       → Main UI screen with form and student list
├── student_model.dart     → Student data model (name, roll, department)
└── firestore_service.dart → Firestore read and write operations
```

---

## Tech Stack

- **Framework:** Flutter (Dart)
- **Database:** Firebase Cloud Firestore
- **State Management:** StatefulWidget + StreamBuilder

---

## Firestore Structure

**Collection:** `students`

```json
{
  "name": "Rayhan Ahmed Shourov",
  "roll": "222115097",
  "department": "Computer Science & Engineering"
}
```

---

## Setup Instructions

### Step 1: Install dependencies
```bash
flutter pub get
```

### Step 2: Configure Firebase
```bash
dart pub global activate flutterfire_cli
firebase login
flutterfire configure
```

### Step 3: Run the app
```bash
flutter run
```

---

## Dependencies

```yaml
firebase_core: ^3.1.0
cloud_firestore: ^5.1.0
```