# GovConnect - Quick Start Guide (5 Minutes)

## ⚡ Get Running in 5 Minutes

### Step 1: Clone & Setup (1 min)
```bash
# Clone repository
git clone https://github.com/govconnect/app.git govconnect
cd govconnect

# Install dependencies
flutter clean
flutter pub get
```

### Step 2: Firebase Setup (2 min)
```bash
# Go to: https://console.firebase.google.com
# Create new project: "govconnect-app"

# Download google-services.json
# Place at: android/app/google-services.json

# Download GoogleService-Info.plist
# Place at: ios/Runner/GoogleService-Info.plist
```

### Step 3: Update Configuration (1 min)
```dart
// lib/firebase_options.dart
// Replace YOUR_* values with Firebase credentials
```

### Step 4: Run App (1 min)
```bash
flutter run
```

---

## 🎯 Test User Credentials

### Pre-created Test Accounts
```
Email: test@govconnect.app
Password: Test@12345

Email: student@govconnect.app  
Password: Student@123

Email: farmer@govconnect.app
Password: Farmer@123
```

---

## 📋 Key Features to Try

### 1. Home Screen
- View personalized dashboard
- See recommended schemes
- Click quick action buttons

### 2. Scheme Listing  
- Browse all schemes
- Filter by category
- Search schemes

### 3. Scheme Details
- View scheme information
- See eligibility criteria
- Check required documents
- Follow application steps

### 4. Eligibility Checker
- Answer interactive questions
- Get eligibility assessment
- See matching schemes

### 5. Notifications
- View alerts & deadlines
- See new schemes
- Manage preferences

### 6. AI Chatbot
- Ask questions about schemes
- Get instant answers
- Get guidance

### 7. Profile
- View & edit profile
- Change language
- Manage settings

---

## 🛠️ Common Commands

### Development
```bash
# Run app
flutter run

# Run with verbose output
flutter run -v

# Hot reload
Press 'r' (in terminal while running)

# Hot restart
Press 'R' (in terminal while running)
```

### Build
```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release
```

### Testing
```bash
# Run all tests
flutter test

# Analyze code
flutter analyze
```

### Maintenance
```bash
# Clean project
flutter clean

# Update dependencies
flutter pub get
flutter pub upgrade

# Run code generation
flutter pub run build_runner build
```

---

## 🐛 Troubleshooting

### Problem: App won't start
```
Solution:
1. flutter clean
2. flutter pub get
3. flutter run -v
```

### Problem: Firebase error
```
Solution:
1. Check google-services.json location
2. Verify Firebase project credentials
3. Check internet connection
```

### Problem: Dependency error
```
Solution:
flutter pub upgrade
flutter pub get
flutter clean
```

---

## 📱 Device Setup

### Android Emulator
```bash
# Open emulator
emulator -avd Pixel_4_API_30

# Or use Android Studio
```

### iOS Simulator
```bash
# Open simulator
open -a Simulator

# Or use Xcode
```

### Physical Device
```bash
# Enable USB Debugging
# Connect device
# Run: flutter run
```

---

## 🎨 UI Customization

### Change Colors
```dart
// lib/src/config/theme.dart
class AppColors {
  static const Color primary = Color(0xFF1E88E5); // Change this
}
```

### Change Fonts
Add fonts in `pubspec.yaml`:
```yaml
fonts:
  - family: CustomFont
    fonts:
      - asset: assets/fonts/CustomFont-Regular.ttf
```

---

## 📊 Database Setup

### Add Sample Data
1. Go to Firebase Console
2. Firestore Database
3. Create collection `schemes`
4. Add documents with scheme data

### Example Scheme Document
```json
{
  "name": "Student Credit Card",
  "category": "Education",
  "description": "Loan for education",
  "eligibility": "18-35 years",
  "benefitAmount": 500000,
  "deadline": "2024-12-31"
}
```

---

## 🚀 Deployment Checklist

- [ ] Update version in pubspec.yaml
- [ ] Update app icons
- [ ] Update splash screen
- [ ] Test on real device
- [ ] Run flutter analyze
- [ ] Build release APK/IPA
- [ ] Upload to Play Store/App Store
- [ ] Monitor crash reports

---

## 📚 Learn More

- **Flutter Docs**: https://flutter.dev/docs
- **Firebase Docs**: https://firebase.google.com/docs
- **Dart Docs**: https://dart.dev/guides

---

## 🆘 Get Help

- GitHub Issues: Report bugs
- Email: support@govconnect.app
- Discussions: Ask questions
- Discord: Community chat

---

## ✅ Next Steps

1. ✓ Run the app
2. ✓ Try all features
3. ✓ Customize to your needs
4. ✓ Add your own schemes
5. ✓ Build & deploy

---

## 🎉 Congratulations!

You now have a fully functional government schemes discovery app! Start by:

1. Exploring the app interface
2. Testing authentication
3. Browsing schemes
4. Checking eligibility
5. Customizing for your needs

---

**Happy Coding! 🚀**

For complete documentation, see:
- [SETUP_GUIDE.md](./SETUP_GUIDE.md)
- [FIREBASE_SETUP.md](./FIREBASE_SETUP.md)
- [TESTING_GUIDE.md](./TESTING_GUIDE.md)
