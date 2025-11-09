import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/AboutUs.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranch.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/Db_Operations/value_notifier.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_drawer.dart';
import 'package:url_launcher/url_launcher.dart';

class HelpPage extends StatefulWidget {
  int studentId;
  int enduserToStudentId;
  HelpPage(this.studentId, this.enduserToStudentId);
  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> {
  String schoolName = "school_name".tr;
  String schoolContactNo = "";
  String schoolEmail = '';
  String companyName = "Company Name".tr;
  String companyContactNo = "";
  String companyEmail = '';
  late final VoidCallback _notifierListener;
  bool _isLoadingData = false;

  @override
  void initState() {
    super.initState();
    initiateAllMethods();
  }

  initiateAllMethods() async {
    _notifierListener = () {
      if (isHelpPageNotifier.value && !_isLoadingData) {
        _isLoadingData = true;
        _loadUserInfo().then((_) {
          _isLoadingData = false;
        });
        isHelpPageNotifier.value = false;
      }
    };
    isHelpPageNotifier.addListener(_notifierListener);
    await _loadUserInfo();
  }

  @override
  void dispose() {
    super.dispose();
    isHelpPageNotifier.removeListener(_notifierListener);
  }

  _loadUserInfo() async {
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    if (widget.studentId != 0) {
      final Student? student =
          await database.studentDao.getChildbyServerChildId(widget.studentId);
      if (student != null) {
        print(student.schoolBranchId);
        final SchoolBranch? schoolBranch = await database.schoolBranchDao
            .getSchoolByServerSchoolId(student.schoolBranchId);
        if (schoolBranch != null) {
          schoolName = schoolBranch.name;
          schoolEmail = schoolBranch.email;
          schoolContactNo = schoolBranch.phone1;
        } else {
          print("no school branch details");
        }
      }
    }

    final AboutUs? aboutUs = await database.aboutUsDao.getAboutUsByServerId(1);
    if (aboutUs != null) {
      companyName = aboutUs.companyName;
      companyContactNo = aboutUs.contactNo1;
      companyEmail = aboutUs.email;
    }
    setState(() {});
  }

  callNumber(String number) async {
    Uri dialNumber = Uri(scheme: 'tel', path: number);
    await launchUrl(dialNumber);
  }

  void launchWhatsApp(String phoneNumber) async {
    String url = 'https://wa.me/$phoneNumber';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(
        selectedPageIndex: 6,
        studentId: widget.studentId,
        enduserToStudentId: widget.enduserToStudentId,
      ),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 14, 69, 95),
        // leading: IconButton(
        //   icon: Icon(Icons.menu, size: 30, color: CustomColors.white),
        //   onPressed: () => Navigator.of(context).pop(),
        // ),
        title: Text(
          'help1'.tr,
          style: TextStyles.whiteheadingtextstyle,
          textAlign: TextAlign.center,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 10,
              ),
              Container(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Image.asset(
                    'assets/images/tower_img.png',
                    height: 50,
                  )),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "last_synced_on".tr,
                    style: TextStyle(
                        color: CustomColors.colorPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  Column(
                    children: [
                      Text(
                        "18 Mar 2021",
                        style: TextStyle(
                            color: CustomColors.colorPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.w500),
                      ),
                      Text(
                        "04:17:23 pm",
                        style: TextStyle(
                            color: CustomColors.colorPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.w500),
                      )
                    ],
                  )
                ],
              ),
              SizedBox(
                height: 30,
              ),
              Container(
                padding: EdgeInsets.only(top: 10, bottom: 10),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  children: [
                    Text(
                      schoolName,
                      style: TextStyles.colorPrimaryboldtextstyle,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            String? encodeQueryParameters(
                                Map<String, String> params) {
                              return params.entries
                                  .map((MapEntry<String, String> e) =>
                                      '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
                                  .join('&');
                            }

                            final Uri emailUri = Uri(
                              scheme: 'mailto',
                              path: schoolEmail,
                              query: encodeQueryParameters(<String, String>{
                                'subject': 'Need help or guidance',
                              }),
                            );
                            if (await canLaunchUrl(emailUri)) {
                              launchUrl(emailUri);
                            } else {
                              throw Exception("Could not launch $emailUri");
                            }
                          },
                          child: Image.asset(
                            'assets/images/msg_logo.png',
                            height: 40,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            callNumber(schoolContactNo);
                          },
                          child: Image.asset(
                            'assets/images/phone_icon.png',
                            height: 40,
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                height: 110,
                padding: EdgeInsets.only(top: 10),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  children: [
                    Text(
                      'support'.tr,
                      style: TextStyles.colorPrimaryboldtextstyle,
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            String? encodeQueryParameters(
                                Map<String, String> params) {
                              return params.entries
                                  .map((MapEntry<String, String> e) =>
                                      '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
                                  .join('&');
                            }

                            final Uri emailUri = Uri(
                              scheme: 'mailto',
                              path: companyEmail,
                              query: encodeQueryParameters(<String, String>{
                                'subject': 'Need help or guidance',
                              }),
                            );
                            if (await canLaunchUrl(emailUri)) {
                              launchUrl(emailUri);
                            } else {
                              throw Exception("Could not launch $emailUri");
                            }
                          },
                          child: Image.asset(
                            'assets/images/msg_logo.png',
                            height: 40,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            callNumber(companyContactNo);
                          },
                          child: Image.asset(
                            'assets/images/phone_icon.png',
                            height: 40,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            launchWhatsApp(companyContactNo);
                          },
                          child: Image.asset(
                            'assets/images/whatsapp.png',
                            height: 40,
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                height: 120,
                padding: EdgeInsets.only(top: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(children: [
                  Text(
                    'req_data'.tr,
                    style: TextStyles.bluetextstyle,
                  ),
                  Text(
                    'old_msg'.tr,
                    style: TextStyles.colorPrimarynormaltextstyle,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          String? encodeQueryParameters(
                              Map<String, String> params) {
                            return params.entries
                                .map((MapEntry<String, String> e) =>
                                    '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
                                .join('&');
                          }

                          final Uri emailUri = Uri(
                            scheme: 'mailto',
                            path: companyEmail,
                            query: encodeQueryParameters(<String, String>{
                              'subject': 'Need help or guidance',
                            }),
                          );
                          if (await canLaunchUrl(emailUri)) {
                            launchUrl(emailUri);
                          } else {
                            throw Exception("Could not launch $emailUri");
                          }
                        },
                        child: CircleAvatar(
                          backgroundImage:
                              AssetImage("assets/images/msg_grey.png"),
                          radius: 23,
                        ),
                      ),
                    ],
                  ),
                ]),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'versions'.tr,
                style: TextStyles.bluetextstyle,
              ),
              Text(
                'version_num'.tr,
                style: TextStyles.bluetextstyle,
              )
            ],
          ),
        ),
      ),
    );
  }
}
