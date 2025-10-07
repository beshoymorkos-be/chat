import 'package:flutter/material.dart';

class AppTheme{
  static const Color primary=Color(0xFF3598DB);
  static const Color white=Color(0xFFFFFFFF);
  static const Color blueD=Color(0xFF06004F);
  static const Color lightGrey=Color(0xFFF8F8F8);


  static ThemeData themelight =ThemeData(
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      titleTextStyle: TextStyle(
        fontSize: 20,fontWeight: FontWeight.bold,
        color: white,
      ),
      centerTitle: true,
      color: primary
    ),
    textTheme: TextTheme(
      displaySmall: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 14,
        color: white
      )
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primary,
      shape: CircleBorder()
    )
  );


}