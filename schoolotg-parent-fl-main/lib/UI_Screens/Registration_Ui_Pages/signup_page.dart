import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Bloc/Signup/sign_up_bloc.dart';
import 'package:schoolotg_parent/Bloc/Signup/sign_up_event.dart';
import 'package:schoolotg_parent/Bloc/Signup/sign_up_state.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/otp_page.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/images.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({Key? key}) : super(key: key);

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: 30,
            color: Colors.white,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('log_me_in_as'.tr),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              GestureDetector(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => SignUpPage2()));
                },
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        Images.parent_role,
                        width: 160,
                        height: 160,
                      ),
                      Text(
                        'parent'.tr,
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w300),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 40,
              ),
              GestureDetector(
                onTap: () {},
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Image.asset(
                        Images.guest_role,
                        width: 160,
                        height: 160,
                      ),
                      Text(
                        'guest'.tr,
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w300),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SignUpPage2 extends StatefulWidget {
  const SignUpPage2({super.key});

  @override
  State<SignUpPage2> createState() => _SignUpPage2State();
}

class _SignUpPage2State extends State<SignUpPage2> {
  bool _isShowing = true;
  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _mobileController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: 30,
            color: Colors.white,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('register'.tr),
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(16.0),
          width: 350,
          height: 550,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      'title_reg'.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: CustomColors.colorPrimary,
                        fontFamily: 'majalla',
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16.0),
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        labelText: 'name_sign'.tr,
                        labelStyle: TextStyle(
                          color: CustomColors.lightGray,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      keyboardType: TextInputType.text,
                      inputFormatters: [
                        new LengthLimitingTextInputFormatter(40)
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your name".tr;
                        } else if (!RegExp(r'^[a-zA-Z\s]{2,}$')
                            .hasMatch(_nameController.text.trim())) {
                          return "Please enter valid name".tr;
                        }
                      },
                    ),
                    SizedBox(height: 16.0),
                    TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                          labelText: 'mail'.tr,
                          labelStyle: TextStyle(
                              color: CustomColors.lightGray,
                              fontWeight: FontWeight.bold)),
                      keyboardType: TextInputType.emailAddress,
                      inputFormatters: [
                        new LengthLimitingTextInputFormatter(40)
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your email id".tr;
                        } else if (!RegExp(
                                r'^([a-zA-Z]+\w+\.?\w+)@{1}([a-zA-Z]+)\.{1}([a-zA-Z]{2,})$')
                            .hasMatch(_emailController.text.trim())) {
                          return "Please enter a valid email".tr;
                        }
                      },
                    ),
                    SizedBox(height: 16.0),
                    TextFormField(
                      controller: _mobileController,
                      decoration: InputDecoration(
                        labelText: 'mobile_sign'.tr,
                        labelStyle: TextStyle(
                            color: CustomColors.lightGray,
                            fontWeight: FontWeight.bold),
                      ),
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        new LengthLimitingTextInputFormatter(10)
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your mobile number".tr;
                        } else if (!RegExp(r'^\d{10}')
                            .hasMatch(_mobileController.text.trim())) {
                          return "Please enter valid mobile number".tr;
                        }
                      },
                    ),
                    SizedBox(height: 16.0),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _isShowing,
                      decoration: InputDecoration(
                        labelText: 'password_sign'.tr,
                        errorMaxLines: 5,
                        labelStyle: TextStyle(
                            color: CustomColors.lightGray,
                            fontWeight: FontWeight.bold),
                        suffixIcon: IconButton(
                          icon: Icon(
                              _isShowing
                                  ? Icons.visibility_rounded
                                  : Icons.visibility_off_rounded,
                              color: CustomColors.gray),
                          onPressed: () {
                            setState(() {
                              _isShowing = !_isShowing;
                            });
                          },
                        ),
                      ),
                      inputFormatters: [
                        new LengthLimitingTextInputFormatter(40)
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter your password".tr;
                        } else if (!RegExp(
                                r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z\d])[A-Za-z\d\S]{8,}$")
                            .hasMatch(_passwordController.text.trim())) {
                          return "Password must be of atleast 8 characters and should contain atleast one uppercase letter,one lowercase letter, one number and one special character"
                              .tr;
                        }
                      },
                    ),
                    SizedBox(height: 24.0),
                    BlocConsumer<AuthenticationBloc, AuthenticationState>(
                      listener: (context, state) {
                        if (state is AuthenticationSuccessState) {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => OTPPage(
                                        name: _nameController.text,
                                        mobile: _mobileController.text,
                                        email: _emailController.text,
                                        password: _passwordController.text,
                                      )));
                        } else if (state is AuthenticationFailureState) {
                          showCustomDialog(context, state.errorMessage, "error",
                              () {
                            Navigator.pop(context);
                          }, true);
                        }
                      },
                      builder: (context, state) {
                        return SizedBox(
                          height: 50,
                          width: 100,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                BlocProvider.of<AuthenticationBloc>(context)
                                    .add(
                                  SignUpInitiatedUser(
                                      true, _mobileController.text),
                                );
                              }
                            },
                            child: Text(
                              'save'.tr,
                              style:
                                  TextStyle(fontSize: 20, color: Colors.white),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
