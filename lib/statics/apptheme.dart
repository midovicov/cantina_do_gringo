import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Apptheme {
  static const Color primaryColor = Color(0xFF3A6EA5);
  static const Color secondaryColor = Color(0xFF1C3144);
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color textColor = Colors.black87;

  // الثيم الأساسي (فاتح)
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: backgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(fontSize: 10.sp, color: textColor),
      bodyMedium: TextStyle(fontSize: 8.sp, color: textColor),
      titleLarge: TextStyle(
        fontSize: 12.sp,
        fontWeight: FontWeight.bold,
        color: textColor,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.r)),
        ),
      ),
    ),
  );
}
