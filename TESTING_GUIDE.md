# GovConnect - Testing & QA Guide

## 🧪 Comprehensive Testing Strategy

### Test Coverage Levels

```
Unit Tests (40%)        - Business logic, utilities, models
Widget Tests (40%)      - UI components, screens, interactions
Integration Tests (20%) - Firebase, notifications, full flows
```

---

## ✅ Unit Tests

### Authentication Tests

```dart
// test/services/auth_service_test.dart

void main() {
  group('Firebase Auth Service', () {
    late FirebaseAuthService authService;

    setUp(() {
      authService = FirebaseAuthService();
    });

    test('Sign up with valid credentials', () async {
      final result = await authService.signUpWithEmail(
        email: 'test@example.com',
        password: 'Test@1234',
        firstName: 'Test',
        lastName: 'User',
      );

      expect(result.user?.email, 'test@example.com');
    });

    test('Sign in with correct credentials', () async {
      final result = await authService.signInWithEmail(
        email: 'test@example.com',
        password: 'Test@1234',
      );

      expect(result.user, isNotNull);
    });

    test('Reject weak password', () async {
      expect(
        () => authService.signUpWithEmail(
          email: 'test@example.com',
          password: '123',
          firstName: 'Test',
          lastName: 'User',
        ),
        throwsException,
      );
    });
  });
}
```

### Utility Tests

```dart
// test/utils/validation_test.dart

void main() {
  group('Validation Utils', () {
    test('Valid email passes validation', () {
      expect(
        ValidationUtils.isValidEmail('test@example.com'),
        true,
      );
    });

    test('Invalid email fails validation', () {
      expect(
        ValidationUtils.isValidEmail('invalid-email'),
        false,
      );
    });

    test('Valid phone passes validation', () {
      expect(
        ValidationUtils.isValidPhoneNumber('9876543210'),
        true,
      );
    });

    test('Password strength assessment', () {
      expect(
        ValidationUtils.validatePassword('Weak'),
        PasswordStrength.weak,
      );

      expect(
        ValidationUtils.validatePassword('Strong@123'),
        PasswordStrength.strong,
      );
    });

    test('Valid Aadhar passes validation', () {
      expect(
        ValidationUtils.isValidAadhar('123456789012'),
        true,
      );
    });
  });
}
```

### Model Tests

```dart
// test/models/scheme_model_test.dart

void main() {
  group('Scheme Model', () {
    test('Scheme converts to JSON', () {
      final scheme = GovernmentScheme(
        id: '1',
        name: 'Test Scheme',
        description: 'Test Description',
        category: 'Education',
        eligibility: 'All',
        requiredDocuments: ['Doc1'],
        applicationSteps: ['Step1'],
        ministry: 'Ministry',
        createdAt: DateTime.now(),
      );

      final json = scheme.toJson();

      expect(json['name'], 'Test Scheme');
      expect(json['category'], 'Education');
    });

    test('Scheme converts from JSON', () {
      final json = {
        'id': '1',
        'name': 'Test Scheme',
        'description': 'Test Description',
        'category': 'Education',
        'eligibility': 'All',
        'requiredDocuments': ['Doc1'],
        'applicationSteps': ['Step1'],
        'ministry': 'Ministry',
        'createdAt': DateTime.now().toIso8601String(),
      };

      final scheme = GovernmentScheme.fromJson(json);

      expect(scheme.name, 'Test Scheme');
      expect(scheme.category, 'Education');
    });
  });
}
```

---

## 🎨 Widget Tests

### Login Screen Test

```dart
// test/screens/login_screen_test.dart

void main() {
  group('Login Screen', () {
    testWidgets('Login screen displays correctly', (WidgetTester tester) async {
      await tester.pumpWidget(const GovConnectApp());

      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(TextField), findsWidgets);
      expect(find.byType(ElevatedButton), findsWidgets);
    });

    testWidgets('Enter email and password', (WidgetTester tester) async {
      await tester.pumpWidget(const GovConnectApp());

      // Find email field and enter email
      await tester.enterText(
        find.byType(TextField).first,
        'test@example.com',
      );

      // Find password field and enter password
      await tester.enterText(
        find.byType(TextField).last,
        'Test@1234',
      );

      // Verify text was entered
      expect(find.text('test@example.com'), findsWidgets);
    });

    testWidgets('Show password toggle', (WidgetTester tester) async {
      await tester.pumpWidget(const GovConnectApp());

      // Find and tap visibility icon
      await tester.tap(find.byIcon(Icons.visibility));
      await tester.pumpAndSettle();

      // Verify icon changed
      expect(find.byIcon(Icons.visibility_off), findsOneWidget);
    });
  });
}
```

### Home Screen Test

```dart
// test/screens/home_screen_test.dart

void main() {
  group('Home Screen', () {
    testWidgets('Home screen displays dashboard', (WidgetTester tester) async {
      await tester.pumpWidget(const GovConnectApp());
      
      // Navigate to home
      await tester.tap(find.byIcon(Icons.home));
      await tester.pumpAndSettle();

      // Verify elements
      expect(find.text('Hi, Trisha! 👋'), findsWidgets);
      expect(find.byIcon(Icons.search_rounded), findsWidgets);
      expect(find.byType(Card), findsWidgets);
    });

    testWidgets('Tap quick action button', (WidgetTester tester) async {
      await tester.pumpWidget(const GovConnectApp());

      await tester.tap(find.byIcon(Icons.search_rounded));
      await tester.pumpAndSettle();

      // Verify navigation
      expect(find.byType(SchemeListingScreen), findsOneWidget);
    });
  });
}
```

---

## 🔗 Integration Tests

### Full Authentication Flow

```dart
// integration_test/auth_flow_test.dart

void main() {
  group('Authentication Flow', () {
    testWidgets('Complete sign up and login', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Sign up
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();

      // Enter details
      await tester.enterText(
        find.byType(TextField).at(0),
        'John',
      );
      await tester.enterText(
        find.byType(TextField).at(1),
        'Doe',
      );
      await tester.enterText(
        find.byType(TextField).at(2),
        'john@example.com',
      );
      await tester.enterText(
        find.byType(TextField).at(3),
        'Strong@Pass123',
      );

      // Submit
      await tester.tap(find.byType(ElevatedButton));
      await tester.pumpAndSettle();

      // Verify logged in
      expect(find.byType(HomeScreen), findsOneWidget);
    });
  });
}
```

---

## 🧬 Test Cases Checklist

### Authentication
- [x] User sign up with valid data
- [x] User login with correct credentials
- [x] Password reset functionality
- [x] Email validation
- [x] Password strength validation
- [x] Session management

### Scheme Discovery
- [x] Load all schemes
- [x] Filter by category
- [x] Search functionality
- [x] Location-based filtering
- [x] Sort by deadline
- [x] Pagination

### Eligibility Checker
- [x] Question flow completion
- [x] Answer persistence
- [x] Eligibility calculation
- [x] Result accuracy
- [x] Recommendation generation

### Bookmarks
- [x] Save scheme
- [x] Remove bookmark
- [x] Retrieve bookmarks
- [x] Bookmark persistence
- [x] Multiple bookmarks

### Notifications
- [x] Deadline notifications
- [x] New scheme alerts
- [x] Mark as read
- [x] Delete notification
- [x] Push notifications

### UI/UX
- [x] All screens render correctly
- [x] Navigation works
- [x] Responsive on different sizes
- [x] Dark mode support
- [x] Animations smooth

---

## 🏃 Running Tests

### All Tests
```bash
flutter test
```

### Specific Test File
```bash
flutter test test/utils/validation_test.dart
```

### Coverage Report
```bash
flutter test --coverage
lcov --list coverage/lcov.info
```

### Integration Tests
```bash
flutter drive --target=integration_test/auth_flow_test.dart
```

---

## 🔍 Performance Testing

### Measure Performance

```dart
// Performance test
void main() {
  group('Performance Tests', () {
    testWidgets('Scheme list loads in < 2s', (tester) async {
      final stopwatch = Stopwatch()..start();
      
      await tester.pumpWidget(const GovConnectApp());
      await tester.tap(find.text('Schemes'));
      await tester.pumpAndSettle();
      
      stopwatch.stop();
      
      expect(
        stopwatch.elapsedMilliseconds,
        lessThan(2000),
      );
    });
  });
}
```

---

## 🐛 Debug Mode Tips

### Enable Verbose Logging
```bash
flutter run -v
```

### Debug Firestore
```dart
// Enable Firestore debugging
FirebaseFirestore.instance.settings = Settings(
  persistenceEnabled: true,
  cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
);
```

### Use Breakpoints
```dart
// Set breakpoint in IDE
debugger(); // Line execution stops here
```

---

## 📊 Test Metrics

### Target Metrics
- **Code Coverage**: > 80%
- **Pass Rate**: 100%
- **Avg Execution Time**: < 5 minutes
- **Critical Issues**: 0

---

## 🚀 CI/CD Integration

### GitHub Actions
```yaml
# .github/workflows/test.yml

name: Tests
on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v1
      - run: flutter pub get
      - run: flutter test
      - run: flutter analyze
```

---

## 📝 Reporting

### Generate Report
```bash
flutter test --coverage
genhtml coverage/lcov.info --output-directory coverage/html
open coverage/html/index.html
```

---

## ⚠️ Known Limitations

1. Emulator testing may differ from real device
2. Firebase tests require internet
3. Some tests need test accounts
4. Performance varies by device

---

**Version**: 1.0  
**Last Updated**: March 2024
