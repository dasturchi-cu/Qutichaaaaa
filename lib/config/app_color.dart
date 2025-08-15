import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color? primaryColor;
  final Color? accentColor;
  final Color? secondaryColor;
  final Color? light;
  final Color? dark;
  final Color? buttonColor;
  final Color? headingColor;
  final Color? bodyTextColor;
  final Color? bodyTextSmallColor;
  final Color? hintTextColor;
  final Color? errorColor;

  const AppColors({
    required this.primaryColor,
    required this.accentColor,
    required this.secondaryColor,
    required this.light,
    required this.dark,
    required this.buttonColor,
    this.headingColor,
    required this.bodyTextColor,
    required this.bodyTextSmallColor,
    required this.hintTextColor,
    required this.errorColor,
  });

  @override
  AppColors copyWith({
    Color? primaryColor,
    Color? accentColor,
    Color? secondaryColor,
    Color? light,
    Color? dark,
    Color? buttonColor,
    Color? headingColor,
    Color? bodyTextColor,
    Color? bodyTextSmallColor,
    Color? titleTextColor,
    Color? hintTextColor,
    Color? errorColor,
  }) {
    return AppColors(
      primaryColor: primaryColor ?? this.primaryColor,
      accentColor: accentColor ?? this.accentColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      light: light ?? this.light,
      dark: dark ?? this.dark,
      buttonColor: buttonColor ?? this.buttonColor,
      headingColor: headingColor ?? this.headingColor,
      bodyTextColor: bodyTextColor ?? this.bodyTextColor,
      bodyTextSmallColor: bodyTextSmallColor ?? this.bodyTextSmallColor,
      hintTextColor: hintTextColor ?? this.hintTextColor,
      errorColor: errorColor ?? this.errorColor,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }
    return AppColors(
      primaryColor: Color.lerp(primaryColor, other.primaryColor, t),
      accentColor: Color.lerp(accentColor, other.accentColor, t),
      secondaryColor: Color.lerp(secondaryColor, other.secondaryColor, t),
      light: Color.lerp(light, other.light, t),
      dark: Color.lerp(dark, other.dark, t),
      buttonColor: Color.lerp(buttonColor, other.buttonColor, t),
      headingColor: Color.lerp(headingColor, other.headingColor, t),
      bodyTextColor: Color.lerp(bodyTextColor, other.bodyTextColor, t),
      bodyTextSmallColor:
          Color.lerp(bodyTextSmallColor, other.bodyTextSmallColor, t),
      hintTextColor: Color.lerp(hintTextColor, other.hintTextColor, t),
      errorColor: Color.lerp(errorColor, other.errorColor, t),
    );
  }
}

// Modern Gradient Colors - Soft Blue Theme Strategy
class ModernAppColors {
  // Primary Color Strategy
  static const Color primaryBlue = Color(0xFF90CAF9);      // Primary accent: general highlights, icons, borders
  static const Color strongBlue = Color(0xFF42A5F5);       // Strong accent: main CTAs, active states, important tags
  static const Color promoBlue = Color(0xFFE3F2FD);        // Promo background: banner backgrounds, promo blocks
  static const Color secondaryBlue = Color(0xFF64B5F6);    // Secondary: supporting elements
  static const Color lightBlue = Color(0xFFBBDEFB);        // Light blue for subtle backgrounds
  static const Color darkBlue = Color(0xFF1A3D5C);         // Text on white: dark blue-gray for good contrast
  static const Color softBlue = Color(0xFFE1F5FE);         // Soft blue for gentle backgrounds
  static const Color gentleBlue = Color(0xFFF3F9FF);       // Gentle blue for very subtle backgrounds
  
  // Gradient Definitions
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryBlue, secondaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient strongGradient = LinearGradient(
    colors: [strongBlue, primaryBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient promoGradient = LinearGradient(
    colors: [promoBlue, softBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    colors: [primaryBlue, lightBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient softGradient = LinearGradient(
    colors: [lightBlue, softBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient gentleGradient = LinearGradient(
    colors: [softBlue, gentleBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  // Status Colors
  static const Color successGreen = Color(0xFF4CAF50);     // Success green
  static const Color warningOrange = Color(0xFFFF9800);    // Warning orange
  static const Color errorRed = Color(0xFFF44336);         // Error red
  
  // Neutral Colors for Text and Borders
  static const Color neutral50 = Color(0xFFFFFFFF);        // Pure white background
  static const Color neutral100 = Color(0xFFF8FBFF);       // Very light blue tint
  static const Color neutral200 = Color(0xFFE3F2FD);       // Light blue
  static const Color neutral300 = Color(0xFFBBDEFB);       // Soft blue
  static const Color neutral400 = Color(0xFF90CAF9);       // Primary blue
  static const Color neutral500 = Color(0xFF64B5F6);       // Secondary blue
  static const Color neutral600 = Color(0xFF42A5F5);       // Strong blue
  static const Color neutral700 = Color(0xFF2196F3);       // Material blue
  static const Color neutral800 = Color(0xFF1976D2);       // Darker blue
  static const Color neutral900 = Color(0xFF0D47A1);       // Dark blue
  static const Color neutral950 = Color(0xFF1A3D5C);       // Text color on white
  
  // Surface Colors
  static const Color surfaceLight = Color(0xFFFFFFFF);     // White surface
  static const Color surfaceDark = Color(0xFF1A3D5C);      // Dark surface
  static const Color surfaceCard = Color(0xFFF8FBFF);      // Card background
  static const Color surfaceSoft = Color(0xFFE3F2FD);      // Soft surface
  
  // Border Colors
  static const Color borderLight = Color(0xFFE3F2FD);      // Light border
  static const Color borderDark = Color(0xFF90CAF9);       // Dark border
  static const Color borderSoft = Color(0xFFBBDEFB);       // Soft border
}

class EcommerceAppColor {
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF1F1F5);
  static const Color black = Color(0xFF000000);
  static const Color gray = Color(0xFF617986);
  static const Color lightGray = Color(0xFF979899);
  static Color primary = const Color(0xFFEE456B);
  static const Color carrotOrange = Color(0xFFFF8322);
  static const Color blueChalk = Color(0xFFF3E9FF);
  static const Color red = Color(0xFFFF2424);
  static const Color green = Color(0xFF1EDD31);
  static const Color blue = Color(0xFF2196F3);
  
  // New modern colors
  static const Color primaryModern = Color(0xFF667eea);
  static const Color secondaryModern = Color(0xFFf093fb);
  static const Color accentModern = Color(0xFF4facfe);
  static const Color successModern = Color(0xFF43e97b);
  static const Color warningModern = Color(0xFFfa709a);
  
  // API Theme Colors
  static Color primary50 = const Color(0xFFfdeaef);
  static Color primary100 = const Color(0xFFfbd5df);
  static Color primary200 = const Color(0xFFf7abc0);
  static Color primary300 = const Color(0xFFf382a0);
  static Color primary400 = const Color(0xFFef5881);
  static Color primary500 = const Color(0xFFeb2e61);
  static Color primary600 = const Color(0xFFd42957);
  static Color primary700 = const Color(0xFFbc254e);
  static Color primary800 = const Color(0xFFa52044);
  static Color primary900 = const Color(0xFF8d1c3a);
  static Color primary950 = const Color(0xFF761731);
  
  // Update primary color from API
  static void updatePrimaryColorFromAPI(String hexColor) {
    try {
      primary = hexToColor(hexColor);
      // Update gradient colors based on new primary
      _updateGradientColors();
    } catch (e) {
      debugPrint('Error updating primary color: $e');
    }
  }
  
  // Update gradient colors based on primary
  static void _updateGradientColors() {
    // Create gradient variations based on primary color
    primary50 = primary.withOpacity(0.05);
    primary100 = primary.withOpacity(0.1);
    primary200 = primary.withOpacity(0.2);
    primary300 = primary.withOpacity(0.3);
    primary400 = primary.withOpacity(0.4);
    primary500 = primary;
    primary600 = primary.withOpacity(0.6);
    primary700 = primary.withOpacity(0.7);
    primary800 = primary.withOpacity(0.8);
    primary900 = primary.withOpacity(0.9);
    primary950 = primary.withOpacity(0.95);
  }
  
  // Helper function to convert hex string to Color
  static Color hexToColor(String hexString) {
    try {
      final buffer = StringBuffer();
      if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
      buffer.write(hexString.replaceFirst('#', ''));
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (e) {
      debugPrint('Error parsing hex color: $hexString, error: $e');
      return const Color(0xFFEE456B); // Default color
    }
  }
}


class FoodAppColor {
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF1F1F5);
  static const Color black = Color(0xFF06161C);
  static const Color gray = Color(0xFF617986);
  static const Color lightGray = Color(0xFF979899);
  static const Color purple = Color(0xFF8322FF);
  static const Color carrotOrange = Color(0xFFFF8322);
  static const Color blueChalk = Color(0xFFF3E9FF);
  static const Color red = Color(0xFFFF2424);
  static const Color green = Color(0xFF1EDD31);
}

class GroceryAppColor {
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF1F1F5);
  static const Color black = Color(0xFF06161C);
  static const Color gray = Color(0xFF617986);
  static const Color lightGray = Color(0xFF979899);
  static const Color purple = Color(0xFF8322FF);
  static const Color carrotOrange = Color(0xFFFF8322);
  static const Color blueChalk = Color(0xFFF3E9FF);
  static const Color red = Color(0xFFFF2424);
  static const Color green = Color(0xFF1EDD31);
}

class PharmacyAppColor {
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF1F1F5);
  static const Color black = Color(0xFF06161C);
  static const Color gray = Color(0xFF617986);
  static const Color lightGray = Color(0xFF979899);
  static const Color purple = Color(0xFF8322FF);
  static const Color carrotOrange = Color(0xFFFF8322);
  static const Color blueChalk = Color(0xFFF3E9FF);
  static const Color red = Color(0xFFFF2424);
  static const Color green = Color(0xFF1EDD31);
}

class AppColor {
  final Color primaryColor;
  final Color accentColor;
  final Color secondaryColor;
  final Color light;
  final Color dark;
  final Color buttonColor;
  final Color bodyTextColor;
  final Color bodyTextSmallColor;
  final Color headingColor;
  final Color hintTextColor;
  final Color errorColor;
  AppColor({
    required this.primaryColor,
    required this.accentColor,
    required this.secondaryColor,
    required this.light,
    required this.dark,
    required this.buttonColor,
    required this.bodyTextColor,
    required this.bodyTextSmallColor,
    required this.headingColor,
    required this.hintTextColor,
    required this.errorColor,
  });
}

class AppColorManager {
  static AppColor getColorClass({required String serviceName}) {
    switch (serviceName.toLowerCase()) {
      case 'ecommerce':
        return AppColor(
          primaryColor: EcommerceAppColor.primary,
          accentColor: EcommerceAppColor.offWhite,
          secondaryColor: EcommerceAppColor.carrotOrange,
          light: EcommerceAppColor.white,
          dark: EcommerceAppColor.black,
          buttonColor: EcommerceAppColor.primary,
          bodyTextColor: EcommerceAppColor.black,
          bodyTextSmallColor: EcommerceAppColor.gray,
          headingColor: EcommerceAppColor.black,
          hintTextColor: EcommerceAppColor.lightGray,
          errorColor: EcommerceAppColor.red,
        );
      case 'food':
        return AppColor(
            primaryColor: FoodAppColor.purple,
            accentColor: FoodAppColor.offWhite,
            secondaryColor: FoodAppColor.carrotOrange,
            light: FoodAppColor.white,
            dark: FoodAppColor.black,
            buttonColor: FoodAppColor.purple,
            bodyTextColor: FoodAppColor.black,
            bodyTextSmallColor: FoodAppColor.gray,
            headingColor: FoodAppColor.black,
            hintTextColor: FoodAppColor.lightGray,
            errorColor: FoodAppColor.red);
      case 'grocery':
        return AppColor(
            primaryColor: GroceryAppColor.purple,
            accentColor: GroceryAppColor.offWhite,
            light: GroceryAppColor.white,
            dark: GroceryAppColor.black,
            secondaryColor: GroceryAppColor.carrotOrange,
            buttonColor: GroceryAppColor.purple,
            bodyTextColor: GroceryAppColor.black,
            bodyTextSmallColor: GroceryAppColor.gray,
            headingColor: GroceryAppColor.black,
            hintTextColor: GroceryAppColor.lightGray,
            errorColor: GroceryAppColor.red);

      case 'pharmacy':
        return AppColor(
          primaryColor: PharmacyAppColor.purple,
          accentColor: PharmacyAppColor.offWhite,
          secondaryColor: PharmacyAppColor.carrotOrange,
          light: PharmacyAppColor.white,
          dark: PharmacyAppColor.black,
          buttonColor: PharmacyAppColor.purple,
          bodyTextColor: PharmacyAppColor.black,
          bodyTextSmallColor: PharmacyAppColor.gray,
          headingColor: PharmacyAppColor.black,
          hintTextColor: PharmacyAppColor.lightGray,
          errorColor: PharmacyAppColor.red,
        );
      default:
        return AppColor(
          primaryColor: EcommerceAppColor.primary,
          accentColor: EcommerceAppColor.offWhite,
          secondaryColor: EcommerceAppColor.carrotOrange,
          light: EcommerceAppColor.white,
          dark: EcommerceAppColor.black,
          buttonColor: EcommerceAppColor.primary,
          bodyTextColor: EcommerceAppColor.black,
          bodyTextSmallColor: EcommerceAppColor.gray,
          headingColor: EcommerceAppColor.black,
          hintTextColor: EcommerceAppColor.lightGray,
          errorColor: EcommerceAppColor.red,
        );
    }
  }
}
