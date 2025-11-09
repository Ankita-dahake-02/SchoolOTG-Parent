import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Bloc/AssignRole/assign_role_bloc.dart';
import 'package:schoolotg_parent/Bloc/AssignRole/assign_role_event.dart';
import 'package:schoolotg_parent/Bloc/AssignRole/assign_role_state.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/home_page.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterTeacherPage extends StatefulWidget {
  const RegisterTeacherPage({super.key});

  @override
  State<RegisterTeacherPage> createState() => _RegisterTeacherPageState();
}

class _RegisterTeacherPageState extends State<RegisterTeacherPage> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  int userId = 0;
  int endUserId = 0;
  String qrText1 = '';
  String qrText2 = '';
  String role = '';
  TextEditingController schoolText = TextEditingController();
  TextEditingController teacherText = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  _loadUserInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = (prefs.getInt('userId') ?? 0);
  }

  @override
  void dispose() {
    schoolText.dispose();
    teacherText.dispose();
    super.dispose();
  }

  schoolCodeScan() async {
    try {
      final result = await BarcodeScanner.scan();
      if (!mounted) return;
      if (result.type == ResultType.Barcode) {
        setState(() {
          qrText1 = result.rawContent;
          schoolText.text = qrText1;
        });
      } else {
        displaysnackbar("Please try scanning again", context);
      }
    } on PlatformException catch (e) {
      displaysnackbar(e.code.toString(), context);
    } catch (e) {
      displaysnackbar(e.toString(), context);
    }
  }

  teacherCodeScan() async {
    try {
      final result = await BarcodeScanner.scan();
      if (!mounted) return;
      if (result.type == ResultType.Barcode) {
        setState(() {
          qrText2 = result.rawContent;
          teacherText.text = qrText2;
        });
      } else {
        displaysnackbar("Please try scanning again".tr, context);
      }
    } on PlatformException catch (e) {
      displaysnackbar(e.code.toString(), context);
    } catch (e) {
      displaysnackbar(e.toString(), context);
    }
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
                      "You haven't completed teacher registration yet. Do you want to go back?"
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
                            "Enter code".tr,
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
        title: Text('reg_trch'.tr),
      ),
      body: Container(
        margin: EdgeInsets.all(20),
        padding: EdgeInsets.all(10),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: TextFormField(
                        controller: schoolText,
                        decoration: InputDecoration(
                          hintText: 'entr_sch_code'.tr,
                          hintStyle: TextStyles.hinttextstyle,
                        ),
                        onChanged: (value) {
                          qrText1 = value;
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter school code".tr;
                          }
                        },
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        schoolCodeScan();
                      },
                      icon: Icon(
                        Icons.qr_code_scanner,
                        color: CustomColors.yellow,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: TextFormField(
                        controller: teacherText,
                        decoration: InputDecoration(
                          hintText: 'entr_trch_code'.tr,
                          hintStyle: TextStyles.hinttextstyle,
                        ),
                        onChanged: (value) {
                          qrText2 = value;
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter teacher code".tr;
                          }
                        },
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        teacherCodeScan();
                      },
                      icon: Icon(
                        Icons.qr_code_scanner,
                        color: CustomColors.yellow,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30.0),
                BlocConsumer<AssignRoleBloc, AssignRoleState>(
                  listener: (context, state) {
                    if (state is SaveAssignedRole) {
                      showCustomDialog(
                          context,
                          "Teacher role assigned successfully".tr,
                          "success", () {
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => HomePage()),
                            (route) => false);
                      }, false);
                    } else if (state is AssignRoleError) {}
                  },
                  builder: (context, state) {
                    return ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          BlocProvider.of<AssignRoleBloc>(context).add(
                            SaveRole(userId, qrText1, qrText2),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 5.0),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5))),
                      child: Text(
                        'save'.tr,
                        style: TextStyles.btntextstyle,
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
}
