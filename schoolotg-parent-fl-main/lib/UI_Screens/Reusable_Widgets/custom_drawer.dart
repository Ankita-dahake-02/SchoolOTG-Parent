import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Db_Operations/value_notifier.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserToStudent.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudentInDivision.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/images.dart';
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/add_child.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/assign_role_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/attendance_page_parent.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/batch_details_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/fees_management_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/help_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/home_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/manage_child_page.dart';
import 'package:schoolotg_parent/UI_Screens/Drawer_Ui_Pages/settings_page.dart';
import 'package:schoolotg_parent/UI_Screens/Registration_Ui_Pages/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomDrawer extends StatefulWidget {
  final selectedPageIndex;
  final int studentId;
  final int enduserToStudentId;
  CustomDrawer(
      {required this.selectedPageIndex,
      required this.studentId,
      required this.enduserToStudentId});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  List<Student?> studentDTOs1 = [];
  List<EndUserToStudent?> enduserToStudentList = [];
  bool isExpanded = false;
  String? accountName;
  String profilePic = "";
  int userId = 0;
  late final VoidCallback _notifierListener;
  bool _isLoadingData = false;

  @override
  initState() {
    super.initState();
    _loadAlldataFromdb();
    _notifierListener = () {
      if (isNewCustomDrawerNotifier.value && !_isLoadingData) {
        _isLoadingData = true;
        _loadAlldataFromdb().then((_) {
          _isLoadingData = false;
        });
        isNewCustomDrawerNotifier.value = false;
      }
    };
    isNewCustomDrawerNotifier.addListener(_notifierListener);
  }

  @override
  void dispose() {
    super.dispose();
    isNewCustomDrawerNotifier.removeListener(_notifierListener);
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
        }
      }
    }
    accountName = (prefs.getString('name') ?? "");
    profilePic = (prefs.getString('ProfilePic') ?? "");
    setState(() {});
  }

  void _setSelectedStudent(int studentId, String name, String sotgCode,
      int enduserToStudentId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();

    final Student? student =
        await database.studentDao.getChildbyServerChildId(studentId);

    if (student != null) {
      await prefs.setInt('NewChildId', student.serverId);
      await prefs.setInt("EnduserToStuId", enduserToStudentId);
      await prefs.setString('name', name);
      await prefs.setString('ProfilePic', student.profilePic);
    }
    Navigator.pushAndRemoveUntil(context,
        MaterialPageRoute(builder: (context) => HomePage()), (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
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
            otherAccountsPictures:
                studentDTOs1.isNotEmpty && studentDTOs1.length <= 4
                    ? List<Widget>.generate(studentDTOs1.length, (index) {
                        final student = studentDTOs1[index];
                        final newendusertostudent = enduserToStudentList[index];
                        if (student != null &&
                            newendusertostudent != null &&
                            newendusertostudent.serverId !=
                                widget.enduserToStudentId) {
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
                                        style: TextStyles.textstylewithcolor,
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
                                                overflow: TextOverflow.ellipsis,
                                              )
                                            : Text(
                                                "${studentDTOs1[i]?.name}",
                                                style: TextStyles.textstyle1,
                                                overflow: TextOverflow.ellipsis,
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
                AddChildPage(widget.studentId, widget.enduserToStudentId),
                7,
                widget.selectedPageIndex),
            DrawerMenuItem(
                Icons.manage_accounts_rounded,
                'manage_child'.tr,
                ManageChildPage(
                    endUserToStudentId: widget.enduserToStudentId,
                    actualchildId: widget.studentId),
                8,
                widget.selectedPageIndex),
          ],
          if (!isExpanded) ...[
            DrawerMenuItem(
                Icons.home, 'home'.tr, HomePage(), 0, widget.selectedPageIndex),
            DrawerMenuItem(
                Icons.calendar_month,
                'attendance'.tr,
                AttendancePage(widget.studentId, widget.enduserToStudentId),
                1,
                widget.selectedPageIndex),
            DrawerMenuItem(
                Icons.currency_rupee_sharp,
                'fees_manage'.tr,
                FeesManagementPage(widget.studentId, widget.enduserToStudentId),
                2,
                widget.selectedPageIndex),
            DrawerMenuItem(
                Icons.info,
                'batch_details'.tr,
                BatchDetailsPage(widget.studentId, widget.enduserToStudentId),
                3,
                widget.selectedPageIndex),
            DrawerMenuItem(
                Icons.settings,
                'settings'.tr,
                SettingsPage(widget.studentId, widget.enduserToStudentId),
                4,
                widget.selectedPageIndex),
            DrawerMenuItem(
                Icons.person,
                'assign_role'.tr,
                AssignRolePage(widget.studentId, widget.enduserToStudentId),
                5,
                widget.selectedPageIndex),
            DrawerMenuItem(
                Icons.help,
                'help1'.tr,
                HelpPage(widget.studentId, widget.enduserToStudentId),
                6,
                widget.selectedPageIndex),
            SizedBox(
              height: 45,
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
    );
  }
}

class DrawerMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget destinationPage;
  final int index;
  final int selectedIndex;

  const DrawerMenuItem(this.icon, this.title, this.destinationPage, this.index,
      this.selectedIndex,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: index == selectedIndex
          ? const Color.fromARGB(255, 221, 221, 221)
          : Colors.white,
      margin: EdgeInsets.zero,
      child: SizedBox(
        height: 50,
        child: ListTile(
          leading: Icon(
            icon,
            color: CustomColors.darkblue,
            size: 25,
          ),
          title: Text(
            title,
            style: TextStyles.listtextstyle,
          ),
          onTap: () {
            Navigator.pop(context);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => destinationPage),
              (route) => route.isFirst,
            );
          },
        ),
      ),
    );
  }
}

String getEmailId(String name) {
  List<String> nameParts = name.toLowerCase().split(' ');
  String firstName = nameParts.first;
  String lastName = nameParts.length > 1 ? nameParts.last : '';
  return '$firstName$lastName@example.com';
}

String getInitials(String name) {
  List<String> nameParts = name.split(' ');
  String firstNameInitial =
      nameParts.first.isNotEmpty ? nameParts.first[0] : '';
  String lastNameInitial = nameParts.length > 1 && nameParts.last.isNotEmpty
      ? nameParts.last[0]
      : '';
  return '$firstNameInitial$lastNameInitial';
}

void displaySignoutDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      title: Text(
        'Are you sure,you want to logout?'.tr,
        style: TextStyles.greytextstyle,
        textAlign: TextAlign.center,
      ),
      actions: <Widget>[
        Column(
          children: [
            Divider(
              color: CustomColors.gray,
              height: 5,
              thickness: 1,
              indent: 0,
              endIndent: 0,
            ),
            ListTile(
              title: Text(
                'signout'.tr,
                style: TextStyles.colorPrimaryboldtextstyle,
                textAlign: TextAlign.center,
              ),
              onTap: () {
                onLogout(context);
              },
            ),
            Divider(
              color: CustomColors.white,
              height: 5,
              thickness: 1,
              indent: 0,
              endIndent: 0,
            ),
            ListTile(
              title: Text(
                'cancel'.tr,
                style: TextStyles.colorPrimaryboldtextstyle,
                textAlign: TextAlign.center,
              ),
              onTap: () {
                Navigator.of(context).pop(HomePage());
              },
            ),
          ],
        ),
      ],
    ),
  );
}

onLogout(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  List<String> subscribedTopicsList =
      prefs.getStringList('subscribedTopicsList') ?? [];
  if (subscribedTopicsList.isNotEmpty) {
    await Future.wait(subscribedTopicsList
        .map((topic) => unsubscribeChildTopicOnLogout(topic)));
  }
  await prefs.clear();
  await deleteAllTableRecords();
  Navigator.pushAndRemoveUntil(context,
      MaterialPageRoute(builder: (context) => LoginScreen()), (route) => false);
}

Future<void> unsubscribeChildTopicOnLogout(String topic) async {
  try {
    await FirebaseMessaging.instance.unsubscribeFromTopic(topic);
    print("Unsubscribed to topic: $topic");
  } catch (e) {
    print("Failed to Unsubscribed to topic: $e");
  }
}

deleteAllTableRecords() async {
  final database =
      await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
  try {
    await Future.wait([
      database.endUserDao.deleteAll(),
      database.endUserRoleDao.deleteAll(),
      database.endUserServiceDao.deleteAll(),
      database.studentDao.deleteAll(),
      database.endUserToStudentDao.deleteAll(),
      database.studentInDivisionDao.deleteAll(),
      database.schoolBranchDao.deleteAll(),
      database.schoolBranchTypeDao.deleteAll(),
      database.boardOfSchoolBranchDao.deleteAll(),
      database.schoolBranchHolidayDao.deleteAll(),
      database.boardDao.deleteAll(),
      database.standardDao.deleteAll(),
      database.standardOfSchoolBranchDao.deleteAll(),
      database.divisionDao.deleteAll(),
      database.divisionServiceDao.deleteAll(),
      database.subjectForDivisionDao.deleteAll(),
      database.timetableDao.deleteAll(),
      database.attendanceDao.deleteAll(),
      database.studentHoursForDivisionDao.deleteAll(),
      database.messageDao.deleteAll(),
      database.messageTypeDao.deleteAll(),
      database.attachmentDao.deleteAll(),
      database.messageToAttachmentDao.deleteAll(),
      database.detailsofcctvdao.deleteAll(),
      database.appInfoDao.deleteAll(),
      database.aboutUsDao.deleteAll(),
      database.infoForBeDao.deleteAll(),
      database.schoolBranchServiceDao.deleteAll(),
    ]);
  } catch (e) {
  } finally {
    database.close();
  }
}
