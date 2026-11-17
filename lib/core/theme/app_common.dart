import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppCommon {
  AppCommon._();

  // ==================== Spacing ====================
  static const double space4 = 4.0;
  static const double space8 = 8.0;
  static const double space12 = 12.0;
  static const double space16 = 16.0;
  static const double space20 = 20.0;
  static const double space24 = 24.0;
  static const double space32 = 32.0;
  static const double space40 = 40.0;
  static const double space48 = 48.0;

  static const double radiusButton = 12.0;


  static const double radiusCard = 12.0;


  static const double radiusInput = 10.0;

 
  static const double radiusImage = 8.0;


  static const double radiusChip = 20.0;

 
  static const double radiusBottomSheet = 20.0;

  static const double buttonHeight = 52.0;
  static const double inputHeight = 52.0;
  static const double iconSize = 24.0;
  static const double iconSizeSmall = 20.0;
  static const double bottomNavHeight = 64.0;
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: Colors.black.withOpacity(0.3),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> get buttonShadow => [
        BoxShadow(
          color: AppColors.primary.withOpacity(0.3),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ];

  
  static BoxDecoration get primaryButtonDecoration => BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(radiusButton),
        boxShadow: buttonShadow,
      );

  static BoxDecoration get redButtonDecoration => BoxDecoration(
        color: AppColors.red,
        borderRadius: BorderRadius.circular(radiusButton),
      );

  static BoxDecoration get outlinedButtonDecoration => BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radiusButton),
        border: Border.all(color: AppColors.primary, width: 1.5),
      );

  static BoxDecoration get inputDecoration => BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(radiusInput),
        border: Border.all(color: AppColors.border),
      );

  static BoxDecoration get cardDecoration => BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(radiusCard),
      );

  
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(horizontal: 20);
  static const EdgeInsets cardPadding = EdgeInsets.all(16);
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(horizontal: 24, vertical: 14);
}
