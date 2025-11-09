import 'dart:convert';
import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserService.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserToStudent.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranch.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:http/http.dart' as http;
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/UI_Screens/Other_Ui_Pages/add_child_pending.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_dailog.dart';
import 'package:schoolotg_parent/Db_Operations/insert_update_localdatabase.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddChildPage extends StatefulWidget {
  int studentId;
  int enduserToStudentId;
  AddChildPage(this.studentId, this.enduserToStudentId);

  @override
  State<AddChildPage> createState() => _AddChildPageState();
}

class _AddChildPageState extends State<AddChildPage> {
  String scannedResult = '';
  TextEditingController textEditingController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  int userId = 0;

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
    textEditingController.dispose();
    super.dispose();
  }

  startScan() async {
    try {
      final result = await BarcodeScanner.scan();

      if (!mounted) return;
      if (result.type == ResultType.Barcode) {
        setState(() {
          scannedResult = result.rawContent;
          textEditingController.text = scannedResult;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(
        selectedPageIndex: 7,
        studentId: widget.studentId,
        enduserToStudentId: widget.enduserToStudentId,
      ),
      appBar: AppBar(
        title: Text('add_child'.tr),
      ),
      body: Form(
        key: _formKey,
        child: Container(
          margin: const EdgeInsets.all(20.0),
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    child: TextFormField(
                      controller: textEditingController,
                      decoration: InputDecoration(
                          hintText: 'child_code'.tr,
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10.0, horizontal: 40.0),
                          hintStyle: TextStyles.hinttextstyle,
                          errorMaxLines: 3),
                      inputFormatters: [
                        new LengthLimitingTextInputFormatter(15)
                      ],
                      onChanged: (value) {
                        scannedResult = value;
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter child code".tr;
                        } else if (!RegExp(r'^[a-zA-Z0-9]{15}$')
                            .hasMatch(textEditingController.text.trim())) {
                          return "Child code should be of 15 characters and alphanumeric"
                              .tr;
                        }
                      },
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      startScan();
                    },
                    icon: Icon(
                      Icons.qr_code_scanner,
                      color: CustomColors.yellow,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.0),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    enrollUser();
                  }
                },
                style: ElevatedButton.styleFrom(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.0, vertical: 5.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    )),
                child: Text('add'.tr, style: TextStyles.btntextstyle),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> enrollUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = (prefs.getString('idToken') ?? "");
    int? userId = (prefs.getInt('userId') ?? 0);

    var headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    final endUser = await database.endUserDao.getUserByServerUserId(userId);

    if (endUser != null) {
      var request = http.Request(
        'POST',
        Uri.parse(
            'http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-user-to-students/enroll'),
      );
      request.headers.addAll(headers);

      request.body = json.encode({
        "createdBy": userId,
        "createdOn": DateTime.now().toUtc().toIso8601String(),
        "isCCTVViewAllowed": true,
        "isOnlinePaymentAllowed": true,
        "isVehicleTrackingAllowed": true,
        "parentId": userId,
        "relation": "GUARDIAN",
        "sotgStudentCode": scannedResult,
        "status": "ACTIVE",
        "verificationStatus": "PENDING"
      });

      http.StreamedResponse response = await request.send();

      if (response.statusCode == 201) {
        String responseBody = await response.stream.bytesToString();
        final syncDataKey = jsonDecode(responseBody);
        // -----------------------------3)endUserServiceDTOs

        await syncData<EndUserService>(
          dtoList: [syncDataKey["endUserServiceDTO"]],
          dtoName: "listOfEndUserServiceDTOs",
          getByServerId: database.endUserServiceDao.getUserRoleByServerId,
          insertEntity: database.endUserServiceDao.insertEndUserService,
          updateEntity: database.endUserServiceDao.updateEndUserService,
          fromJson: EndUserService.fromJson,
          entityName: "EndUserService",
        );

        // -----------------------------4)studentDTOs
        await syncData<Student>(
          dtoList: [syncDataKey["studentDTO"]],
          dtoName: "listOfStudentDTOs",
          getByServerId: database.studentDao.getChildbyServerChildId,
          insertEntity: database.studentDao.insertChild,
          updateEntity: database.studentDao.updateChild,
          fromJson: Student.fromJson,
          entityName: "Student",
        );

        // -----------------------------5)endUserToStudentDTOs
        await syncData<EndUserToStudent>(
          dtoList: [syncDataKey["endUserToStudentDTO"]],
          dtoName: "listOfEndUserToStudentDTOs",
          getByServerId: database.endUserToStudentDao.getUserChildByServerId,
          insertEntity: database.endUserToStudentDao.insertUserChild,
          updateEntity: database.endUserToStudentDao.updateUserChild,
          fromJson: EndUserToStudent.fromJson,
          entityName: "EndUserToStudent",
        );

        // -----------------------------8)schoolBranchDTOs
        await syncData<SchoolBranch>(
          dtoList: [syncDataKey["schoolBranchDTO"]],
          dtoName: "listOfSchoolBranchDTOs",
          getByServerId: database.schoolBranchDao.getSchoolByServerSchoolId,
          insertEntity: database.schoolBranchDao.insertSchool,
          updateEntity: database.schoolBranchDao.updateSchool,
          fromJson: SchoolBranch.fromJson,
          entityName: "SchoolBranch",
        );
        textEditingController.clear();
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => AddChildPending()));
      } else {
        showCustomDialog(
            context, "End user to student already exists".tr, "error", () {
          Navigator.pop(context);
        }, true);
      }
    } else {}
  }
}

void printInChunks(String text, [int chunkSize = 1000]) {
  final pattern = RegExp('.{1,$chunkSize}', dotAll: true);
  for (final match in pattern.allMatches(text)) {
    print(match.group(0));
  }
}
