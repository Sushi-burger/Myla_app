import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:myla_updated/Controllers/auth_controller.dart';
import 'package:myla_updated/widgets/custom_button.dart';
import '../theme.dart';
import '../widgets/changeTheme_button.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  bool obscurePass = true;
  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: _appBar(),
      backgroundColor: context.theme.canvasColor,
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              SizedBox(height: h*0.05,),
              Container(
                margin: EdgeInsets.only(left: w*0.05, right: w*0.05),
                width: w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(
                      "Hello",
                      style: TextStyle(
                        color: Get.isDarkMode?Colors.grey[200]:Colors.black,
                        fontSize: h*0.07,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    Text(
                      "Sign into your account",
                      style: TextStyle(
                          fontSize: h*0.0235,
                          color: Get.isDarkMode? Colors.grey[400]:Colors.grey[600]
                      )
                    ),
                    SizedBox(height: h*0.06,),
                    Container(
                      height: h*0.0658,
                      margin: EdgeInsets.only(top:h*0.008),
                      padding: EdgeInsets.only(left:w*0.025),
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: Colors.grey,
                              width: 1.5
                          ),
                          borderRadius: BorderRadius.circular(12)
                      ),
                      child: Row(
                        children: [
                          Expanded(
                              child:TextFormField(
                                  obscureText: false,
                                  enableSuggestions: false,
                                  autocorrect: false,
                                  cursorColor: Get.isDarkMode? Colors.grey[100]:Colors.grey[700],
                                  controller: emailController,
                                  style: subTitleStyle,
                                  decoration: InputDecoration(
                                    hintText: "Email",
                                    hintStyle: subTitleStyle,
                                    prefixIcon: Icon(Icons.mail, color: Color(
                                        0xFF4A86A1)),
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color:context.theme.canvasColor,
                                            width: 0
                                        )
                                    ),
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color:context.theme.canvasColor,
                                            width: 0
                                        )
                                    ),
                                  )
                              )
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: h*0.024,),
                    Container(
                      height: h*0.0658,
                      margin: EdgeInsets.only(top:h*0.008),
                      padding: EdgeInsets.only(left:w*0.025),
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: Colors.grey,
                              width: 1.5
                          ),
                          borderRadius: BorderRadius.circular(12)
                      ),
                      child: Row(
                        children: [
                          Expanded(
                              child:TextFormField(
                                  obscureText: obscurePass,
                                  enableSuggestions: false,
                                  autocorrect: false,
                                  cursorColor: Get.isDarkMode? Colors.grey[100]:Colors.grey[700],
                                  controller: passwordController,
                                  style: subTitleStyle,
                                  decoration: InputDecoration(
                                    hintText: "Password",
                                    hintStyle: subTitleStyle,
                                    prefixIcon: IconButton(onPressed: () {
                                      setState(() {
                                        obscurePass = !obscurePass;

                                      });}
                                      , icon: obscurePass? Icon(Icons.password, color: Color(
                                        0xFF4A86A1)) : Icon(Icons.remove_red_eye_outlined, color: Color(
                                        0xFF4A86A1)),),
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color:context.theme.canvasColor,
                                            width: 0
                                        )
                                    ),
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color:context.theme.canvasColor,
                                            width: 0
                                        )
                                    ),
                                  )
                              )
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: h*0.024,),
                    Row(
                      children: [
                        Expanded(
                          child: Container(),),
                        GestureDetector(
                          onTap: (){
                            AuthController.instance.resetPassword(emailController.text.trim());
                            print("Sent message");
                          },
                          child: Text(
                              "Forgot your Password?",
                              style: TextStyle(
                                  fontSize: h*0.0235,
                                  color: Get.isDarkMode?Colors.grey[400]:Colors.grey[600]
                              )
                          ),
                        ),
                      ],
                    )

                  ],
                )
              ),
              SizedBox(height: h*0.05,),
              Row(
                children: [
                  Expanded(child: Container(),),
                  CustomButton(label: "Sign In", onTap: () {
                    AuthController.instance.login(emailController.text.trim(), passwordController.text.trim());
                  }),
                  SizedBox(width: w*0.05,)
                ],
              ),
              SizedBox(height: w*0.15),
              RichText(text: TextSpan(
                text: "Don\'t have an account? ",
                style: TextStyle(
                  color: Get.isDarkMode?Colors.grey[400]:Colors.grey[600],
                  fontSize: h*0.0235
                ),
                children: [
                  TextSpan(
                  text: "Create",
                  style: TextStyle(
                      color: Get.isDarkMode?Colors.grey[200]:Colors.black,
                    fontSize: h*0.0235,
                    fontWeight: FontWeight.bold
                  ),
                    recognizer: TapGestureRecognizer()..onTap=()=>Get.to(()=>SignUpPage())
                  )
                ]
              ),
              )
            ],
          ),
        )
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
