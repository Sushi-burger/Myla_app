import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/theme_services.dart';

class ChangeThemeButtonWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap:() {
        ThemeService().switchTheme();
        print("Tapped");
      },
      child: Icon(Get.isDarkMode ? Icons.wb_sunny_outlined : Icons.nightlight_outlined,
          size: 22,
          color: Get.isDarkMode ? Colors.grey[200]: Colors.black),
    );
  }
}