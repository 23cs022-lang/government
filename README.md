# GovConnect - Government Schemes Discovery App

<p align="center">
  <img src="assets/images/logo.png" alt="GovConnect Logo" width="120">
  <h1 align="center">GovConnect</h1>
  <p align="center">Discover and Apply for Government Schemes - Simple, Smart, Guided</p>
</p>

---

## 🎯 About GovConnect

GovConnect is an innovative Flutter mobile application designed to help users easily discover, understand, and apply for government schemes (central and state) in India. The app simplifies the complex process of finding eligible schemes through an intelligent UI, AI chatbot, and personalized recommendations.

**Target Users:**
- 👨‍🎓 Students (Scholarships, Loans)
- 🌾 Farmers (Subsidies, Support Programs)
- 💼 Job Seekers (Skill Development, Employment)
- 🏢 Entrepreneurs (Startup Support)
- 👴 Senior Citizens (Pension, Healthcare)
- 👨‍💼 Everyone seeking government benefits

---

## ✨ Key Features

### Core Features
✅ **Scheme Discovery** - Browse 1000+ government schemes  
✅ **Smart Search** - Filter by category, location, eligibility  
✅ **Detailed Information** - Complete scheme details with eligibility  
✅ **Eligibility Checker** - AI-powered smart eligibility assessment  
✅ **Bookmarks** - Save favorite schemes for quick access  
✅ **Application Tracker** - Step-by-step application guidance  
✅ **Push Notifications** - Deadline alerts & new scheme updates  
✅ **Multi-Language Support** - English + Regional languages  

### Advanced Features
🤖 **AI Chatbot** - 24/7 scheme guidance  
📍 **Location-Based** - Schemes relevant to your location  
🎯 **Personalized Recommendations** - Based on user profile  
🔔 **Smart Notifications** - Deadline countdowns & alerts  
💬 **Voice Assistant** (Coming Soon)  
📊 **Application Status** - Track your applications  

### UI/UX Innovations
🎨 **Modern Design** - Soft gradients, smooth animations  
📱 **Responsive Layout** - Works on all screen sizes  
♿ **Accessible** - WCAG compliant, easy for all users  
🌍 **Multi-Language** - Hindi, Marathi, Bengali support  
⚡ **Fast & Smooth** - Optimized performance  

---

## 🏗️ Project Architecture

### Technology Stack
- **Frontend**: Flutter 3.0+ (Dart)
- **Backend**: Firebase
- **Database**: Firestore
- **Authentication**: Firebase Auth
- **Notifications**: Firebase Cloud Messaging
- **State Management**: Riverpod + Provider
- **Routing**: Go Router

### Architecture Pattern
Clean Architecture + MVVM Pattern
```
UI Layer (Screens) → Business Logic (ViewModels) → Services → Firebase
```

---

## 📥 Installation

### Prerequisites
```bash
# Check Flutter installation
flutter --version

# Upgrade Flutter
flutter upgrade

# Get all dependencies
flutter pub get
```

### Quick Start
```bash
# Clone repository
git clone https://github.com/govconnect/app.git
cd govconnect

# Install dependencies
flutter pub get

# Run app
flutter run
```

### Detailed Setup
See [SETUP_GUIDE.md](./SETUP_GUIDE.md) for complete setup instructions.

---

## 🔥 Firebase Configuration

### Step 1: Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create new project named `govconnect-app`
3. Enable Google Analytics

### Step 2: Download Configuration Files
- **Android**: Download `google-services.json` → `android/app/`
- **iOS**: Download `GoogleService-Info.plist` → `ios/Runner/`

### Step 3: Update Credentials
Update `lib/firebase_options.dart` with your Firebase credentials

### Step 4: Initialize Services
```dart
// In main.dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

---

## 📂 Project Structure

```
govconnect/
├── lib/
│   ├── main.dart
│   ├── src/
│   │   ├── app.dart
│   │   ├── config/
│   │   │   ├── theme.dart (Design System)
│   │   │   └── routes.dart (Navigation)
│   │   ├── models/ (Data Models)
│   │   ├── services/ (Firebase Services)
│   │   ├── features/
│   │   │   ├── auth/ (Authentication)
│   │   │   ├── home/ (Dashboard)
│   │   │   ├── schemes/ (Scheme Discovery)
│   │   │   ├── eligibility/ (Eligibility Checker)
│   │   │   ├── notifications/ (Alerts)
│   │   │   ├── profile/ (User Profile)
│   │   │   └── chatbot/ (AI Assistant)
│   │   └── widgets/ (Reusable Components)
├── assets/ (Images, Fonts, Icons)
└── pubspec.yaml (Dependencies)
```

---

## 🎨 Design System

### Color Palette
```
Primary:      #1E88E5 (Vibrant Blue)
Secondary:    #00BCD4 (Cyan)
Accent:       #FFB74D (Warm Orange)
Success:      #43A047 (Green)
Warning:      #FFA726 (Orange)
Error:        #E53935 (Red)
```

### Typography
- **Headers**: Poppins (Bold, SemiBold)
- **Body**: Roboto (Regular, Medium)
- **Sizes**: 12px, 14px, 16px, 18px, 20px, 24px, 28px, 32px

### Components
- Rounded Cards (16px border radius)
- Smooth Gradients
- Large Touch Targets (48x48px minimum)
- Clear Visual Hierarchy

---

## 🚀 Getting Started - Quick Walkthrough

### 1. Splash Screen
- App logo animation
- 3-second delay before navigation

### 2. Onboarding
- 4-step introduction
- Feature highlights
- Skip option available

### 3. Authentication
- Sign up with email
- Login with credentials
- Password reset

### 4. Home Dashboard
- Personalized greeting
- Quick action buttons
- Recommended schemes
- Easy navigation

### 5. Scheme Discovery
- Browse all schemes
- Search & filter
- View detailed information

### 6. Eligibility Checker
- Interactive question flow
- Real-time progress
- Instant results

### 7. Notifications
- Timeline view
- Deadline countdowns
- Action-based alerts

---

## 📖 Usage Examples

### Example 1: Search for Education Schemes
```
Home → Schemes → Search "Education" → Filter by State → View Results
```

### Example 2: Check Eligibility
```
Home → Eligibility Checker → Answer Questions → View Results
```

### Example 3: Get Scheme Details
```
Home → Browse Schemes → Select Scheme → View Details → Apply Now
```

### Example 4: Ask Chatbot
```
Home → Chat with AI → Ask Question → Get Guidance
```

---

## 🧪 Testing

### Run Tests
```bash
flutter test
```

### Test Coverage
```bash
flutter test --coverage
```

### Key Test Cases
- User authentication
- Scheme search & filtering
- Eligibility assessment
- Bookmark functionality
- Notification delivery

---

## 📱 Screenshots

```
[Splash Screen]  →  [Onboarding]  →  [Login]  →  [Home Dashboard]
       ↓               ↓              ↓            ↓
  Logo Animation   Feature Intro  Email/Pass  Personalized
     3sec          4 Screens      Login       Recommendations
                   Easy Walkthrough

[Home Dashboard] → Multiple Screens:
├── Schemes Tab (Browse & Search)
├── Eligibility Tab (Check Eligibility)
├── Notifications Tab (View Alerts)
├── Profile Tab (Manage Account)
└── Chatbot (Get Guidance)
```

---

## 🔐 Security & Privacy

✅ **Secure Authentication** - Firebase Auth with SSL  
✅ **Data Encryption** - All data transmitted over HTTPS  
✅ **Privacy Policy** - Compliant with Indian privacy laws  
✅ **No Data Sharing** - Your data is yours only  
✅ **Regular Audits** - Security checked regularly  

---

## 📊 Database Schema

### Collections:
1. **schemes** - Government scheme details
2. **users** - User profiles & preferences
3. **notifications** - User notifications
4. **applications** - Application tracking

See [SETUP_GUIDE.md](./SETUP_GUIDE.md#-database-schema) for detailed schema.

---

## 🎯 Roadmap

### Version 1.0 (Current)
- ✅ Core scheme discovery
- ✅ User authentication
- ✅ Eligibility checker
- ✅ Basic AI chatbot
- ✅ Notifications

### Version 1.1 (Next)
- 📋 Advanced analytics
- 🗣️ Voice assistant
- 📸 Document upload
- 📱 Video tutorials

### Version 2.0 (Future)
- 🤖 ML-based recommendations
- 🌐 Real-time scheme updates
- 💳 Payment integration
- 🏛️ Government portal integration

---

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📞 Support

- 📧 **Email**: support@govconnect.app
- 🐛 **Report Issues**: [GitHub Issues](https://github.com/govconnect/issues)
- 💬 **Chat**: Available in the app
- 📱 **Phone**: +91-XXXXXXXXXX

---

## 📜 License

This project is licensed under the MIT License - see [LICENSE](./LICENSE) file for details.

---

## 👏 Acknowledgments

- **Flutter Team** - For the amazing framework
- **Firebase** - For backend services
- **Contributors** - For making this project better
- **Users** - For providing valuable feedback

---

## 📈 Statistics

- **Total Schemes**: 1000+
- **States Covered**: All 28 States + 8 UTs
- **Categories**: 50+
- **Users**: Growing community
- **App Rating**: ⭐⭐⭐⭐⭐ (Coming soon to Play Store)

---

## 🎓 Learn More

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Guide](https://firebase.google.com/docs)
- [Dart Language](https://dart.dev)

---

**Made with ❤️ for Indians | Helping India Grow**

*Last Updated: March 2024*  
*Version: 1.0.0*  
*Status: Production Ready* ✅

---

### Quick Links
- [Setup Guide](./SETUP_GUIDE.md)
- [API Documentation](./API_DOCS.md)
- [Architecture](./ARCHITECTURE.md)
- [Contributing Guide](./CONTRIBUTING.md)
