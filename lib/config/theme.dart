import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ready_ecommerce/config/app_color.dart';

AppColors colors(context) => Theme.of(context).extension<AppColors>()!;

ThemeData getAppTheme(
    {required BuildContext context, required bool isDarkTheme}) {
  AppColor appColor = AppColorManager.getColorClass(serviceName: 'serviceName');
  
  return ThemeData(
    useMaterial3: true,
    extensions: <ThemeExtension<AppColors>>[
      AppColors(
        primaryColor: ModernAppColors.primaryBlue,
        accentColor: ModernAppColors.promoBlue,
        secondaryColor: ModernAppColors.secondaryBlue,
        buttonColor: ModernAppColors.strongBlue,
        bodyTextColor: isDarkTheme ? ModernAppColors.surfaceLight : ModernAppColors.darkBlue,
        light: ModernAppColors.surfaceLight,
        dark: ModernAppColors.surfaceDark,
        bodyTextSmallColor: isDarkTheme ? ModernAppColors.neutral300 : ModernAppColors.neutral600,
        headingColor: isDarkTheme ? ModernAppColors.surfaceLight : ModernAppColors.darkBlue,
        hintTextColor: ModernAppColors.neutral500,
        errorColor: ModernAppColors.errorRed,
      ),
    ],
    fontFamily: 'Mulish',
    unselectedWidgetColor: ModernAppColors.neutral400,
    scaffoldBackgroundColor: isDarkTheme ? ModernAppColors.surfaceDark : ModernAppColors.surfaceLight,
    
    // Enhanced AppBar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: ModernAppColors.surfaceLight,
      titleTextStyle: TextStyle(
        color: ModernAppColors.darkBlue,
        fontSize: 18.sp,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.15,
      ),
      centerTitle: false,
      elevation: 0,
      scrolledUnderElevation: 2,
      shadowColor: ModernAppColors.neutral300,
      iconTheme: IconThemeData(
        color: ModernAppColors.darkBlue,
        size: 24.sp,
      ),
    ),
    
    // Enhanced Color Scheme
    colorScheme: ColorScheme(
      brightness: isDarkTheme ? Brightness.dark : Brightness.light,
      primary: ModernAppColors.primaryBlue,
      onPrimary: ModernAppColors.surfaceLight,
      secondary: ModernAppColors.secondaryBlue,
      onSecondary: ModernAppColors.surfaceLight,
      error: ModernAppColors.errorRed,
      onError: ModernAppColors.surfaceLight,
      surface: isDarkTheme ? ModernAppColors.surfaceDark : ModernAppColors.surfaceLight,
      onSurface: isDarkTheme ? ModernAppColors.surfaceLight : ModernAppColors.darkBlue,
      surfaceVariant: isDarkTheme ? ModernAppColors.surfaceDark : ModernAppColors.surfaceCard,
      outline: isDarkTheme ? ModernAppColors.borderDark : ModernAppColors.borderLight,
      outlineVariant: isDarkTheme ? ModernAppColors.neutral700 : ModernAppColors.neutral300,
    ),
    
    // Enhanced Card Theme with 16px rounded corners
    cardTheme: CardThemeData(
      elevation: isDarkTheme ? 2 : 1,
      shadowColor: isDarkTheme ? Colors.black : ModernAppColors.neutral300,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      color: isDarkTheme ? ModernAppColors.surfaceDark : ModernAppColors.surfaceCard,
      surfaceTintColor: isDarkTheme ? ModernAppColors.surfaceDark : ModernAppColors.surfaceCard,
    ),
    
    // Enhanced Elevated Button Theme with 16px rounded corners
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: isDarkTheme ? 2 : 1,
        shadowColor: isDarkTheme ? Colors.black : ModernAppColors.neutral300,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        backgroundColor: ModernAppColors.strongBlue,
        foregroundColor: ModernAppColors.surfaceLight,
      ),
    ),
    
    // Enhanced Outlined Button Theme with 16px rounded corners
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: isDarkTheme ? ModernAppColors.borderDark : ModernAppColors.borderLight,
          width: 1.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      ),
    ),
    
    // Enhanced Text Button Theme with 16px rounded corners
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      ),
    ),
    
    // Enhanced Input Decoration Theme with 16px rounded corners
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(
          color: isDarkTheme ? ModernAppColors.borderDark : ModernAppColors.borderLight,
    ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(
          color: isDarkTheme ? ModernAppColors.borderDark : ModernAppColors.borderLight,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.r),
        borderSide: BorderSide(
          color: ModernAppColors.strongBlue,
          width: 2,
        ),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
    ),
    
    // Enhanced Bottom Sheet Theme with 16px rounded corners
    bottomSheetTheme: BottomSheetThemeData(
      modalBarrierColor: isDarkTheme
          ? const Color(0xFF1e2420).withOpacity(0.8)
          : ModernAppColors.neutral300.withOpacity(0.8),
      backgroundColor: isDarkTheme ? ModernAppColors.surfaceDark : ModernAppColors.surfaceLight,
      modalBackgroundColor: isDarkTheme ? ModernAppColors.surfaceDark : ModernAppColors.surfaceLight,
      surfaceTintColor: isDarkTheme ? ModernAppColors.surfaceDark : ModernAppColors.surfaceLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
      ),
      elevation: 24,
      shadowColor: isDarkTheme ? Colors.black : ModernAppColors.neutral300,
    ),
    
    // Enhanced Divider Theme
    dividerTheme: DividerThemeData(
      color: isDarkTheme ? ModernAppColors.borderDark : ModernAppColors.borderLight,
      thickness: 1,
      space: 1,
    ),
    
    // Enhanced Chip Theme with 16px rounded corners
    chipTheme: ChipThemeData(
      backgroundColor: isDarkTheme ? ModernAppColors.neutral800 : ModernAppColors.neutral100,
      selectedColor: ModernAppColors.strongBlue.withOpacity(0.2),
      disabledColor: isDarkTheme ? ModernAppColors.neutral800 : ModernAppColors.neutral200,
      labelStyle: TextStyle(
        color: isDarkTheme ? ModernAppColors.surfaceLight : ModernAppColors.darkBlue,
        fontSize: 14.sp,
        fontWeight: FontWeight.w500,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      elevation: 0,
      pressElevation: 2,
    ),
  );
}
