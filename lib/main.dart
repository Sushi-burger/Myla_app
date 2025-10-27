import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:myla_updated/Controllers/auth_controller.dart';
import 'package:myla_updated/services/theme_services.dart';
import 'package:myla_updated/theme.dart';
import 'Views/login_page.dart';
import 'package:get/get.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp().then((value) => Get.put(AuthController()));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Themes.light,
      darkTheme: Themes.dark,
      themeMode: ThemeService().theme,
      home: const LoginPage(),
    );
  }
}
