// import 'package:floor/floor.dart';

// import 'package:schoolotg_parent/domain/entity/StudenFee.dart';

// @dao
// abstract class StudentfeestotalDao {
//   // @Insert(onConflict: OnConflictStrategy.ignore)
//   //  Future<StudentFees?> getStudentFeesTotalByServerId(int serverId);

//   @Insert(onConflict: OnConflictStrategy.ignore)
//   Future<int?>insertStudentFeesTotal(StudentFees studentFees);

//   @Update()
//   Future<int?> updateStudentFeesTotal(StudentFees studentFees);

//   @Query("DELETE FROM StudentFees")
//     Future<void> deleteAll();

//   @Query(
//       "select * from StudentFees where subjectForDivisionId = :subjectToGradeBatchId and studentId = :childId and status = 0")
//   Future<StudentFees?> getStudentFeesBySubjectBatchAndChild(
//       int subjectToGradeBatchId, int childId);

//   @Query(
//       "select * from StudentFees where divisionId = :selectedBatchID and studentId = :childId and feePaymentType = :feePaymentType and status = 0")
//   Future<List<StudentFees?>>
//       getStudentFeesListByBatchIdAndChildIdAndFeesTypeAndPaymentType(
//           int selectedBatchID, int childId, int feePaymentType);

//   @Query("select * from StudentFees where serverId = :serverId")
//   Future<StudentFees?> getStudentFeesByServerId(int serverId);

//   @Query("select * from StudentFees")
//   Future<List<StudentFees?>> getAllStudentFeesTotal();

//   @Query(
//       "select * from StudentFees where subjectForDivisionId = :subjectToGradeBatchId and studentId = :stud_id and status = 0")
//   Future<List<StudentFees?>> getStudentFeesBySubjectBatchAndChildAndFeesType(
//       int subjectToGradeBatchId, int stud_id);

//   @Query(
//       "select * from StudentFees where divisionId = :gradeBatchId and studentId = :studentId and feePaymentType = :feePaymentType and status = 0")
//   Future<StudentFees?> getStudentFeesByBatchIdAndChildIdAndFeePaymentType(
//       int gradeBatchId, int studentId, int feePaymentType);

//   @Query("select * from StudentFees where hashValue = :studentFeesHash")
//   Future<StudentFees?> getStudentFeesTotalByStudentFeeHash(String studentFeesHash);

//   @Query("select * from StudentFees where serverUpdated = 0")
//   Future<List<StudentFees?>> getModifiedData();

//   @Query(
//       "select * from StudentFees where serverId = :studentFeeTotalId OR id = :localStudentFeeTotalId")
//   Future<StudentFees?> getStudentFeesTotalByServerIdOrLocalId(
//       int studentFeeTotalId, int localStudentFeeTotalId);
// }
