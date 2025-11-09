// import 'package:cc_avenue/cc_avenue.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserToStudent.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudentInDivision.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/images.dart';
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/UI_Screens/Other_Ui_Pages/payment_page.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FeesManagementPage extends StatefulWidget {
  int studentId;
  int enduserToStudentId;
  FeesManagementPage(this.studentId, this.enduserToStudentId);
  @override
  State<FeesManagementPage> createState() => _FeesManagementPageState();
}

class _FeesManagementPageState extends State<FeesManagementPage> {
  Future<void> initPlatformState() async {
    // CcAvenue.cCAvenueInit(
    //     transUrl: 'https://secure.ccavenue.com/transaction/initTrans',
    //     accessCode: 'AVXN91HC29CE29NXEC', // Ensure this is correct
    //     amount: '10',
    //     cancelUrl:
    //         'http://88.198.21.4:20080/vsys_payment_gw/ccavResponseHandler.ph',
    //     currencyType: 'INR',
    //     merchantId: '232399',
    //     orderId: '212122',
    //     redirectUrl:
    //         'http://88.198.21.4:20080/vsys_payment_gw/ccavResponseHandler.php',
    //     rsaKeyUrl: 'http://88.198.21.4:20080/vsys_payment_gw/GetRSA.php');

    //  await CcAvenue.cCAvenueInit(
    //   transUrl: 'https://secure.ccavenue.com/transaction/initTrans',
    //   accessCode: 'AVTB87GI77BH42BTHB',
    //   amount: '10',
    //   cancelUrl: 'http://122.182.6.216/merchant/ccavResponseHandler.jsp',
    //   currencyType: 'INR',
    //   merchantId: '232399',
    //   orderId: '519',
    //   redirectUrl: 'https://secure.ccavenue.com/transaction/initTrans',
    //   rsaKeyUrl: 'http://www.vedanshis.com/transaction/jsp/GetRSA.jsp'
    // );
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadFeesDataFromdb();
  }

  List<Student?> studentDTOs1 = [];

  String OnlinePaymentServicestat = '';

  _loadFeesDataFromdb() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = (prefs.getInt('userId') ?? 0);
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    studentDTOs1 =
        await database.endUserToStudentDao.getStudentsByEndUserId(userId);
    if (studentDTOs1.isNotEmpty) {
      final EndUserToStudent? endUserToStudent = await database
          .endUserToStudentDao
          .getUserChildByChildIdndParentId(widget.studentId, userId);
      if (endUserToStudent!.verificationStatus == "VERIFIED") {
        final Student? selectedChild =
            await database.studentDao.getChildbyServerChildId(widget.studentId);
        final List<StudentInDivision?> studentInDivisionList = await database
            .studentInDivisionDao
            .getStudentInDivisionByStudentId(widget.studentId);
        if (studentInDivisionList.isNotEmpty) {
          final StudentInDivision? studentInDivision = studentInDivisionList[0];
          final enduserOnlinePaymentAvaibalilityservice = await database
              .endUserServiceDao
              .checkOnlinePaymentAvaibalilityByStudent(
                  studentInDivision!.studentId);
          final divisionOnlinePaymentAvaibalilityservice = await database
              .divisionServiceDao
              .checkOnlinePaymentAvaibalilityById(studentInDivision.divisionId);
          final scoolbranchOnlinePaymentAvaibalilityservice = await database
              .schoolBranchServiceDao
              .checkOnlinePaymentAvaibalilityBySchoolId(
                  selectedChild!.schoolBranchId);
          print(
              "enduserOnlinePaymentAvaibalilityservice $enduserOnlinePaymentAvaibalilityservice  divisionOnlinePaymentAvaibalilityservice $divisionOnlinePaymentAvaibalilityservice  scoolbranchOnlinePaymentAvaibalilityservice  $scoolbranchOnlinePaymentAvaibalilityservice");
          if (enduserOnlinePaymentAvaibalilityservice != null &&
              divisionOnlinePaymentAvaibalilityservice != null &&
              scoolbranchOnlinePaymentAvaibalilityservice != null) {
            if (scoolbranchOnlinePaymentAvaibalilityservice == false) {
              OnlinePaymentServicestat =
                  "onlinePaymentService_is_disabled_by_your_school_branch".tr;
            } else {
              if (divisionOnlinePaymentAvaibalilityservice == false) {
                OnlinePaymentServicestat =
                    "onlinePaymentService_is_disabled_by_your_division".tr;
              } else {
                if (enduserOnlinePaymentAvaibalilityservice == false) {
                  OnlinePaymentServicestat =
                      "onlinePaymentService_is_disable_for_the_selected_child"
                          .tr;
                } else {
                  OnlinePaymentServicestat =
                      "onlinePaymentService_is_enabled_for_the_selected_child"
                          .tr;
                }
              }
            }
          }
        }
      } else if (endUserToStudent.verificationStatus == "PENDING") {
        OnlinePaymentServicestat = "your_child_is_not_verified_yet".tr;
      } else if (endUserToStudent.verificationStatus == "REJECTED") {
        OnlinePaymentServicestat = "your_child_request_has_been_rejected".tr;
      }
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        drawer: CustomDrawer(
          selectedPageIndex: 2,
          studentId: widget.studentId,
          enduserToStudentId: widget.enduserToStudentId,
        ),
        appBar: AppBar(
          title: Text('fees_manage'.tr),
          bottom: TabBar(
            indicatorColor: CustomColors.darkblue,
            labelColor: CustomColors.darkblue,
            unselectedLabelColor: CustomColors.gray,
            tabs: [
              Tab(text: 'pay_now'.tr),
              Tab(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'history'.tr,
                      style: TextStyles.whitetabtextstyle,
                    ),
                    Text(
                      'onl_pay'.tr,
                      style: TextStyle(
                        fontSize: 12.0,
                        color: CustomColors.gray,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        body: studentDTOs1.isEmpty
            ? Center(
                child: Text(
                  "please_add_child".tr,
                  style: TextStyle(
                      color: CustomColors.colorPrimaryDark, fontSize: 20),
                ),
              )
            : TabBarView(
                children: [
                  Column(
                    children: [
                      Container(
                        margin: EdgeInsets.all(8),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade300,
                              blurRadius: 5.0,
                              spreadRadius: 1.0,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Demo Nursery",
                                  style: TextStyles.colorPrimarynormaltextstyle,
                                ),
                                Image.asset(
                                  Images.alert,
                                  height: 15,
                                )
                              ],
                            ),
                            SizedBox(height: 30),
                            DetailRow(
                                "total".tr, "10000.0", Colors.blue.shade600),
                            SizedBox(height: 10),
                            DetailRow("paid_till_date".tr, "11.0",
                                Colors.green.shade300),
                            SizedBox(height: 10),
                            DetailRow("pending".tr, "9989.0", Colors.red),
                            SizedBox(height: 25),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Paymentpage()),
                                  );

                                  // }

                                  // Implement pay functionality
                                },
                                child: Text('pay'.tr),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange.shade400,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 25.0, vertical: 5.0),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          OnlinePaymentServicestat,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),

                  ListView.builder(
                    itemCount: 200,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 100,
                        margin: EdgeInsets.only(top: 10, right: 10, left: 10),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade300,
                              blurRadius: 5.0,
                              spreadRadius: 1.0,
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Column(
                              children: [
                                CircleAvatar(
                                  child: ClipOval(
                                    // ClipOval ensures the image fits in the CircleAvatar
                                    child: Image.network(
                                      'https://example.com/image.jpg', // Use a network image or a local asset
                                      fit: BoxFit
                                          .cover, // BoxFit to cover the CircleAvatar bounds
                                      width:
                                          60, // Set width to match the diameter of the CircleAvatar
                                      height:
                                          60, // Set height to match the diameter of the CircleAvatar
                                    ),
                                  ),
                                  radius: 25,
                                ),
                                Text("Success")
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Demo_DayCare",
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black),
                                  ),
                                  Text(DateTime.now().toString())
                                ],
                              ),
                            ),
                            Align(
                                alignment: Alignment.topRight,
                                child: Text("10.0"))
                          ],
                        ),
                      );
                    },
                  ),

// Container(height: 300,child:widgetHistory(context,"Demo_Daycare",DateTime.now().toIso8601String(),"Success","10.0") )
                ],
              ),
      ),
    );
  }
}

Widget DetailRow(label, value, valueColor) {
  return Row(
    children: [
      Expanded(
        flex: 2,
        child: Text(
          label,
          style: TextStyle(
              fontSize: 18, color: Colors.grey, fontWeight: FontWeight.bold),
        ),
      ),
      Expanded(
        child: Row(
          children: [
            Text(
              "Rs.",
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold),
            ),
            Text(
              value,
              style: TextStyle(
                  fontSize: 16, color: valueColor, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    ],
  );
}

widgetHistory(BuildContext context, String title, String subtitle, String lead,
    String trail) {
  return Container(
    height: 200,
    child: ListTile(
      leading: Expanded(
        child: SingleChildScrollView(
          child: Container(
            height: 100,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(radius: 25),
                Text(lead, style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 15),
      ),
      trailing: Text(
        trail,
        style: TextStyle(fontSize: 15),
      ),
    ),
  );
}
