import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/forgotPassword_page.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/login_page.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  int userId = 0;
  bool _isShowing1 = true;
  bool _isShowing2 = true;
  bool _isShowing3 = true;
  final TextEditingController _currentPasswordcontroller =
      TextEditingController();
  final TextEditingController _newPasswordcontroller = TextEditingController();
  final TextEditingController _confPasswordcontroller = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  _loadUserInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = (prefs.getInt('userId') ?? 0);
  }

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 30, color: CustomColors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('change_pass'.tr),
      ),
      body: Container(
        margin: EdgeInsets.all(25),
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                TextFormField(
                  obscureText: _isShowing1,
                  controller: _currentPasswordcontroller,
                  decoration: InputDecoration(
                    labelText: 'curr_pass'.tr,
                    labelStyle: TextStyle(
                      fontSize: 15,
                      color: CustomColors.gray,
                      fontWeight: FontWeight.w500,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                          _isShowing1
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_rounded,
                          color: CustomColors.gray),
                      onPressed: () {
                        setState(() {
                          _isShowing1 = !_isShowing1;
                        });
                      },
                    ),
                  ),
                  inputFormatters: [new LengthLimitingTextInputFormatter(40)],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter current password".tr;
                    }
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  obscureText: _isShowing2,
                  controller: _newPasswordcontroller,
                  decoration: InputDecoration(
                      labelText: 'new_pass'.tr,
                      labelStyle: TextStyle(
                        fontSize: 15,
                        color: CustomColors.gray,
                        fontWeight: FontWeight.w500,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                            _isShowing2
                                ? Icons.visibility_rounded
                                : Icons.visibility_off_rounded,
                            color: CustomColors.gray),
                        onPressed: () {
                          setState(() {
                            _isShowing2 = !_isShowing2;
                          });
                        },
                      ),
                      errorMaxLines: 5),
                  inputFormatters: [new LengthLimitingTextInputFormatter(40)],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter new password".tr;
                    } else if (!RegExp(
                            r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z\d])[A-Za-z\d\S]{8,}$")
                        .hasMatch(_newPasswordcontroller.text.trim())) {
                      return "Password must be of atleast 8 characters and should contain atleast one uppercase letter,one lowercase letter, one number and one special character"
                          .tr;
                    }
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  obscureText: _isShowing3,
                  controller: _confPasswordcontroller,
                  decoration: InputDecoration(
                    labelText: 'retype_pass'.tr,
                    labelStyle: TextStyle(
                      fontSize: 15,
                      color: CustomColors.gray,
                      fontWeight: FontWeight.w500,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                          _isShowing3
                              ? Icons.visibility_rounded
                              : Icons.visibility_off_rounded,
                          color: CustomColors.gray),
                      onPressed: () {
                        setState(() {
                          _isShowing3 = !_isShowing3;
                        });
                      },
                    ),
                  ),
                  inputFormatters: [new LengthLimitingTextInputFormatter(40)],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please confirm new password again".tr;
                    } else if (_newPasswordcontroller.text !=
                        _confPasswordcontroller.text) {
                      return "Passwords not matched".tr;
                    }
                  },
                ),
                SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        changePassword();
                      },
                      style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 5.0)),
                      child: Text('save'.tr,
                          style: TextStyle(
                              color: CustomColors.white,
                              fontFamily: 'majalla',
                              fontSize: 25,
                              fontWeight: FontWeight.w500)),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        oncancel();
                      },
                      style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 5.0)),
                      child: Text('cancel'.tr,
                          style: TextStyle(
                              color: CustomColors.white,
                              fontFamily: 'majalla',
                              fontSize: 25,
                              fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
                TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ForgotPasswordPage()));
                    },
                    child: Text('forgotPass2'.tr,
                        style: TextStyle(
                            color: CustomColors.colorPrimary,
                            fontFamily: 'majalla',
                            fontSize: 25,
                            fontWeight: FontWeight.w500))),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> changePassword() async {
    if (_formKey.currentState!.validate()) {
      try {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String token = (prefs.getString('idToken') ?? "");
        userId = (prefs.getInt('userId') ?? 0);
        var headers = {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        };
        final body = {
          "currentPassword": _currentPasswordcontroller.text.trim().toString(),
          "newPassword": _newPasswordcontroller.text.trim().toString(),
        };
        final url =
            "http://sotgapi.vedanshis.com:15100/api/account/change-password";

        final response = await http.post(Uri.parse(url),
            headers: headers, body: jsonEncode(body));
        if (response.statusCode == 200) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.clear();
          showCustomDialog(context, "Password reset successfully".tr, "success",
              () {
            Navigator.pushAndRemoveUntil(context,
                MaterialPageRoute(builder: (context) {
              return LoginScreen();
            }), (route) => false);
          }, false);
        } else {
          showCustomDialog(context, "Invalid current password".tr, "error", () {
            Navigator.pop(context);
          }, true);
        }
      } catch (e) {}
    }
  }

  oncancel() {
    _currentPasswordcontroller.clear();
    _newPasswordcontroller.clear();
    _confPasswordcontroller.clear();
  }
}
