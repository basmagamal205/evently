import 'package:evently/appstyles/appcolors.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme{
  static final TextTheme _lighttexttheme =TextTheme(
    titleLarge: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: AppColors.purple),
    labelMedium: TextStyle(fontSize: 16,fontWeight:FontWeight.w500,color: AppColors.black),
  );
  static final TextTheme _darktexttheme =TextTheme();


  static ThemeData lighttheme =ThemeData(
    textTheme: _lighttexttheme,
    primaryColor:AppColors.purple,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.purple,
        foregroundColor: Colors.white,    // Text/Icon color
        textStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius:BorderRadius.circular(16)
        ),


      )
    )
  );
  static ThemeData darktheme =ThemeData(
    textTheme: _darktexttheme,
  );


}