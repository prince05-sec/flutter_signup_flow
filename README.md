# Flutter Signup Flow

This project is a Flutter internship assignment implementing a complete signup flow with multiple signup methods, form validation, and a user details view.

App Demo & Screenshots: https://drive.google.com/drive/folders/1f_PeuINL-F79LS2JHgzuaIgjvncgtQSy

## 📌 Assignment Objective

Build a Flutter application with:
- Two signup methods:
  - Google Signup
  - Manual Signup
- Proper validation for manual signup
- Navigation to a User Details screen after successful signup
- Clean UI and structured code
- Optional bonus UI enhancement (implemented)

---

## 🧩 Features Implemented

### 1. Splash Screen
- Displays app name and assignment subtitle
- Automatically navigates to the Signup Selection screen

### 2. Signup Selection Screen
- Two options:
  - Continue with Google
  - Sign up Manually
- Clean and minimal UI

### 3. Google Signup Flow
- Integrated using `google_sign_in`
- Fetches:
  - Full Name
  - Email
  - Profile Photo (if available)
- Navigates to User Details screen
- Displays signup type as **Google**

### 4. Manual Signup Flow
Form fields:
- Full Name
- Username
- Date of Birth
- Gender
- Instagram Username
- YouTube Channel Username

Validations:
- Full Name: Cannot be empty
- Username: Minimum 3 characters
- Date of Birth: User must be 13+ years old
- Gender: Required
- Instagram & YouTube usernames: Cannot be empty

UX Enhancements:
- Inline validation messages
- Real-time validation
- Signup action disabled until form is valid

### 5. Bonus Feature – Swipe to Sign Up
- Signup is completed using a swipe-to-confirm action
- Swipe is disabled until all validations pass
- Provides clear visual feedback

### 6. User Details Screen
Displays:
- Signup Type (Google / Manual)
- Full Name
- Username (manual signup only)
- Date of Birth
- Gender
- Instagram Username
- YouTube Channel Username
- Email (Google signup only)

---

## 🛠️ Tech Stack

- Flutter (latest stable)
- Dart
- Google Sign-In
- Material UI

---

## 🧪 Testing Notes

- Manual signup validations tested for all edge cases
- Google Sign-In tested on Android device/emulator
- App passes `flutter analyze` with no issues

---

## 🚀 How to Run

```bash
flutter pub get
flutter run
