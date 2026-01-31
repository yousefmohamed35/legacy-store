import 'package:flutter/material.dart';


@immutable
class AppColors {
  const AppColors._();



  // BRAND COLORS
  static const Color primaryColor = Color(0xffD59A5A);
  static const Color primaryLight = Color(0xffF0D3AE);
  static const Color primaryDark = Color(0xffB37A3F);

  static const Color secondaryColor = Color(0xff1C171C); // Gold Accent
  static const Color secondaryLight = Color(0xff3A343A);
  static const Color secondaryDark = Color(0xff0E0B0E);

  // BACKGROUNDS
  static const Color background = Color(0xffFFFFFF);
  static const Color surface = Color(0xffFAF9F7);
  static const Color scaffoldBackgroundColor = Color(0xffFFFFFF);
  static const Color cardBG = Color(0xffF3F1EE);

  // TEXT COLORS
  static const Color mainText = Color(0xff1C171C);
  static const Color secondText = Color(0xff6E6A66);
  static const Color textGray = Color(0xff9A958F);

  // BORDERS
  static const Color borderGrey = Color(0xffE2DED9);

  // FEEDBACK
  static const Color error = Color(0xffC44343);
  static const Color lightError = Color(0xffF8EAEA);
  static const Color successColor = Color(0xff2E8B57);
  static const Color warningColor = Color(0xffE09B4F);

  // INPUTS
  static const Color textFieldFilledColor = Color(0xffF5F3EF);

  // ON COLORS
  static const Color onPrimary = Colors.white;
  static const Color onSecondary = Color(0xff1C171C);
  static const Color onSurface = Color(0xff1C171C);
  static const Color onError = Colors.white;
  static const Color onBackground = Color(0xff1C171C);
}


const lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppColors.primaryColor,
  onPrimary: AppColors.onPrimary,
  secondary: AppColors.secondaryColor,
  onSecondary: AppColors.onSecondary,
  error: AppColors.error,
  onError: AppColors.onError,
  background: AppColors.background,
  onBackground: AppColors.onBackground,
  surface: AppColors.surface,
  onSurface: AppColors.onSurface,
);

class GradientsList {
  static final List<LinearGradient> gradients = [
    // Purple / Indigo
    LinearGradient(colors: [Color(0xff6E5AA7), Color(0xff9B8AE6)]),
    LinearGradient(colors: [Color(0xff5B5FC7), Color(0xff8B8FFF)]),

    // Blue / Cyan
    LinearGradient(colors: [Color(0xff1BB3C7), Color(0xff3EDFD7)]),
    LinearGradient(colors: [Color(0xff2563EB), Color(0xff60A5FA)]),
    LinearGradient(colors: [Color(0xff0EA5E9), Color(0xff38BDF8)]),

    // Green
    LinearGradient(colors: [Color(0xff10B981), Color(0xff34D399)]),
    LinearGradient(colors: [Color(0xff22C55E), Color(0xff86EFAC)]),
    LinearGradient(colors: [Color(0xff4ADE80), Color(0xff16A34A)]),

    // Orange / Yellow
    LinearGradient(colors: [Color(0xffF59E0B), Color(0xffFBBF24)]),
    LinearGradient(colors: [Color(0xffFB923C), Color(0xffFDBA74)]),
    LinearGradient(colors: [Color(0xffF97316), Color(0xffFED7AA)]),

    // Red / Pink
    LinearGradient(colors: [Color(0xffEF4444), Color(0xffF87171)]),
    LinearGradient(colors: [Color(0xffEC4899), Color(0xffF9A8D4)]),
    LinearGradient(colors: [Color(0xffF43F5E), Color(0xffFDA4AF)]),

    // Dark / Premium
    LinearGradient(colors: [Color(0xff111827), Color(0xff374151)]),
    LinearGradient(colors: [Color(0xff1F2937), Color(0xff4B5563)]),

    // Teal / Mint
    LinearGradient(colors: [Color(0xff14B8A6), Color(0xff5EEAD4)]),
    LinearGradient(colors: [Color(0xff2DD4BF), Color(0xff99F6E4)]),
  ];

  static LinearGradient random() {
    gradients.shuffle();
    return gradients.first;
  }
}
