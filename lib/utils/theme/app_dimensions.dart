import 'package:flutter/cupertino.dart';

class AppDimensions {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  static const double buttonHeight = 48.0;
  static const double borderRadius = 12.0;

  static const double fontSmall = 12.0;
  static const double fontNormal = 16.0;
  static const double fontLarge = 20.0;

  static const double fontRadius_4 = 4.0;
  static const double fontRadius_8 = 8.0;
  static const double fontRadius_10 = 10.0;

  static const double fontPadding_60 = 60.0;
  static const double fontPadding_50 = 50.0;
  static const double fontPadding_40 = 40.0;
  static const double fontPadding_20 = 20.0;

  static const double fontSize_50 = 50.0;
  static const double fontSize_14 = 14.0;
  static const double fontSize_16 = 16.0;
}

extension DimensionsExtension on BuildContext {
  double get paddingSmall => AppDimensions.paddingSmall;
  double get paddingMedium => AppDimensions.paddingMedium;
  double get paddingLarge => AppDimensions.paddingLarge;

  double get borderRadius => AppDimensions.borderRadius;
  double get buttonHeight => AppDimensions.buttonHeight;

  double get fontSmall => AppDimensions.fontSmall;
  double get fontNormal => AppDimensions.fontNormal;
  double get fontLarge => AppDimensions.fontLarge;

  double get fontRadius_4 => AppDimensions.fontRadius_4;
  double get fontRadius_8 => AppDimensions.fontRadius_8;
  double get fontRadius_10 => AppDimensions.fontRadius_10;

  double get padding_20 => AppDimensions.fontPadding_20;
  double get padding_40 => AppDimensions.fontPadding_40;
  double get padding_50 => AppDimensions.fontPadding_50;
  double get padding_60 => AppDimensions.fontPadding_60;

  double get fontSize_50 => AppDimensions.fontSize_50;
  double get fontSize_14 => AppDimensions.fontSize_14;
  double get fontSize_16 => AppDimensions.fontSize_16;
}