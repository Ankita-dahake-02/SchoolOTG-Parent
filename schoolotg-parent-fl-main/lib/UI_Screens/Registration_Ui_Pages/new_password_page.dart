import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/login_page.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class NewPasswordPage extends StatefulWidget {
  final String otp;
  NewPasswordPage(this.otp);

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  bool _isShowing = true;
  TextEditingController newpasswordController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 30, color: CustomColors.white),
          onPressed: () {
            showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    contentPadding: EdgeInsets.only(top: 10),
                    actionsPadding: EdgeInsets.zero,
                    icon: Icon(
                      Icons.warning_rounded,
                      size: 50,
                      color: Colors.yellow[700],
                      grade: 20,
                    ),
                    iconPadding: EdgeInsets.only(top: 10),
                    content: Text(
                      "You have not set a new password. click set to proceed"
                          .tr,
                      textAlign: TextAlign.center,
                    ),
                    contentTextStyle:
                        TextStyle(fontSize: 18, color: Colors.grey),
                    actions: [
                      TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                              textStyle: TextStyle(fontSize: 18)),
                          child: Text(
                            "Set".tr,
                            style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold),
                          )),
                      TextButton(
                          onPressed: () {
                            Navigator.pushAndRemoveUntil(context,
                                MaterialPageRoute(builder: (context) {
                              return LoginScreen();
                            }), (route) => false);
                          },
                          style: ElevatedButton.styleFrom(
                              textStyle: TextStyle(fontSize: 18)),
                          child: Text(
                            "cancel".tr,
                            style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold),
                          )),
                    ],
                  );
                });
          },
        ),
        title: Text('new_pass'.tr),
      ),
      body: Form(
        key: _formKey,
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            padding: EdgeInsets.all(15),
            margin: EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                SizedBox(
                  height: 10,
                ),
                Text(
                  'new_pass'.tr,
                  style: TextStyle(
                    color: CustomColors.colorPrimary,
                    fontFamily: 'majalla',
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: TextFormField(
                    controller: newpasswordController,
                    textAlign: TextAlign.center,
                    obscureText: _isShowing,
                    decoration: InputDecoration(
                        labelText: 'entr_new'.tr,
                        labelStyle: TextStyle(
                          fontSize: 18,
                          color: CustomColors.gray,
                          fontWeight: FontWeight.w500,
                        ),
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
                        errorMaxLines: 5),
                    inputFormatters: [new LengthLimitingTextInputFormatter(40)],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please set a new password".tr;
                      } else if (!RegExp(
                              r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z\d])[A-Za-z\d\S]{8,}$")
                          .hasMatch(newpasswordController.text.trim())) {
                        return "Password must be of atleast 8 characters and should contain atleast one uppercase letter,one lowercase letter, one number and one special character"
                            .tr;
                      }
                    },
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      resetPasswordApi();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 0.0)),
                  child: Text('save'.tr,
                      style: TextStyle(
                          color: CustomColors.white,
                          fontFamily: 'majalla',
                          fontSize: 25,
                          fontWeight: FontWeight.w500)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> resetPasswordApi() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = (prefs.getString('idToken') ?? "");
      var headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      };
      final body = {
        "key": widget.otp,
        "newPassword": newpasswordController.text.toString().trim(),
      };
      final url =
          "http://sotgapi.vedanshis.com:15100/api/account/reset-password/finish";

      final response = await http.post(Uri.parse(url),
          headers: headers, body: jsonEncode(body));
      if (response.statusCode == 200) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();
        showCustomDialog(context, "Password reset successfully".tr, "success",
            () {
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => LoginScreen()),
              (route) => false);
        }, false);
      } else {
        displaysnackbar(response.reasonPhrase, context);
      }
    } catch (e) {}
  }
}
