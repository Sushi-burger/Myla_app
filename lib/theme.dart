import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

const Color white = Colors.white;
const Color darkGreyClr = Color(0xFF212020);
Color darkHeaderClr = Color(0xFF424242);
const Color greyClr = Color(0xFFEEEEEE);
class Themes {
  static final light = ThemeData(
      canvasColor: white,
      primaryColor: white,
      brightness: Brightness.light,
  );
  static final dark = ThemeData(
      canvasColor: darkGreyClr,
      primaryColor: darkGreyClr,
      brightness: Brightness.dark
  );
}
TextStyle get subHeadingStyle {
  return GoogleFonts.lato(
      textStyle: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Get.isDarkMode? Colors.grey[400]: Colors.grey
      )
  );
}
TextStyle get headingStyle {
  return GoogleFonts.lato(
      textStyle: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Get.isDarkMode? Colors.white: Colors.black
      )
  );
}
TextStyle get titleStyle {
  return GoogleFonts.lato(
      textStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Get.isDarkMode ? Colors.white : Colors.black
      )
  );
}
TextStyle get subTitleStyle {
  return GoogleFonts.lato(
      textStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Get.isDarkMode ? Colors.grey[100] : Colors.grey[600]
      )
  );
}