import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/AboutUs.dart';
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
import 'package:schoolotg_parent/Db_Operations/value_notifier.dart';
import 'package:shared_preferences/shared_preferences.dart';

insertAndUpdateIntoLocalTables(Map<String, dynamic> syncDataKey) async {
  final database =
      await $FloorAppDatabase.databaseBuilder('sotg_parent.db').build();
  // -----------------------------1)endUserDTO
  await syncData<EndUser>(
    dtoList: [syncDataKey["endUserDTO"]],
    dtoName: "endUserDTO",
    getByServerId: database.endUserDao.getUserByServerUserId,
    insertEntity: database.endUserDao.insertUser,
    updateEntity: database.endUserDao.updateEndUser,
    fromJson: EndUser.fromJson,
    entityName: "EndUser",
  );
  // -----------------------------2)endUserRoleDTOs
  await syncData<EndUserRole>(
    dtoList: syncDataKey["endUserRoleDTOs"],
    dtoName: "listOfEndndUserRoleDTOs",
    getByServerId: database.endUserRoleDao.getUserRoleByServerId,
    insertEntity: database.endUserRoleDao.insertUserRole,
    updateEntity: database.endUserRoleDao.updateUserRole,
    fromJson: EndUserRole.fromJson,
    entityName: "EndUserRole",
  );

  // -----------------------------3)endUserServiceDTOs

  await syncData<EndUserService>(
    dtoList: syncDataKey["endUserServiceDTOs"],
    dtoName: "listOfEndUserServiceDTOs",
    getByServerId: database.endUserServiceDao.getUserRoleByServerId,
    insertEntity: database.endUserServiceDao.insertEndUserService,
    updateEntity: database.endUserServiceDao.updateEndUserService,
    fromJson: EndUserService.fromJson,
    entityName: "EndUserService",
  );

  // -----------------------------4)studentDTOs
  await syncData<Student>(
    dtoList: syncDataKey["studentDTOs"],
    dtoName: "listOfStudentDTOs",
    getByServerId: database.studentDao.getChildbyServerChildId,
    insertEntity: database.studentDao.insertChild,
    updateEntity: database.studentDao.updateChild,
    fromJson: Student.fromJson,
    entityName: "Student",
  );

  // -----------------------------5)endUserToStudentDTOs
  await syncData<EndUserToStudent>(
    dtoList: syncDataKey["endUserToStudentDTOs"],
    dtoName: "listOfEndUserToStudentDTOs",
    getByServerId: database.endUserToStudentDao.getUserChildByServerId,
    insertEntity: database.endUserToStudentDao.insertUserChild,
    updateEntity: database.endUserToStudentDao.updateUserChild,
    fromJson: EndUserToStudent.fromJson,
    entityName: "EndUserToStudent",
  );

  // -----------------------------6)studentInDivisionDTOs
  await syncData<StudentInDivision>(
    dtoList: syncDataKey["studentInDivisionDTOs"],
    dtoName: "listOfStudentInDivisionDTOs",
    getByServerId: database.studentInDivisionDao.getBatchTransactionByServerId,
    insertEntity: database.studentInDivisionDao.insertBatchTransaction,
    updateEntity: database.studentInDivisionDao.updateBatchTransaction,
    fromJson: StudentInDivision.fromJson,
    entityName: "StudentInDivision",
  );

  // -----------------------------7)schoolFranchiseDTOs

  // -----------------------------8)schoolBranchDTOs
  await syncData<SchoolBranch>(
    dtoList: syncDataKey["schoolBranchDTOs"],
    dtoName: "listOfSchoolBranchDTOs",
    getByServerId: database.schoolBranchDao.getSchoolByServerSchoolId,
    insertEntity: database.schoolBranchDao.insertSchool,
    updateEntity: database.schoolBranchDao.updateSchool,
    fromJson: SchoolBranch.fromJson,
    entityName: "SchoolBranch",
  );

  // -----------------------------9)schoolBranchTypeDTOs
  await syncData<SchoolBranchType>(
    dtoList: syncDataKey["schoolBranchTypeDTOs"],
    dtoName: "listOfschoolBranchTypeDTOs",
    getByServerId: database.schoolBranchTypeDao.getSchoolTypeByServerId,
    insertEntity: database.schoolBranchTypeDao.insertSchoolType,
    updateEntity: database.schoolBranchTypeDao.updateSchoolType,
    fromJson: SchoolBranchType.fromJson,
    entityName: "SchoolBranchType",
  );

  // -----------------------------10)boardOfSchoolBranchDTOs
  await syncData<BoardOfSchoolBranch>(
    dtoList: syncDataKey["boardOfSchoolBranchDTOs"],
    dtoName: "listOfboardOfSchoolBranchDTOs",
    getByServerId:
        database.boardOfSchoolBranchDao.getBoardOfSchoolBranchByServerId,
    insertEntity: database.boardOfSchoolBranchDao.insertBoardOfSchoolBranch,
    updateEntity: database.boardOfSchoolBranchDao.updateBoardOfSchoolBranch,
    fromJson: BoardOfSchoolBranch.fromJson,
    entityName: "BoardOfSchoolBranch",
  );

  // -----------------------------11)schoolBranchToPaymentAgreementDTOs
  // final listOfschoolBranchToPaymentAgreementDTOs =
  //     syncDataKey["schoolBranchToPaymentAgreementDTOs"];

  // -----------------------------12)schoolBranchHolidayDTOs
  await syncData<SchoolBranchHoliday>(
    dtoList: syncDataKey["schoolBranchHolidayDTOs"],
    dtoName: "listOfSchoolBranchHolidayDTOs",
    getByServerId: database.schoolBranchHolidayDao.getHolidayByServerId,
    insertEntity: database.schoolBranchHolidayDao.insertHoliday,
    updateEntity: database.schoolBranchHolidayDao.updateHoliday,
    fromJson: SchoolBranchHoliday.fromJson,
    entityName: "SchoolBranchHoliday",
  );

  // -----------------------------13)boardDTOs
  await syncData<Board>(
    dtoList: syncDataKey["boardDTOs"],
    dtoName: "listOfboardDTOs",
    getByServerId: database.boardDao.getBoardByServerId,
    insertEntity: database.boardDao.insertBoard,
    updateEntity: database.boardDao.updateBoard,
    fromJson: Board.fromJson,
    entityName: "Board",
  );

  // -----------------------------14)standardDTOs
  await syncData<Standard>(
    dtoList: syncDataKey["standardDTOs"],
    dtoName: "listOfstandardDTOs",
    getByServerId: database.standardDao.getGradeByServerId,
    insertEntity: database.standardDao.insertGrades,
    updateEntity: database.standardDao.updateGrade,
    fromJson: Standard.fromJson,
    entityName: "Standard",
  );

  // -----------------------------15)standardOfSchoolBranchDTOs
  await syncData<StandardOfSchoolBranch>(
    dtoList: syncDataKey["standardOfSchoolBranchDTOs"],
    dtoName: "listOfstandardOfSchoolBranchDTOs",
    getByServerId:
        database.standardOfSchoolBranchDao.getStandardOfScoolBranchByServerId,
    insertEntity: database.standardOfSchoolBranchDao.insertSchoolGrade,
    updateEntity: database.standardOfSchoolBranchDao.updateSchoolGrade,
    fromJson: StandardOfSchoolBranch.fromJson,
    entityName: "StandardOfSchoolBranch",
  );

  // -----------------------------16)divisionDTOs
  await syncData<Division>(
    dtoList: syncDataKey["divisionDTOs"],
    dtoName: "listOfdivisionDTOs",
    getByServerId: database.divisionDao.getGradeBatchByServerId,
    insertEntity: database.divisionDao.insertgradeBatch,
    updateEntity: database.divisionDao.updateGradeBatch,
    fromJson: Division.fromJson,
    entityName: "Division",
  );

  // -----------------------------17)divisionServiceDTOs
  await syncData<DivisionService>(
    dtoList: syncDataKey["divisionServiceDTOs"],
    dtoName: "listOfDivisionServiceDTOs",
    getByServerId: database.divisionServiceDao.getDivisionServiceByServerId,
    insertEntity: database.divisionServiceDao.insertDivisionService,
    updateEntity: database.divisionServiceDao.updateDivisionService,
    fromJson: DivisionService.fromJson,
    entityName: "DivisionService",
  );

  // -----------------------------18)subjectDTOs
  await syncData<Subject>(
    dtoList: syncDataKey["subjectDTOs"],
    dtoName: "listOfSubjectDTOs",
    getByServerId: database.subjectDao.getSubjectByServerId,
    insertEntity: database.subjectDao.insertSubject,
    updateEntity: database.subjectDao.updateSubject,
    fromJson: Subject.fromJson,
    entityName: "Subject",
  );

  // -----------------------------19)subjectForDivisionDTOs
  await syncData<SubjectForDivision>(
    dtoList: syncDataKey["subjectForDivisionDTOs"],
    dtoName: "listOfsubjectForDivisionDTOs",
    getByServerId:
        database.subjectForDivisionDao.getSubjectForDivisionByServerId,
    insertEntity: database.subjectForDivisionDao.insertSubjectForDivision,
    updateEntity: database.subjectForDivisionDao.updateSubjectForDivision,
    fromJson: SubjectForDivision.fromJson,
    entityName: "SubjectForDivision",
  );

  // -----------------------------20)timetableDTOs
  await syncData<Timetable>(
    dtoList: syncDataKey["timetableDTOs"],
    dtoName: "listOftimetableDTOs",
    getByServerId: database.timetableDao.getDayWiseSubToGBByServerId,
    insertEntity: database.timetableDao.insertDayWiseSubToGB,
    updateEntity: database.timetableDao.updateDayWiseSubToGB,
    fromJson: Timetable.fromJson,
    entityName: "Timetable",
  );

  // -----------------------------21)attendanceDTOs
  await syncData<Attendance>(
    dtoList: syncDataKey["attendanceDTOs"],
    dtoName: "listOfattendanceDTOs",
    getByServerId: database.attendanceDao.getAttendanceByServerAttendId,
    insertEntity: database.attendanceDao.insertAttendance,
    updateEntity: database.attendanceDao.updateAttendance,
    fromJson: Attendance.fromJson,
    entityName: "Attendance",
  );

  // -----------------------------22)extraLectureAttendanceDTOs
  // final listOfextraLectureAttendanceDTOs =
  //     syncDataKey["extraLectureAttendanceDTOs"];

  // -----------------------------23)studentHoursForDivisionDTOs
  await syncData<StudentHoursForDivision>(
    dtoList: syncDataKey["studentHoursForDivisionDTOs"],
    dtoName: "listOfstudentHoursForDivisionDTOs",
    getByServerId: database
        .studentHoursForDivisionDao.getStudentHoursForSubjBatchByServerId,
    insertEntity:
        database.studentHoursForDivisionDao.insertStudentHoursForSubjBatch,
    updateEntity:
        database.studentHoursForDivisionDao.updateStudentHoursForSubjBatch,
    fromJson: StudentHoursForDivision.fromJson,
    entityName: "StudentHoursForDivision",
  );

  // -----------------------------24)messageDTOs
  await syncData<Messages>(
      dtoList: syncDataKey["messageDTOs"],
      dtoName: 'listOfmessageDTOs',
      getByServerId: database.messageDao.getMessagesByServerMessageId,
      insertEntity: database.messageDao.insertMessages,
      updateEntity: database.messageDao.updateMessages,
      fromJson: Messages.fromJson,
      entityName: 'Messages');

  // -----------------------------25)messageTypeDTOs
  await syncData<MessageType>(
    dtoList: syncDataKey["messageTypeDTOs"],
    dtoName: "listOfmessageTypeDTOs",
    getByServerId: database.messageTypeDao.getMessagesByServerMessagTypeId,
    insertEntity: database.messageTypeDao.insertMessageType,
    updateEntity: database.messageTypeDao.updateMessageType,
    fromJson: MessageType.fromJson,
    entityName: "MessageType",
  );

  // -----------------------------26)attachmentDTOs
  await syncData<Attachment>(
    dtoList: syncDataKey["attachmentDTOs"],
    dtoName: "listOfattachmentDTOs",
    getByServerId: database.attachmentDao.getAttachmentByServerId,
    insertEntity: database.attachmentDao.insertAttachment,
    updateEntity: database.attachmentDao.updateAttachment,
    fromJson: Attachment.fromJson,
    entityName: "Attachment",
  );

  // -----------------------------27)messageToAttachmentDTOs
  await syncData<MessageToAttachment>(
    dtoList: syncDataKey["messageToAttachmentDTOs"],
    dtoName: "listOfmessageToAttachmentDTOs",
    getByServerId:
        database.messageToAttachmentDao.getMessageToAttachmentByServerId,
    insertEntity: database.messageToAttachmentDao.insertMessageToAttachment,
    updateEntity: database.messageToAttachmentDao.updateMessageToAttachment,
    fromJson: MessageToAttachment.fromJson,
    entityName: "MessageToAttachment",
  );

  // -----------------------------28)educationalYearDTOs
  // final listOfeducationalYearDTOs = syncDataKey["educationalYearDTOs"];

  // -----------------------------29)detailsCctvForStreamingDTOs
  await syncData<DetailsCctvForStreaming>(
    dtoList: syncDataKey["detailsCctvForStreamingDTOs"],
    dtoName: "listOfdetailsCctvForStreamingDTOs",
    getByServerId:
        database.detailsofcctvdao.getDetailsCctvForStreamingByServerId,
    insertEntity: database.detailsofcctvdao.insertDetailsCctvForStreaming,
    updateEntity: database.detailsofcctvdao.updateDetailsCctvForStreaming,
    fromJson: DetailsCctvForStreaming.fromJson,
    entityName: "DetailsCctvForStreaming",
  );

  // -----------------------------30)studentFeeDTOs
  // final listOfstudentFeeDTOs = syncDataKey["studentFeeDTOs"];

  // -----------------------------31)feeReceiptDTOs
  // final listOffeeReceiptDTOs = syncDataKey["feeReceiptDTOs"];

  // -----------------------------32)subjectAndDivisionFeeDTOs
  // final listOfsubjectAndDivisionFeeDTOs = syncDataKey["subjectAndDivisionFeeDTOs"];

  // -----------------------------33)feeTransactionsDTOs
  // final listOffeeTransactionsDTOs = syncDataKey["feeTransactionsDTOs"];

  // -----------------------------34)appInfoDTOs
  // final listOfappInfoDTOs = syncDataKey["appInfoDTOs"];

  // -----------------------------35)paymentGatewayInfoDTO
  // final paymentGatewayInfoDTO = syncDataKey["paymentGatewayInfoDTO"];

  // -----------------------------36)aboutUsDTO
  await syncData<AboutUs>(
    dtoList: [syncDataKey["aboutUsDTO"]],
    dtoName: "aboutUsDTO",
    getByServerId: database.aboutUsDao.getAboutUsByServerId,
    insertEntity: database.aboutUsDao.insertAboutUs,
    updateEntity: database.aboutUsDao.updateAboutUs,
    fromJson: AboutUs.fromJson,
    entityName: "AboutUs",
  );

  // -----------------------------37)attendaneAttendanceForRouteOfStudentDTOs
  // final listOfattendaneAttendanceForRouteOfStudentDTOs =
  //     syncDataKey["attendaneAttendanceForRouteOfStudentDTOs"];

  // -----------------------------38)routeOfStudentDTOs
  // final listOfrouteOfStudentDTOs = syncDataKey["routeOfStudentDTOs"];

  // -----------------------------39)routeOfVspDTOs
  // final listOfrouteOfVspDTOs = syncDataKey["routeOfVspDTOs"];

  // -----------------------------40)routeDetailsDTOs
  // final listOfrouteDetailsDTOs = syncDataKey["routeDetailsDTOs"];

  // -----------------------------41)routeTransactionDTOs
  // final listOfrouteTransactionDTOs = syncDataKey["routeTransactionDTOs"];

  // -----------------------------42)routeTransactionTrackingDTOs
  // final listOfrouteTransactionTrackingDTOs =
  // syncDataKey["routeTransactionTrackingDTOs"];

  // -----------------------------43)markerDTOs
  // final listOfmarkerDTOs = syncDataKey["markerDTOs"];

  // -----------------------------44)vehicleOfVspDTOs
  // final listOfvehicleOfVspDTOs = syncDataKey["vehicleOfVspDTOs"];

  // -----------------------------45)infoForBeDTOs
  await syncData<InfoForBe>(
    dtoList: syncDataKey["infoForBeDTOs"],
    dtoName: "listOfinfoForBeDTOs",
    getByServerId: database.infoForBeDao.getInfoForBeByServerId,
    insertEntity: database.infoForBeDao.insertInfoForBe,
    updateEntity: database.infoForBeDao.updateInfoForBe,
    fromJson: InfoForBe.fromJson,
    entityName: "InfoForBe",
  );

  // -----------------------------46)schoolBranchServiceDTOs
  await syncData<SchoolBranchService>(
    dtoList: syncDataKey["schoolBranchServiceDTOs"],
    dtoName: "listOfschoolBranchServiceDTOs",
    getByServerId:
        database.schoolBranchServiceDao.getSchoolBranchServiceByServerId,
    insertEntity: database.schoolBranchServiceDao.insertSchoolBranchService,
    updateEntity: database.schoolBranchServiceDao.updateSchoolBranchService,
    fromJson: SchoolBranchService.fromJson,
    entityName: "SchoolBranchService",
  );

  // -----------------------------47)onlineClassDTOs
  // final listOfonlineClassDTOs = syncDataKey["onlineClassDTOs"];

  // -----------------------------48)repetitionOfOnlineClassDTOs
  // final listOfrepetitionOfOnlineClassDTOs =
  //     syncDataKey["repetitionOfOnlineClassDTOs"];

  // -----------------------------49)attendanceOfOlclassDTOs
  // final listOfattendanceOfOlclassDTOs =
  //     syncDataKey["attendanceOfOlclassDTOs"];

  // -----------------------------50)onlineMeetingProv
  // final listOfonlineMeetingProv = syncDataKey["onlineMeetingProv"];
  // await isDataUpdated(syncDataKey);
  print(
      "^%^%&^^&&^*(&(*&(&)&()&*(&&&&&&&&&&&&&&&&&&&&&&&&&&&&&^&*%*&^^^^^*(((((((((((((((((((((((((((^&*%%%%%%%%%%%%%%%%%%%%%&))))))))))))))");
}

Future<void> syncData<T>({
  required List<dynamic>? dtoList,
  required String dtoName,
  required Future<T?> Function(int id) getByServerId,
  required Future<void> Function(T entity) insertEntity,
  required Future<void> Function(T entity) updateEntity,
  required T Function(Map<String, dynamic> json, {int? localId}) fromJson,
  required String entityName,
}) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool dataModified = false;
  bool isMessageEntity = (prefs.getBool('isMessageEntity') ?? false);
  bool isMessageToAttachmentEntity = false;
  // print("$dtoName-----  $dtoList");

  if (dtoList != null && dtoList.isNotEmpty) {
    for (final dto in dtoList) {
      if (dto != null) {
        final T? existingEntity = await getByServerId(dto["id"]);
        if (existingEntity != null) {
          final newEntity =
              fromJson(dto, localId: (existingEntity as dynamic)!.id);
          if (existingEntity == newEntity) {
            // print("Skipping update for entity $entityName");
          } else {
            await updateEntity(newEntity);
            print("$entityName updated successfully");
            dataModified = true;
            if (entityName == "Messages") {
              await prefs.setBool("isMessageEntity", true);
            }
            if (entityName == "MessageToAttachment") {
              isMessageToAttachmentEntity = true;
            }
          }
        } else {
          await insertEntity(fromJson(dto));
          print("$entityName added successfully");
          dataModified = true;
          if (entityName == "Messages") {
            await prefs.setBool("isMessageEntity", true);
          }
          if (entityName == "MessageToAttachment") {
            isMessageToAttachmentEntity = true;
          }
        }
      }
    }
  }

  if (dataModified) {
    setBackNotifiersToFalse();
    isHomePageNotifier.value = true;
    isNewCustomDrawerNotifier.value = true;
    // isNotificationPageNotifier.value = true;
    isAttendancePageNotifier.value = true;
    isBatchDetailsPageNotifier.value = true;
    isSettingPageNotifier.value = true;
    isHelpPageNotifier.value = true;
    isManageChildPageNotifier.value = true;
  }
  if (dtoName == "listOfmessageToAttachmentDTOs") {
    if (isMessageToAttachmentEntity == true) {
      isNotificationPageNotifier.value = false;
      isNotificationPageNotifier.value = true;
      await prefs.setBool("isMessageEntity", false);
    } else {
      if (isMessageEntity == true) {
        isNotificationPageNotifier.value = false;
        isNotificationPageNotifier.value = true;
        await prefs.setBool("isMessageEntity", false);
      }
    }
  }
}

setBackNotifiersToFalse() {
  isHomePageNotifier.value = false;
  isNewCustomDrawerNotifier.value = false;
  // isNotificationPageNotifier.value = false;
  isAttendancePageNotifier.value = false;
  isBatchDetailsPageNotifier.value = false;
  isSettingPageNotifier.value = false;
  isHelpPageNotifier.value = false;
  isManageChildPageNotifier.value = false;
}

void printInChunks(String text, [int chunkSize = 1000]) {
  final pattern = RegExp('.{1,$chunkSize}', dotAll: true);
  for (final match in pattern.allMatches(text)) {
    print(match.group(0));
  }
}
