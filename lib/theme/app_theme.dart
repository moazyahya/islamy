import 'package:flutter/material.dart';
import 'package:islamy/theme/app_colors.dart';

class AppTheme {
  static ThemeData apptheme = ThemeData(
    primaryColor: AppColors.mainColor,
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(color: AppColors.goldColor),
      backgroundColor: AppColors.mainColor,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.goldColor,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
    scaffoldBackgroundColor: AppColors.mainColor,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.goldColor,
      type: BottomNavigationBarType.fixed,
      showSelectedLabels: true,
      showUnselectedLabels: false,
      selectedIconTheme: IconThemeData(color: Colors.black),
      unselectedIconTheme: IconThemeData(color: AppColors.mainColor),
      selectedLabelStyle: TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
      selectedItemColor: Colors.white,
    ),
  );
}
