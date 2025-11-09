import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/new_password_page.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:http/http.dart' as http;
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({
    super.key,
  });

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  int mobile = 0;
  String otp = "";
  int otpCode = 0;
  bool otpResent = false;
  TextEditingController _mobileController = TextEditingController();
  TextEditingController _otpController = TextEditingController();
  final otpfieldfocusnode = FocusNode();
  GlobalKey<FormState> _formKey1 = GlobalKey<FormState>();
  GlobalKey<FormState> _formKey2 = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('forgotPass'.tr),
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Form(
                  key: _formKey1,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _mobileController,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          labelText: 'reg_mob_no'.tr,
                          labelStyle: TextStyle(
                            color: CustomColors.gray,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        onChanged: (text) {
                          setState(() {
                            mobile = int.tryParse(text) ?? 0;
                          });
                        },
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your mobile number".tr;
                          } else if (!RegExp(r'^\d{10}')
                              .hasMatch(_mobileController.text)) {
                            return "Please enter valid mobile number".tr;
                          }
                        },
                      ),
                      SizedBox(height: 10.0),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey1.currentState!.validate()) {
                            onforgotpassword();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.0, vertical: 5.0)),
                        child: Text('gen_reset_key'.tr,
                            style: TextStyle(
                                color: CustomColors.white,
                                fontFamily: 'majalla',
                                fontSize: 25,
                                fontWeight: FontWeight.w500)),
                      ),
                    ],
                  )),
              SizedBox(
                height: 10,
              ),
              Form(
                  key: _formKey2,
                  child: Column(
                    children: [
                      SizedBox(
                        width: 220,
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: TextFormField(
                            controller: _otpController,
                            focusNode: otpfieldfocusnode,
                            onChanged: (pin) {
                              otpCode = int.tryParse(pin) ?? 0;
                            },
                            keyboardType: TextInputType.phone,
                            textAlign: TextAlign.center,
                            decoration: InputDecoration(
                              labelText: 'pass_reset_key'.tr,
                              labelStyle: TextStyle(
                                fontSize: 15,
                                color: CustomColors.gray,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter OTP".tr;
                              }
                            },
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(8),
                            ],
                          ),
                        ),
                      ),
                      TextButton(
                          onPressed: () {
                            if (!otpResent) {
                              ResendOTP();
                              otpResent = true;
                            }
                          },
                          child: Text(
                            'resend'.tr,
                            style: TextStyle(
                              color: otpResent
                                  ? Colors.grey
                                  : CustomColors.colorPrimary,
                            ),
                          )),
                      SizedBox(height: 24.0),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey2.currentState!.validate()) {
                            onverifyOTP();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.0, vertical: 5.0)),
                        child: Text('next'.tr,
                            style: TextStyle(
                                color: CustomColors.white,
                                fontFamily: 'majalla',
                                fontSize: 25,
                                fontWeight: FontWeight.w500)),
                      ),
                    ],
                  ))
            ],
          ),
        ),
      ),
    );
  }

  Future<void> onforgotpassword() async {
    var headers = {'Content-Type': 'application/json'};
    var request = http.Request(
        'POST',
        Uri.parse(
            'http://sotgapi.vedanshis.com:15100/api/account/mobile_reset_password/init'));
    request.body = json.encode(mobile);
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      showCustomDialog(context, "OTP sent successfully".tr, "success", () {
        Navigator.pop(context);
        otpfieldfocusnode.requestFocus();
      }, false);
    } else {
      showCustomDialog(context, "Mobile number not registered".tr, "error", () {
        Navigator.pop(context);
      }, true);
    }
  }

  void ResendOTP() async {
    var headers = {'Content-Type': 'application/json'};
    var url =
        Uri.parse('http://sotgapi.vedanshis.com:15100/api/sms/otp/${mobile}');

    try {
      var response = await http.post(
        url,
        headers: headers,
        body: json.encode({}),
      );
      if (response.statusCode == 200) {
        displaysnackbar("OTP resent successfully".tr, context);
      } else {
        displaysnackbar(response.reasonPhrase, context);
      }
    } catch (e) {
      displaysnackbar(e.toString(), context);
    }
  }

   Future<void> onverifyOTP() async {
    try {
      var headers = {'Content-Type': 'application/json'};
      var request = http.Request(
          'POST',
          Uri.parse(
              'http://sotgapi.vedanshis.com:15100/api/account/verify_otp'));
      request.body = json.encode(otpCode);
      request.headers.addAll(headers);

      http.StreamedResponse response = await request.send();
      if (response.statusCode == 200) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    NewPasswordPage(_otpController.text.toString().trim())));
      } else {
        showCustomDialog(context, "Incorrect password reset key".tr, "error",
            () {
          Navigator.pop(context);
        }, true);
      }
    } catch (e) {
      displaysnackbar(e.toString(), context);
    }
  }
}
