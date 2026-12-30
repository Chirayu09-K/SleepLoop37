import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color backgroundColor = Colors.white;
  static const Color primaryColor = Color(0xFF0F172A);
  static const Color textPrimaryColor = Color(0xFF1F2937);
  static const Color textLabelColor = Color(0xFF374151);
  static const Color textSecondaryColor = Color(0xFF6B7280);
  static const Color textMutedColor = Color(0xFF4B5563);
  static const Color iconBackgroundColor = Color(0xFFF1F5F9);
  static const Color hintColor = Color(0xFFBDBDBD);
  static const Color fieldBorderColor = Color(0xFFE0E0E0);
  static const Color successColor = Color(0xFF10B981);
  static const Color errorColor = Color(0xFFDC2626);

  static const BorderRadius standardBorderRadius =
      BorderRadius.all(Radius.circular(12));

  static const TextStyle appTitleStyle = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: textPrimaryColor,
    letterSpacing: 0.5,
  );

  static const TextStyle onboardingTitleStyle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: textPrimaryColor,
  );

  static const TextStyle loginAppTitleStyle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: textPrimaryColor,
  );

  static const TextStyle sectionTitleStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: textPrimaryColor,
  );

  static const TextStyle registerTitleStyle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: textPrimaryColor,
  );

  static const TextStyle bodyStyle = TextStyle(
    fontSize: 14,
    color: textSecondaryColor,
  );

  static const TextStyle onboardingBodyStyle = TextStyle(
    fontSize: 15,
    color: textSecondaryColor,
    height: 1.4,
  );

  static const TextStyle fieldLabelStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: textLabelColor,
  );

  static const TextStyle mutedBodyStyle = TextStyle(
    fontSize: 14,
    color: textMutedColor,
  );

  static const TextStyle featureTitleStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: textPrimaryColor,
  );

  static const TextStyle featureDescriptionStyle = TextStyle(
    fontSize: 13,
    color: textSecondaryColor,
  );

  static const TextStyle buttonTextStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle linkStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  static const TextStyle appBarTitleStyle = TextStyle(
    color: textPrimaryColor,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle dashboardBodyStyle = TextStyle(
    fontSize: 18,
    color: Colors.grey,
  );

  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    primaryColor: primaryColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: textPrimaryColor,
      elevation: 0,
      titleTextStyle: appBarTitleStyle,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: standardBorderRadius,
        ),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      hintStyle: TextStyle(color: hintColor),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: standardBorderRadius,
        borderSide: BorderSide(color: fieldBorderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: standardBorderRadius,
        borderSide: BorderSide(
          color: primaryColor,
          width: 1.5,
        ),
      ),
    ),
    textTheme: const TextTheme(
      bodyMedium: bodyStyle,
      labelLarge: buttonTextStyle,
      titleLarge: sectionTitleStyle,
    ),
  );
}
