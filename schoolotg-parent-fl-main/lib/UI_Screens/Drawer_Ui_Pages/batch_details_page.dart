import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Division.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserToStudent.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StandardofSchoolBranch.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudentInDivision.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/Db_Operations/value_notifier.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BatchDetailsPage extends StatefulWidget {
  int studentId;
  int enduserToStudentId;
  BatchDetailsPage(this.studentId, this.enduserToStudentId);

  @override
  State<BatchDetailsPage> createState() => _BatchDetailsPageState();
}

class _BatchDetailsPageState extends State<BatchDetailsPage> {
  String standardName = "not_assigned".tr;
  String divisionName = "not_assigned".tr;
  List<Student?> studentDTOs1 = [];
  late final VoidCallback _notifierListener;
  bool _isLoadingData = false;

  @override
  void initState() {
    super.initState();
    initiateAllMethods();
  }

  initiateAllMethods() async {
    _notifierListener = () {
      if (isBatchDetailsPageNotifier.value && !_isLoadingData) {
        _isLoadingData = true;
        fetchStudentData().then((_) {
          _isLoadingData = false;
        });
        isBatchDetailsPageNotifier.value = false;
      }
    };
    isBatchDetailsPageNotifier.addListener(_notifierListener);
    await fetchStudentData();
  }

  @override
  void dispose() {
    super.dispose();
    isBatchDetailsPageNotifier.removeListener(_notifierListener);
  }

  Future<void> fetchStudentData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = (prefs.getInt('userId') ?? 0);
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    studentDTOs1 =
        await database.endUserToStudentDao.getStudentsByEndUserId(userId);
    final EndUserToStudent? endUserToStudent = await database
        .endUserToStudentDao
        .getUserChildByChildIdndParentId(widget.studentId, userId);
    if (endUserToStudent != null &&
        endUserToStudent.verificationStatus == "VERIFIED") {
      final List<StudentInDivision?> studentInDivisionList = await database
          .studentInDivisionDao
          .getStudentInDivisionByStudentId(widget.studentId);
      if (studentInDivisionList.isNotEmpty) {
        final StudentInDivision? studentInDivision = studentInDivisionList[0];
        if (studentInDivision != null) {
          final Division? division = await database.divisionDao
              .getGradeBatchByServerId(studentInDivision.divisionId);
          if (division != null) {
            divisionName = division.name;
          }
          final StandardOfSchoolBranch? standardOfSchoolBranch = await database
              .standardOfSchoolBranchDao
              .getStandardOfScoolBranchByServerId(studentInDivision.stdOfSbId);
          if (standardOfSchoolBranch != null) {
            standardName = standardOfSchoolBranch.genre;
          }
        }
      }
    } else {
      standardName = "not_assigned".tr;
      divisionName = "not_assigned".tr;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(
        selectedPageIndex: 3,
        studentId: widget.studentId,
        enduserToStudentId: widget.enduserToStudentId,
      ),
      appBar: AppBar(
        title: Text('batch_details'.tr),
      ),
      body: studentDTOs1.isEmpty
          ? Center(
              child: Text(
                "please_add_child".tr,
                style: TextStyle(
                    color: CustomColors.colorPrimaryDark, fontSize: 20),
              ),
            )
          : Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Grade'.tr,
                          style: TextStyles.colorPrimaryboldtextstyle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          ':',
                          style: TextStyles.colorPrimaryboldtextstyle,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          standardName,
                          style: TextStyle(color: CustomColors.darkGray),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Batch'.tr,
                          style: TextStyles.colorPrimaryboldtextstyle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          ':',
                          style: TextStyles.colorPrimaryboldtextstyle,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          divisionName,
                          style: TextStyles.darkGraytextstyle,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
