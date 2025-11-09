
import 'package:flutter/material.dart';
import 'package:schoolotg_parent/Resource/colors.dart';

class CustomTheme {
  static ThemeData get lightTheme {
    return ThemeData(
            primaryColor: CustomColors.colorPrimary,
      colorScheme: ColorScheme.light(primary: CustomColors.colorPrimary),
      scaffoldBackgroundColor: CustomColors.white,
      buttonTheme: ButtonThemeData(
        buttonColor: CustomColors.colorPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18.0),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0, backgroundColor: Colors.amber,
          padding: EdgeInsets.all(10),
          textStyle: TextStyle(fontSize: 15, fontFamily: 'SEGOE', fontWeight: FontWeight.w500),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
      ),
      
      floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: CustomColors.yellow
        ),
        
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: CustomColors.colorPrimaryDark,
        actionsIconTheme: IconThemeData(size: 40),
        iconTheme: IconThemeData(color: CustomColors.white, size: 40),
        elevation: 0,
        
        titleTextStyle: TextStyle(color: CustomColors.white, fontWeight: FontWeight.bold, fontSize: 20),
      ),
      
      
      
    );
  }
}