import 'dart:async';
import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Attandence.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Division.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserToStudent.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranch.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudentInDivision.dart';
import 'package:schoolotg_parent/Network/sotg_videoplaywidget.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/images.dart';
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/add_child.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/assign_role_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/attendance_page_parent.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/batch_details_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/fees_management_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/help_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/notification_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/settings_page.dart';
import 'package:schoolotg_parent/Resource/language_controller.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/manage_child_page.dart';
import 'package:schoolotg_parent/Db_Operations/insert_update_localdatabase.dart';
import 'package:schoolotg_parent/Db_Operations/value_notifier.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Student?> studentDTOs1 = [];
  List<EndUserToStudent?> enduserToStudentList = [];
  bool isExpanded = false;
  String? accountName = "";
  String sotgCode = '';
  int userId = 0;
  int childActualId = 0;
  String cctvServiceInfo = '';
  bool _isFetching = false;
  Timer? _timer;
  int enduserToStudentId = 0;
  String profilePic = "";
  String parentGetSyncApiLastSyncTime = "";
  bool isCctvAvailable = false;
  final deleteStulist = [];
  late final VoidCallback _notifierListener;
  bool _isLoadingData = false;

  @override
  void initState() {
    super.initState();
    initiateAllMethods();
  }

  void initiateAllMethods() async {
    await fetchEndUserApiData();
    await _loadAlldataFromdb();
    _timer = Timer.periodic(Duration(seconds: 45), (timer) {
      fetchEndUserApiData();
    });
    await _laodName();
    await getStudentInDivisionListFromdb();
    _notifierListener = () {
      if (isHomePageNotifier.value && !_isLoadingData) {
        _isLoadingData = true;
        _loadAlldataFromdb().then((_) {
          _isLoadingData = false;
        });
        isHomePageNotifier.value = false;
      }
    };
    isHomePageNotifier.addListener(_notifierListener);
  }

  Future<void> subscribeToTopic(String topic) async {
    try {
      await FirebaseMessaging.instance.subscribeToTopic(topic);
      print("Subscribed to topic: $topic");
    } catch (e) {
      print("Failed to subscribe to topic: $e");
    }
  }

  Future<void> getStudentInDivisionListFromdb() async {
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (enduserToStudentList.isNotEmpty) {
      for (final endUserToStudent in enduserToStudentList) {
        if (endUserToStudent != null &&
            endUserToStudent.verificationStatus == "VERIFIED") {
          final Student? student = await database.studentDao
              .getChildbyServerChildId(endUserToStudent.studentId);
          final StudentInDivision? studentInDivision = await database
              .studentInDivisionDao
              .getSingleStudentInDivisionByStudentId(
                  endUserToStudent.studentId);
          if (student != null && studentInDivision != null) {
            final int schoolId = student.schoolBranchId;
            final int stdOfSbId = studentInDivision.stdOfSbId;
            final int divisionId = studentInDivision.divisionId;
            final int childId = studentInDivision.studentId;
            if (schoolId != 0 &&
                stdOfSbId != 0 &&
                divisionId != 0 &&
                childId != 0) {
              final topic =
                  "school_${schoolId}_stdOfSbId_${stdOfSbId}_divisionId_${divisionId}_childId_${childId}";
              List<String> subscribedTopicsList =
                  prefs.getStringList('subscribedTopicsList') ?? [];
              if (!subscribedTopicsList.contains(topic)) {
                await subscribeToTopic(topic);
                subscribedTopicsList.add(topic);
                await prefs.setStringList(
                    'subscribedTopicsList', subscribedTopicsList);
              } else {
                // print("Already subscribed to topic: $topic");
              }
            }
          }
        }
      }
    }
  }

  Future<void> _loadAlldataFromdb() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = (prefs.getInt('userId') ?? 0);
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    studentDTOs1.clear();
    enduserToStudentList.clear();
    final List<EndUserToStudent?> endusertostudentlist =
        await database.endUserToStudentDao.getChildrenByParentId(userId);
    for (final endusertostudent in endusertostudentlist) {
      if (endusertostudent != null) {
        if (endusertostudent.verificationStatus != "DELETED") {
          enduserToStudentList.add(endusertostudent);
          final student = await database.studentDao
              .getChildbyServerChildId(endusertostudent.studentId);
          studentDTOs1.add(student);
        } else if (endusertostudent.verificationStatus == "DELETED") {
          deleteStulist.add(endusertostudent.studentId);
        }
      }
    }
    await getSyncStudentDataApi();
    if (childActualId != 0) {
      final EndUserToStudent? endUserToStudent = await database
          .endUserToStudentDao
          .getUserChildByChildIdndParentId(childActualId, userId);
      if (endUserToStudent != null) {
        if (endUserToStudent.verificationStatus == "VERIFIED") {
          final Student? selectedChild =
              await database.studentDao.getChildbyServerChildId(childActualId);
          final List<StudentInDivision?> studentInDivisionList = await database
              .studentInDivisionDao
              .getStudentInDivisionByStudentId(childActualId);
          if (studentInDivisionList.isNotEmpty) {
            final StudentInDivision? studentInDivision =
                studentInDivisionList[0];
            if (selectedChild != null && studentInDivision != null) {
              await prefs.setString('ProfilePic', selectedChild.profilePic);
              profilePic = (prefs.getString('ProfilePic') ?? "");
              final enduserCCTVservice = await database.endUserServiceDao
                  .checkCCTVAvaibalilityByStudent(studentInDivision.studentId);
              final divisionCCTVservice = await database.divisionServiceDao
                  .checkCCTVtAvaibalilityById(studentInDivision.divisionId);
              final scoolbranchCCTVservice = await database
                  .schoolBranchServiceDao
                  .checkCCTVAvaibalilityBySchoolId(
                      selectedChild.schoolBranchId);
              if (enduserCCTVservice != null &&
                  divisionCCTVservice != null &&
                  scoolbranchCCTVservice != null) {
                if (scoolbranchCCTVservice == false) {
                  cctvServiceInfo =
                      "cctv_service_is_disabled_by_your_school_branch".tr;
                } else {
                  if (divisionCCTVservice == false) {
                    cctvServiceInfo =
                        "cctv_service_is_disabled_by_your_division".tr;
                  } else {
                    if (enduserCCTVservice == false) {
                      cctvServiceInfo =
                          "cctv_service_is_disabled_for_the_selected_child".tr;
                    } else {
                      Division? division = await database.divisionDao
                          .getGradeBatchByServerId(
                              studentInDivision.divisionId);
                      if (division != null &&
                          division.divType == "DIVISIONWISE") {
                        final todays_date = DateTime(DateTime.now().year,
                            DateTime.now().month, DateTime.now().day);
                        final formateddate =
                            DateFormat("yyyy-MM-dd").format(todays_date);
                        final List<Attendance?> attendance_list = await database
                            .attendanceDao
                            .getAttendanceOfSelectedDate(childActualId,
                                studentInDivision.divisionId, formateddate);
                        if (attendance_list.isEmpty) {
                          cctvServiceInfo =
                              "Failed to display live CCTV. Missing attendance record"
                                  .tr;
                        } else if (attendance_list.isNotEmpty) {
                          final last_atten_record = attendance_list.last;
                          if (last_atten_record != null) {
                            if (last_atten_record.attendanceType == "OUT" ||
                                last_atten_record.attendanceType == "ABSENT") {
                              cctvServiceInfo =
                                  "Failed to display live CCTV. Child is not present"
                                      .tr;
                            } else if (last_atten_record.attendanceType ==
                                    "IN" ||
                                last_atten_record.attendanceType == "PRESENT") {
                              DateTime localInTime = DateFormat('hh:mm a')
                                  .parse(DateFormat('hh:mm a')
                                      .format(division.startDate.toLocal()));
                              ;
                              DateTime localOutTime = DateFormat('hh:mm a')
                                  .parse(DateFormat('hh:mm a')
                                      .format(division.endDate.toLocal()));

                              DateTime attendance_marked_time =
                                  DateFormat('hh:mm a').parse(
                                      DateFormat('hh:mm a').format(
                                          DateTime.parse(last_atten_record.time)
                                              .toLocal()));
                              bool isWithinTime = attendance_marked_time
                                      .isAfter(localInTime) &&
                                  attendance_marked_time.isBefore(localOutTime);
                              if (isWithinTime == false) {
                                cctvServiceInfo =
                                    "Failed to display live CCTV. Lecture not found in timetable"
                                        .tr;
                              } else {
                                cctvServiceInfo = "Live cctv has started".tr;
                                isCctvAvailable = true;
                              }
                            }
                          }
                        }
                      } else if (division != null &&
                          division == "SUBJECTWISE") {
                        if (studentInDivision.subjectForDivisionId != 0) {
                          // List<Timetable?> listOfTimeTable = await database
                          //     .daywisesubtogbdao
                          //     .getDayWiseSubToGBBySubToGB(
                          //         studentInDivision.subjectForDivisionId);
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        } else if (endUserToStudent.verificationStatus == "PENDING") {
          cctvServiceInfo = "your_child_is_not_verified_yet".tr;
        } else if (endUserToStudent.verificationStatus == "REJECTED") {
          cctvServiceInfo = "your_child_request_has_been_rejected".tr;
        } else if (endUserToStudent.verificationStatus == "DELETED") {
          cctvServiceInfo = "your_child_request_has_been_deleted".tr;
        }
      }
    }
    setState(() {});
  }

  Future<void> _laodName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = (prefs.getInt('userId') ?? 0);
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    if (studentDTOs1.isNotEmpty) {
      final firstChild = studentDTOs1[0];
      if (firstChild != null) {
        final initialAccountname = firstChild.name;
        final intialChildProfilePic = firstChild.profilePic;
        var initialEnduserToStudentId = 0;
        final endusertostudent = await database.endUserToStudentDao
            .getUserChildByChildIdndParentId(firstChild.serverId, userId);
        if (endusertostudent != null) {
          initialEnduserToStudentId = endusertostudent.serverId;
        }
        final EndUserToStudent? endUserToStudent = await database
            .endUserToStudentDao
            .getUserChildByServerId(initialEnduserToStudentId);
        if (endUserToStudent != null) {
          final initialChildId = endUserToStudent.studentId;
          setState(() {
            accountName = (prefs.getString('name') ?? initialAccountname);
            profilePic =
                (prefs.getString('ProfilePic') ?? intialChildProfilePic);
            childActualId = prefs.getInt('NewChildId') ?? initialChildId;
            enduserToStudentId =
                prefs.getInt("EnduserToStuId") ?? initialEnduserToStudentId;
          });
        }
      }
    } else if (studentDTOs1.isEmpty) {
      setState(() {
        childActualId = 0;
        enduserToStudentId = 0;
      });
    }
    await _loadAlldataFromdb();
  }

  void _setSelectedStudent(int studentId, String name, String sotgCode,
      int enduserToStudentId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    await prefs.setString('name', name);
    final Student? student =
        await database.studentDao.getChildbyServerChildId(studentId);
    await prefs.setInt("EnduserToStuId", enduserToStudentId);
    if (student != null) {
      await prefs.setInt('NewChildId', student.serverId);
      await prefs.setString('ProfilePic', student.profilePic);
    }
    await _laodName();
    Navigator.pop(context);
  }

  getSyncStudentDataApi() async {
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final idToken = (prefs.getString('idToken') ?? "");
    userId = (prefs.getInt('userId') ?? 0);
    if (enduserToStudentList.isNotEmpty) {
      for (final enduserToStudent in enduserToStudentList) {
        if (enduserToStudent != null &&
            enduserToStudent.verificationStatus == "VERIFIED") {
          final StudentInDivision? studentInDivision = await database
              .studentInDivisionDao
              .getSingleStudentInDivisionByStudentId(
                  enduserToStudent.studentId);
          if (studentInDivision == null) {
            try {
              final getSyncStudentDataApiUrl =
                  "http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-users/get-student-data/${enduserToStudent.studentId}?parentId=$userId";
              final headers = {
                'Authorization': 'Bearer $idToken',
                'Content-Type': 'application/json',
              };
              final response = await http.get(
                Uri.parse(getSyncStudentDataApiUrl),
                headers: headers,
              );
              if (response.statusCode == 200) {
                final Map<String, dynamic> responseBody =
                    jsonDecode(response.body);
                final Map<String, dynamic> syncDataKey =
                    jsonDecode(responseBody["syncData"]);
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
                await syncData<SchoolBranch>(
                  dtoList: [syncDataKey["schoolBranchDTO"]],
                  dtoName: "listOfSchoolBranchDTOs",
                  getByServerId:
                      database.schoolBranchDao.getSchoolByServerSchoolId,
                  insertEntity: database.schoolBranchDao.insertSchool,
                  updateEntity: database.schoolBranchDao.updateSchool,
                  fromJson: SchoolBranch.fromJson,
                  entityName: "SchoolBranch",
                );
                await insertAndUpdateIntoLocalTables(syncDataKey);
              }
            } catch (e) {
              print(e);
            }
          }
        }
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    isHomePageNotifier.removeListener(_notifierListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              UserAccountsDrawerHeader(
                accountName: accountName != null
                    ? Text(accountName ?? "")
                    : SizedBox.shrink(),
                accountEmail: accountName != null
                    ? Text(getEmailId(accountName ?? ""))
                    : SizedBox.shrink(),
                currentAccountPicture: accountName != null
                    ? profilePic == ""
                        ? CircleAvatar(
                            child: Text(getInitials(accountName ?? "")),
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.blue,
                          )
                        : CircleAvatar(
                            backgroundImage: NetworkImage(profilePic),
                          )
                    : SizedBox.shrink(),
                decoration: BoxDecoration(
                    image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(Images.sidebar_bg),
                )),
                otherAccountsPictures: studentDTOs1.isNotEmpty &&
                        studentDTOs1.length <= 4
                    ? List<Widget>.generate(studentDTOs1.length, (index) {
                        final student = studentDTOs1[index];
                        final newendusertostudent = enduserToStudentList[index];
                        if (student != null &&
                            newendusertostudent != null &&
                            newendusertostudent.serverId !=
                                enduserToStudentId) {
                          return GestureDetector(
                            onTap: () {
                              return _setSelectedStudent(
                                student.serverId,
                                student.name,
                                student.sotgCode,
                                newendusertostudent.serverId,
                              );
                            },
                            child: CircleAvatar(
                              child: student.profilePic == ""
                                  ? Text(getInitials(student.name))
                                  : CircleAvatar(
                                      backgroundImage:
                                          NetworkImage(student.profilePic),
                                    ),
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.blue,
                            ),
                          );
                        } else {
                          return SizedBox.shrink();
                        }
                      })
                    : [],
                onDetailsPressed: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
              ),
              if (isExpanded) ...[
                studentDTOs1.isNotEmpty
                    ? Column(
                        children: [
                          for (int i = 0; i < studentDTOs1.length; i++) ...{
                            if (enduserToStudentList.isNotEmpty &&
                                i < enduserToStudentList.length &&
                                enduserToStudentList[i] != null &&
                                studentDTOs1[i] != null) ...{
                              Card(
                                elevation: 0,
                                color: studentDTOs1[i]?.name == accountName
                                    ? const Color.fromARGB(255, 221, 221, 221)
                                    : Colors.white,
                                margin: EdgeInsets.zero,
                                child: SizedBox(
                                  height: 50,
                                  child: ListTile(
                                    selected: true,
                                    leading: studentDTOs1[i]?.profilePic == ""
                                        ? Image.asset(
                                            Images.profile,
                                            height: 30,
                                          )
                                        : CircleAvatar(
                                            radius: 17,
                                            backgroundImage: NetworkImage(
                                              studentDTOs1[i]!.profilePic,
                                            ),
                                          ),
                                    title: enduserToStudentList[i]
                                                ?.verificationStatus ==
                                            'PENDING'
                                        ? Text(
                                            "${studentDTOs1[i]?.name} (PENDING)",
                                            style:
                                                TextStyles.textstylewithcolor,
                                            overflow: TextOverflow.ellipsis,
                                          )
                                        : enduserToStudentList[i]
                                                    ?.verificationStatus ==
                                                "REJECTED"
                                            ? Text(
                                                "${studentDTOs1[i]?.name} (REJECTED)",
                                                style: TextStyles
                                                    .textstylewithredcolor,
                                                overflow: TextOverflow.ellipsis,
                                              )
                                            : enduserToStudentList[i]
                                                        ?.verificationStatus ==
                                                    "DELETED"
                                                ? Text(
                                                    "${studentDTOs1[i]?.name}(DELETED)",
                                                    style: TextStyles
                                                        .textstylewithredcolor,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  )
                                                : Text(
                                                    "${studentDTOs1[i]?.name}",
                                                    style:
                                                        TextStyles.textstyle1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                    onTap: () {
                                      final student = studentDTOs1[i];
                                      final newendusertostudent =
                                          enduserToStudentList[i];
                                      if (student != null &&
                                          newendusertostudent != null) {
                                        _setSelectedStudent(
                                          student.serverId,
                                          student.name,
                                          student.sotgCode,
                                          newendusertostudent.serverId,
                                        );
                                      }
                                    },
                                  ),
                                ),
                              )
                            } else ...{
                              SizedBox.shrink()
                            }
                          }
                        ],
                      )
                    : SizedBox.shrink(),
                DrawerMenuItem(
                  Icons.person_add_alt_1,
                  'add_child'.tr,
                  AddChildPage(childActualId, enduserToStudentId),
                  7,
                  0,
                ),
                DrawerMenuItem(
                    Icons.manage_accounts_rounded,
                    'manage_child'.tr,
                    ManageChildPage(
                        endUserToStudentId: enduserToStudentId,
                        actualchildId: childActualId),
                    8,
                    0),
              ],
              if (!isExpanded) ...[
                DrawerMenuItem(Icons.home, 'home'.tr, HomePage(), 0, 0),
                DrawerMenuItem(Icons.calendar_month, 'attendance'.tr,
                    AttendancePage(childActualId, enduserToStudentId), 1, 0),
                DrawerMenuItem(
                    Icons.currency_rupee_sharp,
                    'fees_manage'.tr,
                    FeesManagementPage(childActualId, enduserToStudentId),
                    2,
                    0),
                DrawerMenuItem(Icons.info, 'batch_details'.tr,
                    BatchDetailsPage(childActualId, enduserToStudentId), 3, 0),
                DrawerMenuItem(Icons.settings, 'settings'.tr,
                    SettingsPage(childActualId, enduserToStudentId), 4, 0),
                DrawerMenuItem(Icons.person, 'assign_role'.tr,
                    AssignRolePage(childActualId, enduserToStudentId), 5, 0),
                DrawerMenuItem(Icons.help, 'help1'.tr,
                    HelpPage(childActualId, enduserToStudentId), 6, 0),
                SizedBox(
                  height: 40,
                  child: ListTile(
                    leading: Icon(
                      Icons.logout,
                      color: CustomColors.darkblue,
                      size: 25,
                    ),
                    title: Text(
                      "signout".tr,
                      style: TextStyles.listtextstyle,
                    ),
                    onTap: () {
                      displaySignoutDialog(context);
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
        appBar: AppBar(
            title: Text('home'.tr),
            bottom: TabBar(
              tabs: [
                Tab(
                  child: Text(
                    studentDTOs1.isEmpty ? 'school'.tr : 'cctv'.tr,
                    style: TextStyles.whitetextstyle,
                  ),
                ),
                Tab(
                  child: Text(
                    'Notification'.tr,
                    style: TextStyles.whitetextstyle,
                  ),
                ),
              ],
            ),
            actions: [
              PopupMenuButton<String>(
                icon: Icon(
                  Icons.more_vert,
                  size: 25,
                ),
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  PopupMenuItem<String>(
                    padding: EdgeInsets.zero,
                    height: 1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text(
                                    'choose_language'.tr,
                                    textAlign: TextAlign.center,
                                  ),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      _buildLanguageOption(context, 'English'),
                                      _buildLanguageOption(context, 'मराठी'),
                                      _buildLanguageOption(context, 'हिन्दी'),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Text(
                            'choose_language'.tr,
                            style: TextStyles.blacktextstyle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ]),
        body: _isFetching
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(
                      height: 10,
                    ),
                    Text("Loading data. please wait...")
                  ],
                ),
              )
            : studentDTOs1.isEmpty
                ? Center(
                    child: Text(
                      "please_add_child".tr,
                      style: TextStyle(
                          color: CustomColors.colorPrimaryDark, fontSize: 20),
                    ),
                  )
                : TabBarView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 50,
                            ),
                            isCctvAvailable
                                ? Play(
                                    cameras: [
                                      {
                                        'ip':
                                            'wss://test.antmedia.io/WebRTCAppEE/websocket',
                                        'id': 'streamId_LpsgFoB2E'
                                      },
                                      {
                                        'ip':
                                            'wss://test.antmedia.io/WebRTCAppEE/websocket',
                                        'id': 'streamId_LpsgFoB2E'
                                      }
                                    ],
                                    userscreen: false,
                                  )
                                //  VideoPlayerScreen()
                                : Image.asset(
                                    Images.no_cctv,
                                    height: 130,
                                  ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              cctvServiceInfo,
                              style: TextStyle(),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      NotificationPage(childActualId)
                    ],
                  ),
      ),
    );
  }

  Widget _buildLanguageOption(BuildContext context, String language) {
    return ListTile(
      title: Text(language),
      onTap: () {
        Get.find<LanguageController>()
            .changeLanguage(getLanguageCode(language));
        Navigator.pop(context);
        Navigator.pop(context);
      },
    );
  }

  String getLanguageCode(String language) {
    switch (language) {
      case 'English':
        return 'en';
      case 'मराठी':
        return 'mr';
      case 'हिन्दी':
        return 'hi';
      default:
        return 'en';
    }
  }

  String getCurrentUtcTime() {
    return "${DateTime.now().toUtc().toIso8601String().split(".")[0]}Z";
  }

  Future<void> fetchEndUserApiData() async {
    if (_isFetching) return;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final mobileNo = (prefs.getString('enduserMobileNo') ?? "");
    final idToken = (prefs.getString('idToken') ?? "");
    userId = (prefs.getInt('userId') ?? 0);
    final isAllDataFetched = (prefs.getBool('isAllDataFetched') ?? false);
    if (isAllDataFetched == false) {
      setState(() {
        _isFetching = true;
      });
      try {
        final url =
            "http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-users/get-sync-data/$mobileNo?roleType=1";
        final headers = {
          'Authorization': 'Bearer $idToken',
          'Content-Type': 'application/json',
        };
        final response = await http.get(
          Uri.parse(url),
          headers: headers,
        );
        if (response.statusCode == 200) {
          final Map<String, dynamic> responseBody = jsonDecode(response.body);
          final Map<String, dynamic> syncDataKey =
              jsonDecode(responseBody["syncData"]);
          await insertAndUpdateIntoLocalTables(syncDataKey);
          await prefs.setBool('isAllDataFetched', true);
          await prefs.setString(
              "parentGetSyncApiLastSyncTime", getCurrentUtcTime());
        }
      } catch (e) {
        print(e.toString());
      } finally {
        setState(() {
          _isFetching = false;
        });
      }
    } else if (isAllDataFetched == true) {
      parentGetSyncApiLastSyncTime =
          (prefs.getString('parentGetSyncApiLastSyncTime') ??
              getCurrentUtcTime());
      final now = DateTime.now().toUtc();
      DateTime time = DateTime.parse(parentGetSyncApiLastSyncTime);
      if (now.difference(time).inSeconds < 40) {
        print("Skipping fetch, called too soon.");
        return;
      } else {
        try {
          print(
              "parentGetSyncApiLastSyncTime---${DateTime.parse(parentGetSyncApiLastSyncTime).toLocal()}");
          final url =
              "http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-users/get-sync-data/$mobileNo?roleType=1&lastSyncTime=$parentGetSyncApiLastSyncTime";
          final headers = {
            'Authorization': 'Bearer $idToken',
            'Content-Type': 'application/json',
          };
          final response = await http.get(
            Uri.parse(url),
            headers: headers,
          );
          if (response.statusCode == 200) {
            final Map<String, dynamic> responseBody = jsonDecode(response.body);
            final Map<String, dynamic> syncDataKey =
                jsonDecode(responseBody["syncData"]);
            await insertAndUpdateIntoLocalTables(syncDataKey);
            await prefs.setBool('isAllDataFetched', true);
            await prefs.setString(
                "parentGetSyncApiLastSyncTime", getCurrentUtcTime());
          }
        } catch (e) {
          print(e.toString());
        }
      }
    }
  }
}
