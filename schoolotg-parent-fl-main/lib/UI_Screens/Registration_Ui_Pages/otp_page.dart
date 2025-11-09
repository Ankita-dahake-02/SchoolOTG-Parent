import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Bloc/Signup/sign_up_bloc.dart';
import 'package:schoolotg_parent/Bloc/Signup/sign_up_event.dart';
import 'package:schoolotg_parent/Bloc/Signup/sign_up_state.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/login_page.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:http/http.dart' as http;
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';

class OTPPage extends StatefulWidget {
  final String name;
  final String email;
  final String mobile;
  final String password;

  const OTPPage(
      {super.key,
      required this.mobile,
      required this.name,
      required this.email,
      required this.password});

  @override
  State<OTPPage> createState() => _OTPPageState();
}

class _OTPPageState extends State<OTPPage> {
  String otpCode = "";
  bool otpResent = false;
  TextEditingController otpcontroller = TextEditingController();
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
                      "You haven’t verified the OTP yet. Do you want to go back?"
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
                            "Enter OTP".tr,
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
                            "Go Back".tr,
                            style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold),
                          )),
                    ],
                  );
                });
          },
        ),
        title: Text('register'.tr),
      ),
      body: Container(
        margin: const EdgeInsets.all(25.0),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  'verify_otp_with_your_registered_mobile_number'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: CustomColors.colorPrimary,
                    fontFamily: 'majalla',
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  width: 160,
                  child: TextFormField(
                    controller: otpcontroller,
                    onChanged: (pin) {
                      otpCode = pin;
                    },
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                        labelText: 'otp'.tr,
                        labelStyle: TextStyle(
                          color: CustomColors.lightGray,
                          fontWeight: FontWeight.bold,
                        ),
                        floatingLabelAlignment: FloatingLabelAlignment.center),
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(6),
                    ],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter OTP".tr;
                      }
                    },
                  ),
                ),
                TextButton(
                    onPressed: () {
                      ResendOTP();
                    },
                    child: Text(
                      'resend'.tr,
                      style: TextStyle(
                        color:
                            otpResent ? Colors.grey : CustomColors.colorPrimary,
                      ),
                    )),
                SizedBox(height: 24.0),
                BlocConsumer<AuthenticationBloc, AuthenticationState>(
                  listener: (context, state) {
                    if (state is AuthenticationSuccessState) {
                      showCustomDialog(
                          context, "Account created successfully".tr, "success",
                          () {
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginScreen()),
                            (route) => false);
                      }, false);
                    } else if (state is AuthenticationFailureState) {}
                  },
                  builder: (context, state) {
                    return SizedBox(
                      height: 50,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            BlocProvider.of<AuthenticationBloc>(context).add(
                              VerifyOtpEvent(widget.email, widget.name,
                                  widget.password, widget.mobile, otpCode),
                            );
                          }
                        },
                        child: Text(
                          'signup'.tr,
                          style: TextStyle(
                            fontSize: 20,
                          ),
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
    );
  }

  void ResendOTP() async {
    var headers = {'Content-Type': 'application/json'};
    var url = Uri.parse(
        'http://sotgapi.vedanshis.com:15100/api/sms/otp/${widget.mobile}');
    if (otpResent == false) {
      try {
        var response = await http.post(
          url,
          headers: headers,
        );
        if (response.statusCode == 200) {
          displaysnackbar("OTP sent successfully".tr, context);
        } else {
          displaysnackbar(response.reasonPhrase, context);
        }
      } catch (e) {
        displaysnackbar("Error resending the OTP".tr, context);
      } finally {
        setState(() {
          otpResent = true;
        });
      }
    }
  }
}
