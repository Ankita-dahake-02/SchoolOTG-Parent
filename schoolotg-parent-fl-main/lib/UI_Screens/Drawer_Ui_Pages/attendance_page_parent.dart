import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Attandence.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserToStudent.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranchToHoliday.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudenHoursForDivision.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudentInDivision.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Subject.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SubjectForDivision.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/TimeTable.dart';
import 'package:schoolotg_parent/Resource/colors.dart';
import 'package:schoolotg_parent/Resource/text_styles.dart';
import 'package:schoolotg_parent/Db_Operations/value_notifier.dart';
import 'package:schoolotg_parent/UI_Screens/Reusable_Widgets/custom_drawer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

// ignore: must_be_immutable
class AttendancePage extends StatefulWidget {
  int studentId;
  int enduserToStudentId;
  AttendancePage(this.studentId, this.enduserToStudentId);

  @override
  State<AttendancePage> createState() => AttendancePageState();
}

class AttendancePageState extends State<AttendancePage> {
  int userId = 0;
  int divisionId = 0;
  DateTime todays_date = DateTime.now();
  DateTime select_date = DateTime.utc(
      DateTime.now().year, DateTime.now().month, DateTime.now().day);
  CalendarFormat format_of_calender = CalendarFormat.month;
  String? currentMonth;
  List<EndUserToStudent?> endUserToStudentList = [];
  String divisionName = "";
  String childStatusMsg = "";
  bool displayAttendance = false;
  List<DateTime> holidayList = [];
  Map<DateTime, String> holidayShortDescList = {};
  List<DateTime> presentDaysList = [];
  List<DateTime> absentDaysList = [];
  String genre = "";
  String attendanceType = "";
  final monthWisePresentDaysCount = {};
  final monthWiseAbsentDaysCount = {};
  final presentDaysCount = "0";
  final absentDaysCount = "0";
  var totalDaysCount = 0;
  DateTime date1 = DateTime.now();
  DateTime date2 = DateTime.now();
  final INOUTlist = [];
  bool isSameDaySelected = true;
  String totalHours = "0 hr";
  List processTimeEntries = [];
  String selectedWeekday = "";
  List<Map> selectedDateSubjectWiseAttendanceList = [];
  late final VoidCallback _notifierListener;
  bool _isLoadingData = false;

  @override
  void initState() {
    super.initState();
    initiateAllMethods();
  }

  initiateAllMethods() async {
    _notifierListener = () {
      if (isAttendancePageNotifier.value == true && !_isLoadingData) {
        _isLoadingData = true;
        getDynamicData().then((_) {
          _isLoadingData = false;
        });
        isAttendancePageNotifier.value = false;
      }
    };
    isAttendancePageNotifier.addListener(_notifierListener);
    await getDynamicData();
  }

  @override
  void dispose() {
    super.dispose();
    isAttendancePageNotifier.removeListener(_notifierListener);
  }

  Future<void> getDynamicData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userId = (prefs.getInt('userId') ?? 0);
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    currentMonth = DateFormat("yyyy-MM").format(DateTime.now());
    holidayList.clear();
    presentDaysList.clear();
    absentDaysList.clear();
    monthWisePresentDaysCount.clear();
    monthWiseAbsentDaysCount.clear();
    endUserToStudentList =
        await database.endUserToStudentDao.getChildrenByParentId(userId);
    if (endUserToStudentList.isNotEmpty) {
      final EndUserToStudent? endUserToStudent = await database
          .endUserToStudentDao
          .getUserChildByChildIdndParentId(widget.studentId, userId);
      if (endUserToStudent != null) {
        if (endUserToStudent.verificationStatus == "REJECTED") {
          childStatusMsg = "your_child_request_has_been_rejected".tr;
          displayAttendance = false;
        } else if (endUserToStudent.verificationStatus == "PENDING") {
          childStatusMsg = "your_child_is_not_verified_yet".tr;
          displayAttendance = false;
        } else if (endUserToStudent.verificationStatus == "VERIFIED") {
          final List<StudentInDivision?> studentInDivisionList = await database
              .studentInDivisionDao
              .getStudentInDivisionByStudentId(widget.studentId);
          if (studentInDivisionList.isNotEmpty) {
            final StudentInDivision? studentInDivision =
                studentInDivisionList[0];
            if (studentInDivision != null) {
              displayAttendance = true;

              divisionId = studentInDivision.divisionId;
              final division = await database.divisionDao
                  .getGradeBatchByServerId(studentInDivision.divisionId);
              // divisionName & attendance Type
              if (division != null) {
                divisionName = division.name;
                attendanceType = division.divType;
                // print("attendancetype $attendanceType");
              }
              final standardOfScoolBranch = await database
                  .standardOfSchoolBranchDao
                  .getStandardOfScoolBranchByServerId(
                      studentInDivision.stdOfSbId);
              // genre
              if (standardOfScoolBranch != null) {
                genre = standardOfScoolBranch.genre;
                // print("genre $genre");
              }

              // holiday list logic----------------------------------------
              final Student? student = await database.studentDao
                  .getChildbyServerChildId(widget.studentId);
              if (student != null) {
                final List<SchoolBranchHoliday?> SchoolBranchHolidayList =
                    await database.schoolBranchHolidayDao
                        .getHolidaysBySchoolId(student.schoolBranchId);
                if (SchoolBranchHolidayList.isNotEmpty) {
                  for (final schoolBranchHoliday in SchoolBranchHolidayList) {
                    if (schoolBranchHoliday != null) {
                      final dateformate =
                          DateTime.parse(schoolBranchHoliday.day);
                      final dateTimeInUtc = DateTime.utc(
                          dateformate.year, dateformate.month, dateformate.day);
                      if (!holidayList.contains(dateTimeInUtc)) {
                        holidayList.add(dateTimeInUtc);
                      }
                      final shortDesc = schoolBranchHoliday.shortDesc;
                      holidayShortDescList
                          .addEntries({dateTimeInUtc: shortDesc}.entries);
                    }
                  }
                }
              }

              // attendance list logic----------------------------------------
              final studentAttendanceList = await database.attendanceDao
                  .getAttendanceByStudentIdAndDivisionId(
                      widget.studentId, studentInDivision.divisionId);
              if (studentAttendanceList.isNotEmpty) {
                if (genre == "DAYCARE" ||
                    genre == "ACTIVITY" ||
                    genre == "OTHER") {
                  final daycareAttendanceList = [];
                  var datetimemap = {};
                  daycareAttendanceList.clear();
                  for (final Attendance? attendance in studentAttendanceList) {
                    if (attendance != null) {
                      final dateformate = DateTime.parse(attendance.time);
                      final dateTimeInUtc = DateTime.utc(
                          dateformate.year, dateformate.month, dateformate.day);
                      final dateFormate =
                          DateFormat("yyyy-MM-dd").format(dateTimeInUtc);
                      datetimemap[dateFormate] = attendance.attendanceType;
                    }
                  }
                  datetimemap.forEach((date, status) {
                    final dateTimeParse = DateTime.parse(date);
                    final dateInUtc = DateTime.utc(dateTimeParse.year,
                        dateTimeParse.month, dateTimeParse.day);
                    if (status == "IN" || status == "OUT") {
                      presentDaysList.add(dateInUtc);
                    } else if (status == "ABSENT") {
                      absentDaysList.add(dateInUtc);
                    }
                  });
                  await OntapDaysForInOutAttendance(select_date);
                } else if (genre == "PRESCHOOL" ||
                    genre == "PRIMARY" ||
                    genre == "SECONDARY") {
                  for (final Attendance? attendance in studentAttendanceList) {
                    if (attendance != null) {
                      final dateformate = DateTime.parse(attendance.time);
                      final dateTimeInUtc = DateTime.utc(
                          dateformate.year, dateformate.month, dateformate.day);
                      if (attendance.attendanceType == "PRESENT") {
                        if (!presentDaysList.contains(dateTimeInUtc)) {
                          presentDaysList.add(dateTimeInUtc);
                        }
                      } else if (attendance.attendanceType == "ABSENT") {
                        if (!absentDaysList.contains(dateTimeInUtc)) {
                          absentDaysList.add(dateTimeInUtc);
                        }
                      }
                    }
                  }
                  await getDaysCountForDivisionWiseRegularAttendance();
                } else if (genre == "HIGHERSECONDARY" ||
                    genre == "DEGREE" ||
                    genre == "DIPLOMA" ||
                    genre == "TUTION" ||
                    genre == "CRASHCOURSE") {
                  final Map<String, List<String>> attendanceByDate = {};
                  for (final attendance in studentAttendanceList) {
                    if (attendance != null) {
                      final dateParsed = DateTime.parse(attendance.time);
                      final dateUtc = DateTime.utc(
                          dateParsed.year, dateParsed.month, dateParsed.day);
                      final formattedDate =
                          DateFormat("yyyy-MM-dd").format(dateUtc);
                      attendanceByDate.putIfAbsent(formattedDate, () => []);
                      attendanceByDate[formattedDate]!
                          .add(attendance.attendanceType);
                    }
                  }
                  attendanceByDate.forEach((dateStr, types) {
                    final date = DateTime.parse(dateStr);
                    final dateUtc =
                        DateTime.utc(date.year, date.month, date.day);
                    if (types.contains("PRESENT")) {
                      presentDaysList.add(dateUtc);
                    } else if (types.every((type) => type == "ABSENT")) {
                      absentDaysList.add(dateUtc);
                    }
                  });
                  await getAttendanceListForSubjectWiseRegularAttendance(
                      select_date);
                }
              }
            }
          }
        } else {
          childStatusMsg = "";
        }
      }
    } else {
      childStatusMsg = "please_add_child".tr;
    }
    setState(() {});
  }

  OntapDaysForInOutAttendance(DateTime SelectedDate) async {
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    if (presentDaysList.contains(SelectedDate) == true) {
      date1 = DateTime(SelectedDate.year, SelectedDate.month, SelectedDate.day);
      date2 = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);
      if (date2.isAtSameMomentAs(date1)) {
        isSameDaySelected = true;
        final formateddate = DateFormat("yyyy-MM-dd").format(SelectedDate);
        final List<Attendance?> attendanceInOutList =
            await database.attendanceDao.getAttendanceOfSelectedDate(
                widget.studentId, divisionId, formateddate);
        if (attendanceInOutList.isNotEmpty) {
          INOUTlist.clear();
          processTimeEntries.clear();
          String? lastIn;

          for (final attendance in attendanceInOutList) {
            if (attendance != null) {
              if (attendance.attendanceType == "IN" ||
                  attendance.attendanceType == "OUT") {
                final time = DateTime.parse(attendance.time);
                final localTime = time.toLocal();
                String formattedTime = DateFormat('hh:mm a').format(localTime);
                INOUTlist.add({attendance.attendanceType: formattedTime});
              }
            }
          }
          if (INOUTlist.isNotEmpty) {
            for (final Map entry in INOUTlist) {
              if (entry.containsKey("IN")) {
                lastIn = entry["IN"];
              } else if (entry.containsKey("OUT") && lastIn != null) {
                processTimeEntries.add({"IN": lastIn, "OUT": entry["OUT"]});
                lastIn = null;
              }
            }
            if (lastIn != null) {
              processTimeEntries.add({"IN": lastIn, "OUT": "00:00"});
            }
          }
        }
      } else {
        isSameDaySelected = false;
        if (widget.studentId != 0 && divisionId != 0) {
          final formattedSelectedDate =
              SelectedDate.toIso8601String().substring(0, 10);
          StudentHoursForDivision? studentHoursFordivision = await database
              .studentHoursForDivisionDao
              .getStuHoursForDivByDateAndStuIdDivId(
                  formattedSelectedDate, divisionId, widget.studentId);

          if (studentHoursFordivision != null) {
            int totalMinutes = studentHoursFordivision.numberOfHours;
            int hours = totalMinutes ~/ 60;
            int minutes = totalMinutes % 60;

            // Format with leading zeros
            String formattedHours = hours.toString().padLeft(2, '0');
            String formattedMinutes = minutes.toString().padLeft(2, '0');

            totalHours = "$formattedHours:$formattedMinutes";
          }
        }
      }
    } else {
      totalHours = "0 hrs";
    }
    setState(() {});
  }

  getDaysCountForDivisionWiseRegularAttendance() {
    if (presentDaysList.isNotEmpty) {
      for (final date in presentDaysList) {
        final dateFormate = DateFormat("yyyy-MM").format(date);
        if (monthWisePresentDaysCount.containsKey(dateFormate)) {
          monthWisePresentDaysCount[dateFormate] =
              monthWisePresentDaysCount[dateFormate] + 1;
        } else {
          monthWisePresentDaysCount[dateFormate] = 1;
        }
      }
      // print("monthWisePresentDaysCount $monthWisePresentDaysCount");
    }

    if (absentDaysList.isNotEmpty) {
      for (final date in absentDaysList) {
        final dateFormate = DateFormat("yyyy-MM").format(date);
        if (monthWiseAbsentDaysCount.containsKey(dateFormate)) {
          monthWiseAbsentDaysCount[dateFormate] =
              monthWiseAbsentDaysCount[dateFormate] + 1;
        } else {
          monthWiseAbsentDaysCount[dateFormate] = 1;
        }
      }
      // print("monthWiseAbsentDaysCount $monthWiseAbsentDaysCount");
    }
    if (monthWisePresentDaysCount[currentMonth] == null) {
      if (monthWiseAbsentDaysCount[currentMonth] == null) {
        totalDaysCount = 0;
      } else {
        totalDaysCount = monthWiseAbsentDaysCount[currentMonth];
      }
    } else if (monthWiseAbsentDaysCount[currentMonth] == null) {
      if (monthWisePresentDaysCount[currentMonth] == null) {
        totalDaysCount = 0;
      } else {
        totalDaysCount = monthWisePresentDaysCount[currentMonth];
      }
    } else if (monthWisePresentDaysCount[currentMonth] != null &&
        monthWiseAbsentDaysCount[currentMonth] != null) {
      totalDaysCount = monthWiseAbsentDaysCount[currentMonth] +
          monthWisePresentDaysCount[currentMonth];
    } else {
      totalDaysCount = 0;
    }
  }

  getAttendanceListForSubjectWiseRegularAttendance(
      DateTime SelectedDate) async {
    selectedDateSubjectWiseAttendanceList.clear();
    final database =
        await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
    selectedWeekday = DateFormat('EEE').format(SelectedDate).toUpperCase();
    final formattedSelectedDate =
        SelectedDate.toIso8601String().substring(0, 10);
    List<SubjectForDivision?> subjectForDivisionList = await database
        .subjectForDivisionDao
        .getListOfSubjectFromDivisionId(divisionId);
    if (subjectForDivisionList.isNotEmpty) {
      for (final subjectForDivision in subjectForDivisionList) {
        if (subjectForDivision != null) {
          Subject? subject = await database.subjectDao
              .getSubjectByServerId(subjectForDivision.subjectId);
          final List<Timetable?> listOfTimeTable = await database.timetableDao
              .getActiveDayWiseSubToGBBySubToGBAndDay(
                  subjectForDivision.serverId, selectedWeekday);
          if (listOfTimeTable.isNotEmpty) {
            for (final timetable in listOfTimeTable) {
              if (timetable != null) {
                Attendance? attendance = await database.attendanceDao
                    .getLastAttendanceRecordsBySelectedDateStuIdAndDivIdAndSubToDivId(
                        formattedSelectedDate,
                        widget.studentId,
                        divisionId,
                        subjectForDivision.serverId);
                if (subject != null &&
                    !subject.name.toUpperCase().contains('RECESS')) {
                  String formattedStartTime = DateFormat('hh:mm a')
                      .format(timetable.startTime.toLocal());
                  String formattedEndTime =
                      DateFormat('hh:mm a').format(timetable.endTime.toLocal());
                  selectedDateSubjectWiseAttendanceList.add({
                    "timeTableId": timetable.serverId,
                    "subjectForDivisionId": timetable.subjectForDivisionId,
                    "studentId": widget.studentId,
                    "dayOfWeek": timetable.dayOfWeek,
                    "subjectName": subject.name,
                    "attendanceType": attendance != null
                        ? attendance.attendanceType
                        : "Not marked",
                    "startTime": formattedStartTime,
                    "endTime": formattedEndTime,
                  });
                }
              }
            }
          }
        }
      }
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 248, 249, 250),
        drawer: CustomDrawer(
          selectedPageIndex: 1,
          studentId: widget.studentId,
          enduserToStudentId: widget.enduserToStudentId,
        ),
        appBar: AppBar(
          backgroundColor: CustomColors.colorPrimaryDark,
          title: Text(
            'attendance'.tr,
            style: TextStyles.whiteheadingtextstyle,
          ),
          actions: [
            Container(
              padding: EdgeInsets.all(5),
              margin: EdgeInsets.only(right: 5),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white),
              ),
              child: Text(
                divisionName,
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
              ),
            )
          ],
        ),
        body: SingleChildScrollView(
          child: Column(children: [
            Container(
              decoration: BoxDecoration(color: CustomColors.colorPrimaryDark),
              child: Column(
                children: [
                  TableCalendar(
                    firstDay: DateTime.utc(2000, 1, 1),
                    lastDay: DateTime.utc(2100, 12, 31),
                    focusedDay: todays_date,
                    calendarFormat: format_of_calender,
                    availableGestures: AvailableGestures.all,
                    calendarBuilders:
                        CalendarBuilders(headerTitleBuilder: (context, day) {
                      return Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: Text("Select Year"),
                                      content: Container(
                                        height: 300,
                                        width: 300,
                                        child: YearPicker(
                                          firstDate: DateTime(2000),
                                          lastDate: DateTime(2100),
                                          selectedDate: day,
                                          onChanged: (DateTime pickedYear) {
                                            setState(() {
                                              todays_date = DateTime(
                                                  pickedYear.year,
                                                  todays_date.month);
                                            });
                                            Navigator.pop(context);
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Text(
                                DateFormat.yMMMM().format(day),
                                style: TextStyles.whitebodytextstyle,
                              ),
                            ),
                            Container(
                              height: 40,
                              child: IconButton(
                                splashColor: Colors.grey,
                                iconSize: 40,
                                padding: EdgeInsets.only(
                                  right: 12,
                                  bottom: 15,
                                ),
                                icon: Icon(
                                  Icons.arrow_drop_up,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  setState(() {
                                    format_of_calender = format_of_calender ==
                                            CalendarFormat.month
                                        ? CalendarFormat.week
                                        : CalendarFormat.month;
                                  });
                                },
                              ),
                            ),
                          ]);
                    }, defaultBuilder: (context, date, focusedDay) {
                      if (displayAttendance) if (date.weekday ==
                              DateTime.saturday ||
                          date.weekday == DateTime.sunday) {
                        return customCellWidget(date, Colors.red);
                      } else if (holidayList.contains(date)) {
                        return customCellWidget(date, Colors.orange);
                      } else if (presentDaysList.contains(date)) {
                        return customCellWidget(date, Colors.green);
                      } else if (absentDaysList.contains(date)) {
                        return customCellWidget(date, Colors.red);
                      }
                    }),
                    rowHeight: 40,
                    headerStyle: HeaderStyle(
                        formatButtonVisible: false,
                        leftChevronIcon: Container(
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                              color: Color.fromARGB(255, 55, 106, 136),
                              borderRadius: BorderRadius.circular(12)),
                          child: Icon(
                            Icons.arrow_back,
                            color: Color.fromARGB(255, 241, 237, 237),
                            size: 18,
                            weight: 5,
                          ),
                        ),
                        rightChevronIcon: Container(
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                              color: Color.fromARGB(255, 55, 106, 136),
                              borderRadius: BorderRadius.circular(12)),
                          child: Icon(
                            Icons.arrow_forward,
                            color: Color.fromARGB(255, 241, 237, 237),
                            size: 18,
                          ),
                        )),
                    calendarStyle: CalendarStyle(
                      todayTextStyle: TextStyle(color: Colors.white),
                      selectedTextStyle: TextStyle(color: Colors.black),
                      defaultTextStyle: TextStyle(color: Colors.white),
                      weekendTextStyle: TextStyle(color: Colors.white),
                      disabledTextStyle: TextStyle(color: Colors.white),
                      outsideDaysVisible: false,
                      cellMargin: EdgeInsets.only(top: 7),
                      selectedDecoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: Colors.white,
                      ),
                      todayDecoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: Colors.grey,
                      ),
                    ),
                    daysOfWeekStyle: DaysOfWeekStyle(
                        dowTextFormatter: (date, locale) {
                          return DateFormat.E(locale).format(date)[0];
                        },
                        weekdayStyle: TextStyle(
                            color: const Color.fromARGB(255, 95, 145, 231)),
                        weekendStyle: TextStyle(
                            color: const Color.fromARGB(255, 109, 149, 218))),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        select_date = selectedDay;
                        todays_date = focusedDay;
                      });
                      if (genre == "DAYCARE" ||
                          genre == "ACTIVITY" ||
                          genre == "OTHER") {
                        OntapDaysForInOutAttendance(selectedDay);
                      }
                      if (genre == "HIGHERSECONDARY" ||
                          genre == "DEGREE" ||
                          genre == "DIPLOMA" ||
                          genre == "TUTION" ||
                          genre == "CRASHCOURSE") {
                        if (presentDaysList.contains(selectedDay) ||
                            absentDaysList.contains(selectedDay)) {
                          getAttendanceListForSubjectWiseRegularAttendance(
                              selectedDay);
                        } else if (select_date ==
                            DateTime.utc(DateTime.now().year,
                                DateTime.now().month, DateTime.now().day)) {
                          getAttendanceListForSubjectWiseRegularAttendance(
                              selectedDay);
                        }
                      }
                    },
                    selectedDayPredicate: (day) {
                      return isSameDay(select_date, day);
                    },
                    enabledDayPredicate: (date) {
                      return date.isBefore(DateTime.now());
                    },
                    onPageChanged: (focusedDay) {
                      todays_date = focusedDay;
                      currentMonth = DateFormat("yyyy-MM").format(focusedDay);
                      if (genre == "PRESCHOOL" ||
                          genre == "PRIMARY" ||
                          genre == "SECONDARY") {
                        getDaysCountForDivisionWiseRegularAttendance();
                      }
                      setState(() {});
                    },
                  ),
                  if (displayAttendance == true &&
                      attendanceType == "DIVISIONWISE" &&
                      (genre == "PRIMARY" ||
                          genre == "PRESCHOOL" ||
                          genre == "SECONDARY")) ...{
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        AttendanceCount('total_days'.tr,
                            totalDaysCount.toString(), Colors.lightBlue),
                        AttendanceCount(
                          'present_days'.tr,
                          monthWisePresentDaysCount[currentMonth] == null
                              ? "0"
                              : monthWisePresentDaysCount[currentMonth]
                                  .toString(),
                          Color.fromARGB(255, 89, 206, 149),
                        ),
                        AttendanceCount(
                            'absent_days'.tr,
                            monthWiseAbsentDaysCount[currentMonth] == null
                                ? "0"
                                : monthWiseAbsentDaysCount[currentMonth]
                                    .toString(),
                            Colors.red),
                      ],
                    )
                  }
                ],
              ),
            ),
            if (displayAttendance == false) ...{
              Center(
                child: Text(childStatusMsg),
              )
            } else ...{
              if (holidayList.contains(select_date)) ...{
                HolidayMsgContainer(
                    "Holiday: ${holidayShortDescList[select_date]}",
                    Colors.orange)
              } else if (select_date.weekday == DateTime.sunday ||
                  select_date.weekday == DateTime.saturday) ...{
                HolidayMsgContainer("holiday".tr, Colors.red)
              } else ...{
                if (attendanceType == "DIVISIONWISE" &&
                    (genre == "DAYCARE" ||
                        genre == "ACTIVITY" ||
                        genre == "OTHER")) ...{
                  if (presentDaysList.contains(select_date)) ...{
                    if (isSameDaySelected) ...{
                      INOUTAttendanceContainer(processTimeEntries)
                    } else ...{
                      INOUTStudentHoursContainer()
                    }
                  } else if (absentDaysList.contains(select_date)) ...{
                    divisionWiseRegularAttendanceContainer(
                        "absent".tr, Colors.red)
                  } else ...{
                    HolidayMsgContainer("attendance_not_marked".tr, Colors.red)
                  }
                } else if (attendanceType == "DIVISIONWISE" &&
                    (genre == "PRESCHOOL" ||
                        genre == "PRIMARY" ||
                        genre == "SECONDARY")) ...{
                  if (presentDaysList.contains(select_date)) ...{
                    divisionWiseRegularAttendanceContainer(
                        "present".tr, Color.fromARGB(255, 89, 206, 149))
                  } else if (absentDaysList.contains(select_date)) ...{
                    divisionWiseRegularAttendanceContainer(
                        "absent".tr, Colors.red)
                  } else ...{
                    HolidayMsgContainer("attendance_not_marked".tr, Colors.red)
                  }
                } else if (genre == "HIGHERSECONDARY" ||
                    genre == "DEGREE" ||
                    genre == "DIPLOMA" ||
                    genre == "TUTION" ||
                    genre == "CRASHCOURSE") ...{
                  if (select_date ==
                      DateTime.utc(DateTime.now().year, DateTime.now().month,
                          DateTime.now().day)) ...{
                    subjectWiseRegularAttendanceContainer()
                  } else ...{
                    if (presentDaysList.contains(select_date) ||
                        absentDaysList.contains(select_date)) ...{
                      subjectWiseRegularAttendanceContainer()
                    } else ...{
                      HolidayMsgContainer(
                          "attendance_not_marked".tr, Colors.red)
                    }
                  }
                } else
                  ...{}
              }
            }
          ]),
        ));
  }

// common widgets
  Widget customCellWidget(DateTime date, Color color) {
    return Padding(
      padding: EdgeInsets.only(bottom: 5),
      child: Text(
        date.day.toString(),
        style: TextStyle(color: color),
      ),
    );
  }

  Widget HolidayMsgContainer(String msg, Color color) {
    return Container(
      height: 150,
      width: double.infinity,
      margin: EdgeInsets.all(30),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: Center(
        child: Text(msg,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 18, color: color, fontWeight: FontWeight.w600)),
      ),
    );
  }

// In out attendance widgets
  Widget INOUTAttendanceContainer(List inoutList) {
    return Container(
        height: 300,
        margin: EdgeInsets.all(30),
        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 10,
            ),
            Text("reg_attend".tr, style: TextStyles.lightbluebodytextstyle),
            SizedBox(
              height: 30,
            ),
            Expanded(
              child: ListView.builder(
                  itemCount: inoutList.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                                child: Text(
                              "in_time".tr,
                              style: TextStyles.lightbluebodytextstyle,
                            )),
                            Text(
                              inoutList[index]["IN"],
                              style: TextStyles.lightbluebodytextstyle,
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                                child: Text(
                              "out_time".tr,
                              style: TextStyles.lightbluebodytextstyle,
                            )),
                            Text(
                              inoutList[index]["OUT"],
                              style: TextStyles.lightbluebodytextstyle,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                        )
                      ],
                    );
                  }),
            )
          ],
        ));
  }

  Widget INOUTStudentHoursContainer() {
    return Container(
        height: 150,
        margin: EdgeInsets.all(30),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("total_student_hours".tr,
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.lightBlue,
                      fontWeight: FontWeight.w600)),
              SizedBox(
                height: 10,
              ),
              Text(
                totalHours,
                style: TextStyle(
                    color: Colors.lightBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ));
  }

// division wise regular attendance widget
  Widget AttendanceCount(String dayType, String count, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(dayType,
            style: TextStyle(
                fontSize: 18, color: color, fontWeight: FontWeight.w600)),
        Text("$count",
            style: TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600))
      ],
    );
  }

  Widget divisionWiseRegularAttendanceContainer(
      String attendance, Color color) {
    return Container(
        height: 150,
        margin: EdgeInsets.all(30),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("reg_attend".tr, style: TextStyles.lightbluebodytextstyle),
              ],
            ),
            SizedBox(
              height: 30,
            ),
            Text(attendance,
                style: TextStyle(
                    fontSize: 18, color: color, fontWeight: FontWeight.w600)),
          ],
        ));
  }

  // subjectwise regular attendance container
  Widget subjectWiseRegularAttendanceContainer() {
    return Container(
        height: 300,
        margin: EdgeInsets.all(20),
        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Column(
          children: [
            SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("reg_attend".tr, style: TextStyles.lightbluebodytextstyle),
              ],
            ),
            SizedBox(
              height: 30,
            ),
            Expanded(
              child: ListView.builder(
                  itemCount: selectedDateSubjectWiseAttendanceList.length,
                  itemBuilder: (context, index) {
                    final newIndex = index + 1;
                    return Row(
                      children: [
                        Expanded(
                            flex: 2,
                            child: Text(
                              newIndex.toString() +
                                  "." +
                                  selectedDateSubjectWiseAttendanceList[index]
                                      ["subjectName"],
                              style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.lightBlue,
                                  fontWeight: FontWeight.w600),
                            )),
                        Expanded(
                          child: Text(
                            selectedDateSubjectWiseAttendanceList[index]
                                ["attendanceType"],
                            style: TextStyle(
                                fontSize: 16,
                                color:
                                    selectedDateSubjectWiseAttendanceList[index]
                                                ["attendanceType"] ==
                                            "PRESENT"
                                        ? Color.fromARGB(255, 89, 206, 149)
                                        : selectedDateSubjectWiseAttendanceList[
                                                    index]["attendanceType"] ==
                                                "ABSENT"
                                            ? Colors.red
                                            : Colors.lightBlue,
                                fontWeight: FontWeight.w600),
                          ),
                        )
                      ],
                    );
                  }),
            )
          ],
        ));
  }
}
