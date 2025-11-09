// import 'package:floor/floor.dart';

// import 'package:schoolotg_parent/domain/entity/SubjectAndDivisionFee.dart';

// @dao
// abstract class SubgradebatchfeesDao {
//   @Insert(onConflict: OnConflictStrategy.ignore)
//   Future<void> insertSubGradeBatchFees(SubjectAndDivisionFee SubjectAndDivisionFee);

//   @Update()
//   Future<void> updateSubGradeBatchFees(SubjectAndDivisionFee SubjectAndDivisionFee);
  
//   @Query("DELETE FROM SubjectAndDivisionFee")
//     Future<void> deleteAll();

//   @Query("select * from SubjectAndDivisionFee where serverId = :serverId")
//   Future<SubjectAndDivisionFee?> getSubGradeBatchFeesByServerId(int serverId);

//   @Query(
//       "select * from SubjectAndDivisionFee where divisionId = :serverGradeBatchId and status = 0")
//   Future<List<SubjectAndDivisionFee?>> getSubGradeBatchFeesListByBatchId(
//       int serverGradeBatchId);

//   /*@Query("select * from SubjectAndDivisionFee where gradeBatchId = :serverGradeBatchId")
//     SubjectAndDivisionFee getSubGradeBatchFeesByBatchId(int serverGradeBatchId);*/

//   @Query(
//       "select * from SubjectAndDivisionFee where subjectForDivisionId = :subjectToGradeBatchId and status = 0")
//   Future<List<SubjectAndDivisionFee?>> getSubGradeBatchFeesListBySubjectBatch(
//       int subjectToGradeBatchId);

//   @Query(
//       "select * from SubjectAndDivisionFee where subjectForDivisionId = :subjectToGradeBatchId and status = 0")
//   Future<SubjectAndDivisionFee?> getSubGradeBatchFeesBySubjectBatchAndFeesType(
//       int subjectToGradeBatchId);

//   @Query(
//       "select * from SubjectAndDivisionFee where subjectForDivisionId = :subjectToGradeBatchId and status = 0 ")
//   Future<SubjectAndDivisionFee?> getSubGradeBatchFeesBySubjectBatch(
//       int subjectToGradeBatchId);

//   @Query("select * from SubjectAndDivisionFee ")
//   Future<List<SubjectAndDivisionFee?>> getAllSubGradeBatchFees();

//   @Query(
//       "select * from SubjectAndDivisionFee where divisionId IN (:gradeBatchIds) and status = 0")
//   Future<List<SubjectAndDivisionFee?>> getSubGradeBatchFeesListByBatchIdList(
//       List<int> gradeBatchIds);

//   @Query(
//       "select * from SubjectAndDivisionFee where divisionId = :batch_id and status = 0")
//   Future<SubjectAndDivisionFee?> getSubGradeBatchFeesByBatchId(int batch_id);

//   @Query("delete from SubjectAndDivisionFee where divisionId = :batchId")
//   Future<void> deleteSubGradeBatchFeesByBatchId(int batchId);

//   @Query("delete from SubjectAndDivisionFee where serverId = :serverId")
//   Future<void> deleteSubGradeBatchFeesByServerId(int serverId);

//   @Query(
//       "select * from SubjectAndDivisionFee where divisionId = :batchId and status = 0")
//   Future<List<SubjectAndDivisionFee?>> getSubGradeBatchFeesListByBatchIdAndFeesType(
//       int batchId);

//   @Query(
//       "select * from SubjectAndDivisionFee where serverUpdated = 0 and status = 0")
//   Future<List<SubjectAndDivisionFee?>> getModifiedData();
// }
