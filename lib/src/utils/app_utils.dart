// Utility functions for GovConnect

import 'package:intl/intl.dart';

/// 📅 Date Utilities
class DateUtils {
  /// Format date as "25 Mar 2024"
  static String formatDate(DateTime date) {
    return DateFormat('d MMM yyyy').format(date);
  }

  /// Format date as "25/03/2024"
  static String formatDateShort(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  /// Get days remaining from now
  static int getDaysRemaining(DateTime deadline) {
    return deadline.difference(DateTime.now()).inDays;
  }

  /// Format days as "5 days", "Today", "Expired"
  static String formatDeadline(DateTime deadline) {
    final daysLeft = getDaysRemaining(deadline);
    if (daysLeft < 0) return 'Expired';
    if (daysLeft == 0) return 'Today';
    if (daysLeft == 1) return 'Tomorrow';
    return '$daysLeft days left';
  }

  /// Get deadline urgency level
  static DeadlineUrgency getUrgencyLevel(DateTime deadline) {
    final daysLeft = getDaysRemaining(deadline);
    if (daysLeft < 0) return DeadlineUrgency.expired;
    if (daysLeft <= 3) return DeadlineUrgency.urgent;
    if (daysLeft <= 7) return DeadlineUrgency.soon;
    return DeadlineUrgency.upcoming;
  }
}

enum DeadlineUrgency { expired, urgent, soon, upcoming }

/// 💵 Currency & Number Utilities
class NumberUtils {
  /// Format number as Indian currency
  /// 1000000 → ₹10,00,000
  static String formatCurrency(num amount) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  /// Format number with commas
  /// 1000000 → 10,00,000
  static String formatNumber(int number) {
    return NumberFormat('#,##,##0', 'en_IN').format(number);
  }

  /// Convert to abbreviated format
  /// 50000 → 50K, 1000000 → 1M
  static String formatCompact(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }
}

/// ✉️ Email & Text Validation
class ValidationUtils {
  /// Validate email format
  static bool isValidEmail(String email) {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(email);
  }

  /// Validate phone number (Indian format)
  static bool isValidPhoneNumber(String phone) {
    return RegExp(r'^[6-9]\d{9}$').hasMatch(phone.replaceAll(RegExp(r'\D'), ''));
  }

  /// Validate password strength
  static PasswordStrength validatePassword(String password) {
    if (password.length < 8) return PasswordStrength.weak;
    if (!password.contains(RegExp(r'[A-Z]'))) return PasswordStrength.weak;
    if (!password.contains(RegExp(r'[a-z]'))) return PasswordStrength.weak;
    if (!password.contains(RegExp(r'[0-9]'))) return PasswordStrength.weak;
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return PasswordStrength.medium;
    }
    return PasswordStrength.strong;
  }

  /// Validate Aadhar number
  static bool isValidAadhar(String aadhar) {
    return RegExp(r'^\d{12}$').hasMatch(aadhar.replaceAll(RegExp(r'\s'), ''));
  }

  /// Validate PAN number
  static bool isValidPAN(String pan) {
    return RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(pan);
  }
}

enum PasswordStrength { weak, medium, strong }

/// 🗂️ String Utilities
class StringUtils {
  /// Capitalize first letter
  /// "hello" → "Hello"
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  /// Truncate string
  /// "Hello World", 5 → "Hello..."
  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return text.substring(0, maxLength) + '...';
  }

  /// Remove special characters
  static String removeSpecialCharacters(String text) {
    return text.replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '');
  }

  /// Convert snake_case to camelCase
  static String snakeToCamelCase(String text) {
    List<String> parts = text.split('_');
    return parts[0] +
        parts.skip(1).map((part) => capitalize(part)).join('');
  }
}

/// 🎨 Color Utilities
class ColorUtils {
  /// Get color for scheme category
  static String getCategoryColor(String category) {
    const categoryColors = {
      'Education': '#1E88E5',
      'Health': '#43A047',
      'Agriculture': '#FFA726',
      'Employment': '#00BCD4',
      'Startup': '#AB47BC',
      'Pension': '#FF7043',
    };
    return categoryColors[category] ?? '#757575';
  }

  /// Get icon for category
  static String getCategoryIcon(String category) {
    const categoryIcons = {
      'Education': '🎓',
      'Health': '🏥',
      'Agriculture': '🌾',
      'Employment': '💼',
      'Startup': '🚀',
      'Pension': '👴',
    };
    return categoryIcons[category] ?? '📋';
  }
}

/// 📍 Location Utilities
class LocationUtils {
  /// Get all Indian states
  static List<String> getIndianStates() {
    return [
      'Andhra Pradesh',
      'Arunachal Pradesh',
      'Assam',
      'Bihar',
      'Chhattisgarh',
      'Goa',
      'Gujarat',
      'Haryana',
      'Himachal Pradesh',
      'Jharkhand',
      'Karnataka',
      'Kerala',
      'Madhya Pradesh',
      'Maharashtra',
      'Manipur',
      'Meghalaya',
      'Mizoram',
      'Nagaland',
      'Odisha',
      'Punjab',
      'Rajasthan',
      'Sikkim',
      'Tamil Nadu',
      'Telangana',
      'Tripura',
      'Uttar Pradesh',
      'Uttarakhand',
      'West Bengal',
    ];
  }

  /// Get districts for a state (sample)
  static List<String> getDistrictsForState(String state) {
    const stateDistricts = {
      'Maharashtra': [
        'Mumbai',
        'Pune',
        'Nagpur',
        'Aurangabad',
        'Nashik'
      ],
      'Karnataka': [
        'Bangalore',
        'Mysore',
        'Mangalore',
        'Belgaum',
        'Hubli'
      ],
      'Tamil Nadu': [
        'Chennai',
        'Coimbatore',
        'Madurai',
        'Salem',
        'Trichy'
      ],
    };
    return stateDistricts[state] ?? [];
  }
}

/// 🔐 Encryption Utilities
class EncryptionUtils {
  /// Simple hash function for sensitive data
  static String hashString(String input) {
    return input.hashCode.toString();
  }

  /// Generate random token
  static String generateToken(int length) {
    const chars =
        'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz0123456789';
    return List.generate(length, (index) {
      return chars[DateTime.now().millisecond % chars.length];
    }).join();
  }
}

/// 📊 Analytics Utilities
class AnalyticsUtils {
  /// Track user action
  static void trackEvent(String eventName, {Map<String, dynamic>? parameters}) {
    print('📊 Event: $eventName');
    if (parameters != null) {
      print('   Parameters: $parameters');
    }
  }

  /// Track screen view
  static void trackScreen(String screenName) {
    print('📱 Screen: $screenName');
  }

  /// Track error
  static void trackError(String errorName, String? errorDetails) {
    print('❌ Error: $errorName');
    if (errorDetails != null) {
      print('   Details: $errorDetails');
    }
  }
}

/// 🛠️ Device Utilities
class DeviceUtils {
  /// Check if device is in dark mode
  static bool isDarkMode() {
    // Implement based on device settings
    return false;
  }

  /// Check if device is tablet
  static bool isTablet(double screenWidth) {
    return screenWidth >= 600;
  }

  /// Get device info
  static String getDeviceInfo() {
    return 'Device Info';
    // Implement using device_info_plus package
  }
}
