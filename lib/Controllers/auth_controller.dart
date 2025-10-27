import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../Views/bottom_bar.dart';
import '../Views/verifyEmail_page.dart';

class AuthController extends GetxController{
  //AuthController.instance
  static final AuthController instance = Get.find();

  // final multiFactorSession = await user.multiFactor.getSession();
  //email, password, name...
  FirebaseAuth auth = FirebaseAuth.instance;
  final isLoadingSignOut = false.obs;
  final isLoadingResend = false.obs;

  String? email;
  Timer? timer;
  var multifactor;

  RegExp strongPassword =
  RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');

  @override


  void checkEmailVerified() async {
    print("In check email verified");
    await auth.currentUser!.reload();
    print(auth.currentUser!.emailVerified);
    if(auth.currentUser!.emailVerified == true) {
      Get.to(BottomBar());
    }
    else {
      Get.snackbar("About Verification", "Verification Message",
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.BOTTOM,
          titleText: const Text(
            "Enter valid password",
            style: TextStyle(
                color: Colors.white
            ),
          ),
          messageText: const Text(
            "Email has not been verified",
            style: TextStyle(
                color: Colors.white
            ),
          )
      );
    }
  }

  void register(String email, password) async{
    try{
      if(strongPassword.hasMatch(password)) {
        await auth.createUserWithEmailAndPassword(email: email, password: password);
        resendVerification();
        Get.to(()=>VerifyEmailPage());
      }
      else {
        Get.snackbar("About User", "User Message",
            backgroundColor: Colors.redAccent,
            snackPosition: SnackPosition.BOTTOM,
            titleText: const Text(
              "Enter valid password",
              style: TextStyle(
                  color: Colors.white
              ),
            ),
            messageText: const Text(
                "Password must have: Minimum 1 Upper case, 1 lowercase, 1 Numeric Number, 1 Special Character, and be 8 characters long",
              style: TextStyle(
                  color: Colors.white
              ),
            )
        );
      }
    } catch(e){
      Get.snackbar("About User", "User Message",
      backgroundColor: Colors.redAccent,
      snackPosition: SnackPosition.BOTTOM,
        titleText: const Text(
          "Account creation failed",
          style: TextStyle(
            color: Colors.white
          ),
        ),
        messageText: Text(
          e.toString(),
          style: const TextStyle(
              color: Colors.white
          ),
        )
      );
    }
  }

  void login(String email, password) async{
    try{
      await auth.signInWithEmailAndPassword(email: email, password: password);
      if(auth.currentUser!.emailVerified == false) {
        resendVerification();
        Get.to(() => VerifyEmailPage());
      }
      else {
        Get.to(() => BottomBar());
      }
    } catch(e){
      Get.snackbar("About Login", "Login Message",
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.BOTTOM,
          titleText: const Text(
            "Login failed",
            style: TextStyle(
                color: Colors.white
            ),
          ),
          messageText: Text(
            e.toString(),
            style: const TextStyle(
                color: Colors.white
            ),
          )
      );
    }
  }
  void resetPassword(String email) async{
    try{
      await auth.sendPasswordResetEmail(email: email);
      print("Sent password reset");
    } catch(e){
      Get.snackbar("About Password", "Password Message",
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.BOTTOM,
          titleText: const Text(
            "Password Recovery failed",
            style: TextStyle(
                color: Colors.white
            ),
          ),
          messageText: Text(
            e.toString(),
            style: const TextStyle(
                color: Colors.white
            ),
          )
      );
    }
  }

  Future<void> resendVerification() async {
    isLoadingResend.value = true;
    try {
      await auth.currentUser!.sendEmailVerification();
      Get.snackbar("About Verification", "Verification Message",
          backgroundColor: Color(
              0xFF4A86A1),
          snackPosition: SnackPosition.BOTTOM,
          titleText: const Text(
            "Email Verification",
            style: TextStyle(
                color: Colors.white
            ),
          ),
          messageText: const Text(
            "Verification has been sent",
            style: TextStyle(
                color: Colors.white
            ),
          )
      );
    } on FirebaseAuthException catch (error) {
      switch (error.code) {
        case 'too-many-requests':
          Get.snackbar("About Verification", "Verification Message",
              backgroundColor: Colors.redAccent,
              snackPosition: SnackPosition.BOTTOM,
              titleText: const Text(
                "Email Verification",
                style: TextStyle(
                    color: Colors.white
                ),
              ),
              messageText: const Text(
                "Too many requests",
                style: TextStyle(
                    color: Colors.white
                ),
              )
          );
          break;
        default:
          Get.snackbar("About Verification", "Verification Message",
              backgroundColor: Colors.redAccent,
              snackPosition: SnackPosition.BOTTOM,
              titleText: const Text(
                "Email Verification",
                style: TextStyle(
                    color: Colors.white
                ),
              ),
              messageText: const Text(
              "Error sending email verification",
                style: TextStyle(
                    color: Colors.white
                ),
              )
          );
      }
    } catch (error) {
      Get.snackbar("About Verification", "Verification Message",
          backgroundColor: Colors.redAccent,
          snackPosition: SnackPosition.BOTTOM,
          titleText: const Text(
            "Email Verification",
            style: TextStyle(
                color: Colors.white
            ),
          ),
          messageText: const Text(
            "Error sending email verification",
            style: TextStyle(
                color: Colors.white
            ),
          )
      );
    }

    isLoadingResend.value = false;
  }

  void logOut() async{
    print("Before log out");
    if (auth.currentUser == null) {
      print("user is null");
    }
    else {
      print("user is not null");
      await auth.signOut();
    }
  }

  @override
  void onClose() {
    super.onClose();

    timer?.cancel();
  }
}