import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Bloc/SignIn/sign_in_bloc.dart';
import 'package:schoolotg_parent/Bloc/SignIn/sign_in_event.dart';
import 'package:schoolotg_parent/Bloc/SignIn/sign_in_state.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/landing_page.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/forgotPassword_page.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/login_help.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/signup_page.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/images.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool ispassShowing = true;

  @override
  void initState() {
    super.initState();
  }

  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
        resizeToAvoidBottomInset: true,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/loginscreen.png',
                fit: BoxFit.cover,
              ),
            ),
            BlocListener<SignInBloc, SignInState>(
              listener: (context, state) {
                if (state is SignInSuccessState) {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => LandingScreen()));
                } else if (state is SignInFailureState) {
                  showCustomDialog(context, state.errorMessage, "error", () {
                    Navigator.pop(context);
                  }, true);
                }
              },
              child: Container(
                width: width,
                child: Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                            alignment: Alignment.center,
                            width: width * 0.85,
                            margin: const EdgeInsets.only(top: 60.0),
                            child: Column(
                              children: [
                                Container(
                                  alignment: Alignment.center,
                                  width: width * 0.40,
                                  margin: const EdgeInsets.fromLTRB(
                                      0.0, 30.0, 0.0, 30.0),
                                  child: Image.asset(
                                    Images.logo,
                                  ),
                                ),
                                SizedBox(
                                  height: 50,
                                ),
                                Stack(
                                  children: [
                                    Image.asset(
                                      Images.phone,
                                      width: 300,
                                      height: 52,
                                      fit: BoxFit.contain,
                                    ),
                                    Positioned(
                                      bottom: 14,
                                      right: 0,
                                      left: 55,
                                      top: 14,
                                      child: TextFormField(
                                        controller: mobileController,
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white,
                                          hintText: 'phone_number'.tr,
                                          hintStyle: TextStyle(
                                              color: CustomColors.gray),
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 55, vertical: 5),
                                          border: OutlineInputBorder(
                                            borderSide: BorderSide.none,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                        ),
                                        keyboardType: TextInputType.phone,
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                          new LengthLimitingTextInputFormatter(
                                              10)
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                Stack(
                                  children: [
                                    Image.asset(
                                      Images.password,
                                      width: 300,
                                      height: 52,
                                      fit: BoxFit.contain,
                                    ),
                                    Positioned(
                                      right: 0,
                                      left: 55,
                                      child: TextFormField(
                                        controller: passwordController,
                                        textAlignVertical:
                                            TextAlignVertical.top,
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white,
                                          hintText: 'passwordHint'.tr,
                                          hintStyle: TextStyle(
                                            color: CustomColors.gray,
                                          ),
                                          contentPadding:
                                              EdgeInsets.only(left: 55),
                                          border: OutlineInputBorder(
                                            borderSide: BorderSide.none,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          suffix: TextButton(
                                              onPressed: () {
                                                setState(() {
                                                  ispassShowing =
                                                      !ispassShowing;
                                                });
                                              },
                                              child: ispassShowing
                                                  ? Icon(
                                                      Icons.visibility_off,
                                                      color: CustomColors.gray,
                                                      size: 20,
                                                    )
                                                  : Icon(
                                                      Icons.visibility,
                                                      color: CustomColors.gray,
                                                      size: 20,
                                                    )),
                                        ),
                                        obscureText: ispassShowing,
                                        inputFormatters: [
                                          new LengthLimitingTextInputFormatter(
                                              40)
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    ontaplogin();
                                  },
                                  child: Text(
                                    'login'.tr,
                                    style: TextStyle(
                                        color: CustomColors.holiday,
                                        fontFamily: 'majalla',
                                        fontSize: 25,
                                        fontWeight: FontWeight.w400),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    elevation: 0,
                                    backgroundColor: CustomColors.white,
                                    padding: EdgeInsets.symmetric(
                                        vertical: 4, horizontal: 124),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    ForgotPasswordPage()));
                                      },
                                      child: Text(
                                        'forgotPass'.tr,
                                        style: TextStyle(
                                            color: CustomColors.graySignup,
                                            fontSize: 16,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 3,
                                    ),
                                    Image.asset(Images.help)
                                  ],
                                ),
                                SizedBox(
                                  height: 70,
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                LoginHelpPage()));
                                  },
                                  child: Text(
                                    'need_help'.tr,
                                    style: TextStyle(
                                        color: CustomColors.graySignup,
                                        fontSize: 16,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  SignUpPage()));
                                    },
                                    child: Text(
                                      'signup'.tr,
                                      style: TextStyle(
                                          color: CustomColors.white,
                                          fontFamily: 'majalla',
                                          fontSize: 25,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      elevation: 0,
                                      backgroundColor: CustomColors.darkOrange,
                                      padding: EdgeInsets.symmetric(
                                        vertical: 3,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 40.0),
                                  child: const Text(
                                    'V 1.0',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 20,
                                        color: CustomColors.darkblue,
                                        fontWeight: FontWeight.normal),
                                  ),
                                ),
                              ],
                            )),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ));
  }
  ontaplogin() {
    if (_formKey.currentState!.validate()) {
      if (mobileController.text.trim().isEmpty) {
        displaysnackbar("Please enter your mobile number".tr,context);
      } else if (passwordController.text.trim().isEmpty) {
        displaysnackbar("Please enter your password".tr,context);
      } else if (!RegExp(r'^\d{10}').hasMatch(mobileController.text)) {
        displaysnackbar("Please enter valid mobile number".tr,context);
      } else {
        final signInBloc = BlocProvider.of<SignInBloc>(context);
        signInBloc.add(SignInButtonEvent(
            username: mobileController.text.trim(),
            password: passwordController.text.trim(),
            rememberMe: true));
      }
    }
  }
}
