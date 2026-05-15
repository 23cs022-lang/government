# GovConnect - Firebase Setup & Integration Guide

## 📋 Complete Firebase Configuration

### 1. Project Creation

```bash
# Prerequisites
- Google Account
- Google Cloud Project (optional, but recommended)

# Steps:
1. Go to https://console.firebase.google.com
2. Click "Add project"
3. Project Name: govconnect-app
4. Accept terms
5. Create project
```

### 2. Register Your Apps

#### Android App Registration

```bash
# Get package name from android/app/build.gradle
Package name: com.example.govconnect

# Steps in Firebase Console:
1. Project Settings → Add App → Android
2. Enter package name
3. Download google-services.json
4. Place at: android/app/google-services.json
```

#### iOS App Registration

```bash
# Steps in Firebase Console:
1. Project Settings → Add App → iOS
2. Enter bundle ID: com.example.govconnect
3. Download GoogleService-Info.plist
4. Place at: ios/Runner/GoogleService-Info.plist
```

### 3. Enable Authentication

```firebase
Authentication → Sign-in method

Enable:
☑ Email/Password
  - Enable email link sign-in
  - Create password policy
  
☑ Google
  - Configure OAuth consent screen
  - Add authorized domains
  
☑ Phone (Optional)
  - Configure reCAPTCHA
```

### 4. Setup Firestore Database

```firebase
Firestore Database → Create database

Configuration:
- Location: asia-south1 (Asia - Delhi) ← For India
- Mode: Test mode (initially)
- Then update security rules later
```

### 5. Create Collections

```
firestore/
├── schemes/          (Public read, admin write)
├── users/            (Private, user-specific)
├── notifications/    (Private, user-specific)
└── applications/     (Private, user-specific)
```

### 6. Setup Cloud Messaging (Push Notifications)

```firebase
Cloud Messaging → Project credentials

Configure:
☑ Enable Firebase Cloud Messaging API
☑ Copy Server Key
☑ Copy Sender ID

Use in flutter_local_notifications package
```

### 7. Upload Firestore Rules

```
Firestore → Rules → Copy rules from FIRESTORE_RULES.txt
```

---

## 🔑 Update Firebase Configuration

### Step 1: Get Your Credentials

Go to Firebase Console:
```
Project Settings → General
```

Copy:
- Project ID
- API Key
- App ID
- Sender ID
- Project Number

### Step 2: Update firebase_options.dart

```dart
// lib/firebase_options.dart

import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError('DefaultFirebaseOptions are not supported for this platform.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_WEB_API_KEY',
    appId: '1:YOUR_PROJECT_NUMBER:web:YOUR_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'govconnect-app',
    authDomain: 'govconnect-app.firebaseapp.com',
    storageBucket: 'govconnect-app.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_ANDROID_API_KEY',
    appId: '1:YOUR_PROJECT_NUMBER:android:YOUR_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'govconnect-app',
    databaseURL: 'https://govconnect-app.firebaseio.com',
    storageBucket: 'govconnect-app.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_IOS_API_KEY',
    appId: '1:YOUR_PROJECT_NUMBER:ios:YOUR_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'govconnect-app',
    databaseURL: 'https://govconnect-app.firebaseio.com',
    storageBucket: 'govconnect-app.appspot.com',
    iosBundleId: 'com.example.govconnect',
  );
}
```

### Step 3: Update Android Configuration

```gradle
// android/app/build.gradle

android {
    namespace "com.example.govconnect"
    compileSdkVersion 34
    
    defaultConfig {
        applicationId "com.example.govconnect"
        minSdkVersion 21
        targetSdkVersion 34
        versionCode 1
        versionName "1.0"
    }
}

dependencies {
    implementation 'com.google.firebase:firebase-bom:32.0.0'
}

apply plugin: 'com.google.gms.google-services'
```

### Step 4: Update iOS Configuration

```yaml
# ios/Podfile

platform :ios, '11.0'

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] ||= [
        '$(inherited)',
        'FIREBASE_ANALYTICS_COLLECTION_ENABLED=1',
      ]
    end
  end
end
```

---

## 📱 Initialize Firebase in App

### main.dart

```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const GovConnectApp());
}
```

---

## 🔐 Security Rules - Firestore

Copy from FIRESTORE_RULES.txt and paste in Firebase Console:
```
Firestore → Rules → Publish
```

---

## 🌐 Hosting (Optional)

```bash
# Setup Firebase Hosting
firebase init hosting

# Deploy
firebase deploy --only hosting
```

---

## 📊 Sample Data - Initial Setup

### Add Sample Schemes

```json
// Collection: schemes
// Document: scheme_001

{
  "name": "Student Credit Card Scheme",
  "description": "Educational loan up to ₹5 lakh",
  "category": "Education",
  "eligibility": "Indian citizen, 18-35 years, enrolled in recognized institution",
  "requiredDocuments": [
    "Aadhar Card",
    "PAN Card",
    "Bank Statement (6 months)",
    "College Admission Letter",
    "Income Certificate"
  ],
  "applicationSteps": [
    "Register on official portal",
    "Verify personal details",
    "Upload required documents",
    "Bank verification process",
    "Loan approval and disbursement"
  ],
  "officialWebsiteUrl": "https://www.pmjdy.gov.in",
  "deadline": "2024-12-31",
  "state": "All India",
  "ministry": "Ministry of Education",
  "benefitAmount": 500000,
  "totalBeneficiaries": 50000,
  "createdAt": "2024-01-01T00:00:00Z",
  "updatedAt": "2024-03-20T10:30:00Z",
  "isActive": true
}
```

---

## 🧪 Testing with Emulator

```bash
# Start Firebase Emulator Suite
firebase emulators:start

# Use emulator in app (update firebase_options.dart)
if (kDebugMode) {
  FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
  FirebaseFirestore.instance.useFirestoreEmulator('localhost', 8080);
}
```

---

## ⚠️ Important Notes

1. **API Keys**: Keep API keys secure, never commit to GitHub
2. **Rules**: Update security rules before production
3. **Quotas**: Monitor Firestore read/write quotas
4. **Costs**: Use Firebase free tier initially
5. **Backups**: Enable automatic backups

---

## 📞 Troubleshooting

### Issue: google-services.json not found
```
Solution: Place at android/app/google-services.json
```

### Issue: Pod dependencies fail (iOS)
```
Solution: 
cd ios
rm -rf Pods
rm Podfile.lock
pod install
```

### Issue: Firebase initialization error
```
Solution: 
1. Check if app is registered in Firebase Console
2. Verify configuration files
3. Check internet connection
4. Rebuild app: flutter clean && flutter pub get
```

---

## ✅ Verification Checklist

- [x] Firebase project created
- [x] Android app registered
- [x] iOS app registered
- [x] google-services.json placed
- [x] GoogleService-Info.plist placed
- [x] firebase_options.dart updated
- [x] Authentication enabled
- [x] Firestore database created
- [x] Security rules deployed
- [x] Cloud Messaging configured
- [x] Sample data added

---

## 🚀 Next Steps

1. Deploy to production
2. Monitor usage and costs
3. Optimize security rules
4. Scale database as needed

---

**Version**: 1.0  
**Last Updated**: March 2024
