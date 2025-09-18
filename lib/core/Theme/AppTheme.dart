import 'package:flutter/material.dart';

import 'AppColors.dart';

abstract class AppTheme {
  static ThemeData DarkTheme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.black,
        secondary: AppColors.gold,
      ),
    scaffoldBackgroundColor: AppColors.black,
      fontFamily:'janna',
    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      shadowColor: Colors.transparent,
      backgroundColor: Colors.transparent,
      centerTitle: true,
      titleTextStyle: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: AppColors.gold),
      actionsIconTheme: IconThemeData(color: AppColors.gold),
      iconTheme: IconThemeData(color: AppColors.gold, )
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(
        color: AppColors.gold,
        fontWeight: FontWeight.bold,
        fontSize: 24,

      ),
      bodyMedium: TextStyle(
        color: AppColors.gold,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
      bodySmall: TextStyle(
        color: AppColors.gold,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
      titleLarge: TextStyle(
        color: AppColors.white,
        fontWeight: FontWeight.bold,
        fontSize: 36,
      ),
      titleMedium: TextStyle(
        color: AppColors.black,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      )
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.black,
    ),


  );
}