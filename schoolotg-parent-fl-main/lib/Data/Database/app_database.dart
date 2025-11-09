import 'dart:async';
import 'package:floor_annotation/floor_annotation.dart' as floor_annotation;
import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/AboutUsDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/AppInfoDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/AppSettingDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/AttachmentDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/AttendanceDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/StudentInDivisionDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/BoardDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/BoardofSchoolBranchDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/StudentDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/TimetableDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/DetailsofCCTvDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/DivisionServiceDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/EndUserDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/EndUserToStudentDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/EndUserRoleDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/EndUserServiceDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/DivisionDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/StandardDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/SchoolBranchHolidayDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/InfoForBeDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/MessageAttachmentDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/MessageDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/MessageTypeDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/SchoolBranchDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/SchoolBranchServiceDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/StandardOfSchoolBranchDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/SchoolBranchTypeDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/StudentHoursForDivisionDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/SubjectDao.dart';
import 'package:schoolotg_parent/Data/Database/Dao_Classes/SubjectForDivisionDao.dart';
import 'package:schoolotg_parent/Data/Database/dateconverter.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/AboutUs.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/AppInfo.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/AppSetting.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Attachmet.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Attandence.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Board.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/BoardofSchoolBranch.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/DetailsofCCTvStreaming.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Division.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/DivisionService.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUser.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserRole.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserService.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserToStudent.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/InfoForBe.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Message.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/MessageToAttachement.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/MessageType.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranch.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranchService.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranchToHoliday.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranchType.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StandardofSchoolBranch.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Standart.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudenHoursForDivision.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudentInDivision.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Subject.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SubjectForDivision.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/TimeTable.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
part 'app_database.g.dart';

// the generated code will be here
@TypeConverters([DateTimeConverter])
@floor_annotation.Database(version: 1, entities: [
  EndUser,
  EndUserRole,
  EndUserService,
  Student,
  EndUserToStudent,
  StudentInDivision,
  SchoolBranch,
  SchoolBranchType,
  BoardOfSchoolBranch,
  SchoolBranchHoliday,
  Board,
  Standard,
  StandardOfSchoolBranch,
  Division,
  DivisionService,
  Subject,
  SubjectForDivision,
  Timetable,
  Attendance,
  StudentHoursForDivision,
  Messages,
  MessageType,
  Attachment,
  MessageToAttachment,
  DetailsCctvForStreaming,
  AboutUs,
  InfoForBe,
  SchoolBranchService,
  AppInfo,
  AppSetting,
])
abstract class AppDatabase extends FloorDatabase {
  EndUserDao get endUserDao;
  EndUserRoleDao get endUserRoleDao;
  EndUserServiceDao get endUserServiceDao;
  StudentDao get studentDao;
  EndUserToStudentDao get endUserToStudentDao;
  StudentInDivisionDao get studentInDivisionDao;
  SchoolBranchDao get schoolBranchDao;
  SchoolBranchTypeDao get schoolBranchTypeDao;
  BoardOfSchoolBranchDao get boardOfSchoolBranchDao;
  SchoolBranchHolidayDao get schoolBranchHolidayDao;
  BoardDao get boardDao;
  StandardDao get standardDao;
  StandardOfSchoolBranchDao get standardOfSchoolBranchDao;
  DivisionDao get divisionDao;
  DivisionServiceDao get divisionServiceDao;
  SubjectDao get subjectDao;
  SubjectForDivisionDao get subjectForDivisionDao;
  TimetableDao get timetableDao;
  AttendanceDao get attendanceDao;
  StudentHoursForDivisionDao get studentHoursForDivisionDao;
  MessageDao get messageDao;
  MessageTypeDao get messageTypeDao;
  AttachmentDao get attachmentDao;
  MessageToAttachmentDao get messageToAttachmentDao;
  DetailsofcctvDao get detailsofcctvdao;
  AboutUsDao get aboutUsDao;
  InfoForBeDao get infoForBeDao;
  SchoolBranchServiceDao get schoolBranchServiceDao;
  AppInfoDao get appInfoDao;
  AppSettingDao get appSettingDao;
}
