// import 'package:floor/floor.dart';

// import 'package:schoolotg_parent/domain/entity/FeeTransaction.dart';

// @dao
// abstract class FeetransactioDao {
//   @Query("select * from FeeTransactions where serverId = :serverId")
//   Future<FeeTransactions?> getFeeTransactionsByServerId(int serverId);

//   @Insert(onConflict: OnConflictStrategy.ignore)
//   Future<void> insertFeeTransactions(FeeTransactions feeTransactions);

//   @Update()
//   Future<int?> updateFeeTransactions(FeeTransactions feeTransactions);

//   @Query("DELETE FROM FeeTransactions")
//   Future<void> deleteAll();

//   @Query("select * from FeeTransactions ")
//   Future<List<FeeTransactions?>>  getAllFeeTransactions();

//   @Query("select * from FeeTransactions where studentFeeHash = :studentFeeHash")
//   Future<FeeTransactions?> getFeeTransactionsByStudentFeeHash(String studentFeeHash);

//   @Query(
//       "select * from FeeTransactions where studentFeeId = :studentFeeId and createdBy = :createdBy")
//   Future<List<FeeTransactions?>>  getFeeTransactionByStudentFeeTotalId(
//       int studentFeeId, int createdBy);

//   // @Query("select * from FeeTransactions where localStudentFeesTotalId IN (:localStudentFeeId) And createdBy = :createdBy ORDER BY transactionDate DESC")
//   // LiveData<List<FeeTransactions>> getFeeTransactionByListOfLocalStudentFeeTotalIdAndCreatedBy(List<int> localStudentFeeId, int createdBy);

//   @Query(
//       "select * from FeeTransactions where resulType = :resultType and serverUpdated = 0")
//   Future<List<FeeTransactions?>> getInitiatedTransactions(int resultType);

//   @Query("select * from FeeTransactions where id = :localFeeTransactionId")
//   Future<FeeTransactions?> getFeeTransactionsByLocalId(int localFeeTransactionId);
// }
