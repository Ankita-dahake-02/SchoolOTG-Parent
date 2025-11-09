import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Bloc/AssignRole/assign_role_bloc.dart';
import 'package:schoolotg_parent/Bloc/AssignRole/assign_role_event.dart';
import 'package:schoolotg_parent/Bloc/AssignRole/assign_role_state.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUser.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserRole.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/images.dart';
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/home_page.dart';
import 'package:schoolotg_parent/UI_Screens/Other_Ui_Pages/register_as_teacher_page.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AssignRolePage extends StatefulWidget {
  int studentId;
  int enduserToStudentId;
  AssignRolePage(this.studentId, this.enduserToStudentId);

  @override
  State<AssignRolePage> createState() => _AssignRolePageState();
}

class _AssignRolePageState extends State<AssignRolePage> {
  int userId = 0;
  String mobileNo = "";
  bool isTeacher = false;

  _loadUserInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = (prefs.getInt('userId') ?? 0);
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    final EndUser? endUser =
        await database.endUserDao.getUserByServerUserId(userId);
    if (endUser != null) {
      mobileNo = endUser.mobileNo;
    }

    final List<EndUserRole?> listOfEndndUserRole =
        await database.endUserRoleDao.getUserRoleByEndUserId(userId);
    for (final endUserRole in listOfEndndUserRole) {
      if (endUserRole != null && endUserRole.role == "TEACHER") {
        isTeacher = true;
      }
    }
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  void _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          content: Text('assign_role_msg'.tr),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('cancel'.tr),
            ),
            BlocConsumer<AssignRoleBloc, AssignRoleState>(
              listener: (context, state) {
                if (state is OtpSent) {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AssignOTPPage(mobileNo)),
                  );
                } else if (state is AssignRoleError) {}
              },
              builder: (context, state) {
                return TextButton(
                  onPressed: () {
                    BlocProvider.of<AssignRoleBloc>(context).add(
                      SendOTP(userId, mobileNo),
                    );
                  },
                  child: Text(
                    'ok'.tr,
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(
        selectedPageIndex: 5,
        studentId: widget.studentId,
        enduserToStudentId: widget.enduserToStudentId,
      ),
      appBar: AppBar(
        title: Text('assign_role'.tr),
      ),
      body: GestureDetector(
        onTap: isTeacher
            ? null
            : () {
                _showDialog(context);
              },
        child: Center(
          child: Container(
            width: 150,
            height: 160,
            decoration: BoxDecoration(
              color: isTeacher ? Colors.grey[300] : Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Image.asset(
                  Images.trch_role,
                  width: 120,
                  height: 120,
                ),
                Text(
                  'teacher'.tr,
                  style: TextStyles.blackheadingtextstyle,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AssignOTPPage extends StatefulWidget {
  final String mobileNo;
  const AssignOTPPage(this.mobileNo);

  @override
  State<AssignOTPPage> createState() => _AssignOTPPageState();
}

class _AssignOTPPageState extends State<AssignOTPPage> {
  int userId = 0;
  String otpCode = "";
  bool otpResent = false;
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
                              return HomePage();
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
        padding: const EdgeInsets.all(8.0),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                'verify_otp_with_your_registered_mobile_number'.tr,
                textAlign: TextAlign.center,
                style: TextStyles.otptextstyle,
              ),
              Container(
                width: 160,
                child: TextFormField(
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                      labelText: 'otp'.tr,
                      labelStyle: TextStyles.darkGraytextstyle,
                      floatingLabelAlignment: FloatingLabelAlignment.center),
                  onChanged: (pin) {
                    otpCode = pin;
                  },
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
                    BlocProvider.of<AssignRoleBloc>(context).add(
                      SendOTP(userId, widget.mobileNo),
                    );
                  },
                  child: Text('resend'.tr)),
              SizedBox(height: 10.0),
              BlocConsumer<AssignRoleBloc, AssignRoleState>(
                listener: (context, state) {
                  if (state is OtpVerified) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => RegisterTeacherPage()));
                  } else if (state is AssignRoleError) {
                    showCustomDialog(context, state.message, "error", () {
                      Navigator.pop(context);
                    }, true);
                  }
                },
                builder: (context, state) {
                  return ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        BlocProvider.of<AssignRoleBloc>(context).add(
                          VerifyOTP(widget.mobileNo, otpCode),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                            horizontal: 18.0, vertical: 2.0),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5))),
                    child: Text('next'.tr, style: TextStyles.btntextstyle),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
