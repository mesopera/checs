import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Colors.black;
  static const Color button = Colors.black;
  static const Color text = Colors.white;
  static const Color lightText = Colors.white;
  static const Color appRed = Color(0xFFbd2222);
  static const Color appGreen = Color(0xFF6fb04a);
  static const Color appHighlight = Color(0xFFF0A202);
  static const Color appGrey = Color(0xFF6E8387);
}

class AppSizes {
    static const double mainTitleSize = 84.0;
    static const double subtitle = 32.0;
    static const double pagetitle = 64.0;
    static const double button = 18.0;
    static const double body = 14.0;
}

class AppTextStyles {
  static const TextStyle mainTitle = TextStyle(
    fontFamily: 'Nothing',
    fontSize: AppSizes.mainTitleSize,
    color: AppColors.text,
  );

  static const TextStyle Title = TextStyle(
    fontFamily: 'VT323',
    fontSize: AppSizes.subtitle,
    color: AppColors.text,
  );

  static const TextStyle pageTitle = TextStyle(
    fontFamily: 'InstrumentSerif',
    fontSize: AppSizes.pagetitle,
    color: AppColors.text,
  );
}

class AppPaddings {
  static const double leftpadding = 48;
}