import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:myla_updated/Controllers/auth_controller.dart';
import '../theme.dart';
import '../widgets/changeTheme_button.dart';
import '../widgets/custom_button.dart';

class VerifyEmailPage extends StatefulWidget {

  VerifyEmailPage({Key? key}) : super(key: key);

  @override
  State<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends State<VerifyEmailPage> {
  @override
  final authController = AuthController();

  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: _appBar(),
        backgroundColor: context.theme.canvasColor,
        body: SafeArea(
            child: Container(
                margin: EdgeInsets.only(left: w * 0.05, right: w * 0.05),
                width: w,
                child: Column(
                    children: [
                    SizedBox(height: h * .1),
                Text("Email Verification", textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Get.isDarkMode ? Colors.grey[200] : Colors.black,
                      fontSize: h * 0.055,
                      fontWeight: FontWeight.bold,
                  ),),
                SizedBox(height: h * 0.05),
                Text(authController.auth.currentUser!.email!, textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: h * 0.0235,
                        color: Get.isDarkMode ? Colors.grey[400] : Colors
                            .grey[600]
                    )),
                SizedBox(height: h * 0.1),
                GestureDetector(
                  onTap: () {
                    authController.checkEmailVerified();
                  },
                  child: Container(
                    width: 300,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color(
                        0xFF4A86A1)
                    ),
                    child: Center(
                      child: Text(
                        "Log in",
                        style: TextStyle(
                          color: Colors.grey[200],
                          fontWeight: FontWeight.w600,
                          fontSize: 18
                        )
                      ),
                    )
                  ),
                ),
                SizedBox(height: h * 0.025),
                GestureDetector(
                  onTap: () {
                    authController.resendVerification();
                  },
                  child: Container(
                     width: 300,
                     height: 40,
                     decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(10),
                         color: Color(0xFF4A86A1)
                     ),
                     child: Center(
                        child: Text(
                           "Resend Verification",
                            style: TextStyle(
                               color: Colors.grey[200],
                               fontWeight: FontWeight.w600,
                               fontSize: 18
                             )
                        ),
                     )
                  ),
                ),
              ],
            ),
          ),
        ),
    );
  }

  _appBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: context.theme.canvasColor,
      leading: ChangeThemeButtonWidget(),
    );
  }

}

