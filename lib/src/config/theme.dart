import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// 🎨 GovConnect Design System - Official, Advanced & Professional
class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    
    // Color Scheme reflecting Official Colors
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      tertiary: AppColors.accent,
      surface: AppColors.surface,
      error: AppColors.error,
    ),
    
    scaffoldBackgroundColor: AppColors.lightBackground,
    
    // App Bar Theme - Clean and Professional
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.secondary,
      elevation: 0,
      centerTitle: true,
      scrolledUnderElevation: 2,
      shadowColor: AppColors.secondary.withOpacity(0.1),
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.secondary,
      ),
      iconTheme: IconThemeData(color: AppColors.secondary),
    ),
    
    // Text Themes
    textTheme: TextTheme(
      displayLarge: GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        color: AppColors.darkText,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.darkText,
      ),
      displaySmall: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.darkText,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.darkText,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.darkText,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.darkText,
      ),
      titleSmall: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.darkText,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.darkText,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.mediumText,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.lightText,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),
    
    // Button Themes
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 6,
        shadowColor: AppColors.primary.withOpacity(0.5),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    ),
    
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.secondary,
        side: BorderSide(color: AppColors.secondary.withOpacity(0.3), width: 1.5),
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.secondary,
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.secondary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.error, width: 1.5),
      ),
      hintStyle: GoogleFonts.inter(
        color: AppColors.lightText,
        fontSize: 14,
      ),
      labelStyle: GoogleFonts.inter(
        color: AppColors.mediumText,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),
    
    // Card Theme
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 8,
      shadowColor: AppColors.secondary.withOpacity(0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: AppColors.border.withOpacity(0.5)),
      ),
      margin: EdgeInsets.zero,
    ),
    
    // Chip Theme
    chipTheme: ChipThemeData(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      backgroundColor: Colors.white,
      selectedColor: AppColors.secondary.withOpacity(0.1),
      labelStyle: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.secondary,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.border),
      ),
    ),
  );
}

/// 🎨 Color Palette - Official Government Tricolor Theme
class AppColors {
  // Saffron / Deep Orange (Primary action color, signifying courage and strength)
  static const Color primary = Color(0xFFF27E14); 
  static const Color primaryDark = Color(0xFFD66A0C);
  static const Color primaryLight = Color(0xFFFBC697);
  
  // Ashoka Navy Blue (Official and trustworthy, signifying the wheel of law)
  static const Color secondary = Color(0xFF1A237E); 
  static const Color secondaryDark = Color(0xFF121858);
  static const Color secondaryLight = Color(0xFF535BA4);
  
  // India Green (Success, growth, agriculture)
  static const Color accent = Color(0xFF2E7D32); 
  static const Color accentLight = Color(0xFFA5D6A7);
  
  // Status Colors
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
  static const Color error = Color(0xFFD32F2F);
  static const Color info = Color(0xFF0277BD);
  
  // Neutral Text Colors
  static const Color darkText = Color(0xFF1E293B); 
  static const Color mediumText = Color(0xFF475569); 
  static const Color lightText = Color(0xFF94A3B8); 
  
  // Backgrounds
  static const Color surface = Color(0xFFFFFFFF);
  static const Color lightBackground = Color(0xFFF8FAFC); // Very light blue-grey
  static const Color border = Color(0xFFE2E8F0);
  
  // Gradients
  static const LinearGradient saffronGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF7971E), Color(0xFFFFD200)],
  );
  
  static const LinearGradient officialGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [secondary, secondaryDark],
  );
}

/// 📏 Spacing System
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double xxxl = 32.0;
  static const double massive = 48.0;
}

/// 🎯 Border Radius System
class AppBorderRadius {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double full = 999.0;
}

/// 📐 Shadow System (Modern & Soft)
class AppShadow {
  static final BoxShadow small = BoxShadow(
    color: AppColors.secondary.withOpacity(0.04),
    blurRadius: 8,
    offset: Offset(0, 2),
  );
  
  static final BoxShadow medium = BoxShadow(
    color: AppColors.secondary.withOpacity(0.08),
    blurRadius: 16,
    offset: Offset(0, 4),
  );
  
  static final BoxShadow large = BoxShadow(
    color: AppColors.secondary.withOpacity(0.12),
    blurRadius: 24,
    offset: Offset(0, 8),
  );
  
  static final BoxShadow glowSaffron = BoxShadow(
    color: AppColors.primary.withOpacity(0.4),
    blurRadius: 20,
    offset: Offset(0, 8),
  );
}

/// 📏 Screen Size Helper
class ResponsiveSize {
  static double getWidth(BuildContext context) => MediaQuery.of(context).size.width;
  static double getHeight(BuildContext context) => MediaQuery.of(context).size.height;
}
