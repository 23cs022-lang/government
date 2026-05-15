# GovConnect - Complete Setup & Implementation Guide

## 🚀 Project Overview

GovConnect is a production-grade Flutter mobile application that helps users discover, understand, and apply for government schemes with AI assistance. The app features beautiful UI/UX, Firebase backend, and advanced features like AI chatbot, eligibility checker, and notification system.

---

## 📋 TABLE OF CONTENTS

1. [Prerequisites](#prerequisites)
2. [Project Structure](#project-structure)
3. [Firebase Setup](#firebase-setup)
4. [Installation & Setup](#installation--setup)
5. [Features Overview](#features-overview)
6. [Database Schema](#database-schema)
7. [API Configuration](#api-configuration)
8. [Testing Guide](#testing-guide)
9. [Deployment](#deployment)
10. [Troubleshooting](#troubleshooting)

---

## 🔧 Prerequisites

### Required Software
- **Flutter SDK**: v3.0.0 or higher
- **Dart SDK**: v3.0.0 or higher
- **Android Studio**: Latest version with Android SDK 21+
- **Xcode**: For iOS development (macOS only)
- **Git**: For version control

### Accounts Required
- Firebase Project (Google Cloud)
- GitHub Account (for version control)

### Installation Commands

```bash
# Install Flutter
# Download from: https://flutter.dev/docs/get-started/install

# Verify installation
flutter doctor

# Install project dependencies
cd govconnect
flutter pub get

# Build runner for code generation (optional)
flutter pub run build_runner build
```

---

## 📂 Project Structure

```
govconnect/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── firebase_options.dart              # Firebase configuration
│   ├── src/
│   │   ├── app.dart                       # Main app widget
│   │   ├── config/
│   │   │   ├── theme.dart                 # Design system & themes
│   │   │   └── routes.dart                # App routing
│   │   ├── core/                          # Core utilities
│   │   ├── models/
│   │   │   └── models.dart               # Data models
│   │   ├── services/
│   │   │   ├── firebase_auth_service.dart
│   │   │   ├── schemes_repository.dart
│   │   │   ├── user_profile_repository.dart
│   │   │   └── notifications_service.dart
│   │   ├── features/
│   │   │   ├── auth/
│   │   │   │   └── screens/
│   │   │   │       ├── splash_screen.dart
│   │   │   │       ├── onboarding_screen.dart
│   │   │   │       ├── login_screen.dart
│   │   │   │       └── signup_screen.dart
│   │   │   ├── home/
│   │   │   ├── schemes/
│   │   │   ├── eligibility/
│   │   │   ├── notifications/
│   │   │   ├── profile/
│   │   │   └── chatbot/
│   │   ├── widgets/                       # Reusable widgets
│   │   └── utils/                         # Utility functions
│   └── assets/                            # Images, fonts, icons
├── android/                               # Android configuration
├── ios/                                   # iOS configuration
├── pubspec.yaml                           # Dependencies
└── README.md
```

---

## 🔥 Firebase Setup

### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project"
3. Project Name: `govconnect-app`
4. Enable Google Analytics
5. Create project

### Step 2: Register Apps

**For Android:**
```bash
# Copy package name from android/app/build.gradle
com.example.govconnect

# Register Android app in Firebase Console
# Download google-services.json to android/app/
```

**For iOS:**
```bash
# Get iOS bundle ID
# Register iOS app in Firebase Console
# Download GoogleService-Info.plist to ios/Runner/
```

### Step 3: Enable Authentication

In Firebase Console → Authentication:
- Enable Email/Password
- Enable Phone (Optional)
- Enable Google Sign-in (Recommended)

### Step 4: Create Firestore Database

```
Location: asia-south1 (India)
Mode: Test mode (initially)
```

**Create Collections:**

1. **schemes** collection
2. **users** collection
3. **notifications** collection
4. **applications** collection (optional)

### Step 5: Update firebase_options.dart

```dart
// Replace with your Firebase credentials from Firebase Console
class DefaultFirebaseOptions {
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_ANDROID_API_KEY',
    appId: '1:YOUR_PROJECT_NUMBER:android:YOUR_APP_ID',
    messagingSenderId: 'YOUR_PROJECT_NUMBER',
    projectId: 'govconnect-app',
    databaseURL: 'https://govconnect-app.firebaseio.com',
    storageBucket: 'govconnect-app.appspot.com',
  );
}
```

---

## 📦 Installation & Setup

### Step 1: Clone Repository

```bash
git clone https://github.com/yourusername/govconnect.git
cd govconnect
```

### Step 2: Install Dependencies

```bash
flutter clean
flutter pub get
```

### Step 3: Generate Code (if using Hive/Build Runner)

```bash
flutter pub run build_runner build
```

### Step 4: Run on Device/Emulator

```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device_id>

# Run with verbose output
flutter run -v
```

### Step 5: Build Release

```bash
# Android APK
flutter build apk --release

# Android App Bundle (for Play Store)
flutter build appbundle --release

# iOS
flutter build ios --release
```

---

## ✨ Features Overview

### 1. **Authentication System**
- Email/Password signup & login
- Firebase Authentication
- User profile creation
- Password reset functionality

### 2. **Home Dashboard**
- Personalized greeting
- Recommended schemes
- Quick action buttons
- Scheme cards with key info

### 3. **Scheme Discovery**
- Browse all schemes
- Filter by category
- Search by name/keyword
- Location-based filtering

### 4. **Scheme Details**
- Complete scheme information
- Eligibility criteria
- Required documents
- Step-by-step application process
- Direct link to official website

### 5. **Eligibility Checker**
- Interactive question flow
- Smart eligibility assessment
- Personalized recommendations
- Visual progress indicator

### 6. **Bookmarks & Save**
- Save favorite schemes
- Access saved schemes anytime
- Quick reference list

### 7. **Notifications & Alerts**
- Deadline reminders
- New scheme notifications
- Eligibility confirmations
- Customizable alerts

### 8. **User Profile**
- View & edit profile
- Manage preferences
- Language selection
- Notification settings

### 9. **AI Chatbot**
- Answer scheme questions
- Provide guidance
- 24/7 assistance
- Multi-language support

---

## 🗄️ Database Schema

### Firestore Collections

#### 1. `schemes` Collection

```json
{
  "id": "scheme_001",
  "name": "Student Credit Card Scheme",
  "description": "Loan up to ₹5 lakh for education",
  "category": "Education",
  "imageUrl": "https://...",
  "eligibility": "Indian citizen, 18-35 years",
  "requiredDocuments": ["Aadhar", "PAN", "Bank Statement"],
  "applicationSteps": ["Register", "Verify", "Upload Docs"],
  "officialWebsiteUrl": "https://official-link.gov.in",
  "deadline": "2024-12-31",
  "state": "All India",
  "ministry": "Ministry of Education",
  "benefitAmount": 500000,
  "totalBeneficiaries": 50000,
  "createdAt": "2024-01-01",
  "updatedAt": "2024-03-15",
  "isActive": true
}
```

#### 2. `users` Collection

```json
{
  "uid": "user_firebase_id",
  "email": "user@example.com",
  "firstName": "Trisha",
  "lastName": "Verma",
  "phoneNumber": "+91-98765-43210",
  "state": "Maharashtra",
  "district": "Mumbai",
  "userType": "Student",
  "bookmarkedSchemes": ["scheme_001", "scheme_002"],
  "appliedSchemes": ["scheme_001"],
  "profileImageUrl": "https://...",
  "language": "en",
  "notificationsEnabled": true,
  "fcmToken": "firebase_messaging_token",
  "createdAt": "2024-01-15",
  "lastLogin": "2024-03-20"
}
```

#### 3. `notifications` Collection

```json
{
  "id": "notif_001",
  "userId": "user_id",
  "title": "Deadline Alert!",
  "message": "Student Credit Card Scheme deadline in 5 days",
  "type": "deadline",
  "schemeId": "scheme_001",
  "createdAt": "2024-03-20",
  "isRead": false,
  "deepLink": "/scheme-detail/scheme_001"
}
```

---

## 🔌 API Configuration

### REST API Endpoints (Optional Backend)

```
Base URL: https://govconnect-api.example.com/api/v1

GET    /schemes              # Get all schemes
GET    /schemes/:id          # Get scheme details
GET    /schemes/category/:id # Filter by category
POST   /applications         # Submit application
GET    /user/:uid            # Get user profile
```

---

## 🧪 Testing Guide

### Unit Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/unit/models_test.dart

# Generate coverage report
flutter test --coverage
```

### Widget Tests

```dart
// Example widget test
void main() {
  group('Login Screen Tests', () {
    testWidgets('Login button is visible', (WidgetTester tester) async {
      await tester.pumpWidget(MyApp());
      expect(find.byType(ElevatedButton), findsWidgets);
    });
  });
}
```

### Test Cases

1. **Authentication Tests**
   - [x] User signup with valid data
   - [x] User login with correct credentials
   - [x] Password reset functionality
   - [x] Invalid email validation
   - [x] Password strength validation

2. **Scheme Discovery Tests**
   - [x] Load all schemes
   - [x] Filter by category
   - [x] Search functionality
   - [x] Location-based filtering

3. **Eligibility Checker Tests**
   - [x] Question flow completion
   - [x] Correct eligibility assessment
   - [x] Answer persistence

4. **Bookmark Tests**
   - [x] Save scheme
   - [x] Remove bookmark
   - [x] Retrieve bookmarks

---

## 🚢 Deployment

### Android Deployment (Google Play Store)

```bash
# 1. Create signing key
keytool -genkey -v -keystore ~/my-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias my-key-alias

# 2. Sign the app
flutter build appbundle --release

# 3. Upload to Play Store Console
# Go to Play Store Console → Create new app → Upload bundle
```

### iOS Deployment (App Store)

```bash
# 1. Create App ID in Apple Developer
# 2. Create provisioning profile
# 3. Build for App Store
flutter build ios --release

# 4. Archive and upload via Xcode
```

---

## 🐛 Troubleshooting

### Issue: Flutter doctor errors

```bash
# Solution
flutter doctor -v
# Follow the instructions to install missing components
```

### Issue: Firebase connection errors

```bash
# Check configuration
adb logcat | grep firebase

# Verify google-services.json path
# File should be at: android/app/google-services.json
```

### Issue: Build errors

```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter pub upgrade
flutter run
```

### Issue: Hot reload not working

```bash
# Try hot restart
flutter run --verbose

# Or full rebuild
flutter build apk --debug
```

---

## 📞 Support & Contact

- **Documentation**: [Complete Docs](./DOCUMENTATION.md)
- **Issues**: Report bugs at GitHub Issues
- **Email**: support@govconnect.app

---

## 📜 License

This project is licensed under the MIT License - see LICENSE file for details.

---

**Version**: 1.0.0  
**Last Updated**: March 2024  
**Status**: Production Ready ✅
