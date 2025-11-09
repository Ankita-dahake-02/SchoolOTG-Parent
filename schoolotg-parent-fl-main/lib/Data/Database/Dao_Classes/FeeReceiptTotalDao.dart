// import 'package:floor/floor.dart';
// import 'package:schoolotg_parent/domain/entity/FeeReceipt.dart';

// @dao
// abstract class FeereceipttotalDao {
//   @Query("select * from FeeReceipt where serverId = :serverId")
//   Future<FeeReceipt?> getFeeReceiptsTotalByServerId(int serverId);

//   @Insert(onConflict: OnConflictStrategy.ignore)
//   Future<int?> insertFeeReceiptsTotal(FeeReceipt feeReceipt);

//   @Update()
//   Future<void> updateFeeReceipts(FeeReceipt feeReceipts);

//   @Query("DELETE FROM FeeReceipt")
//   Future<void> deleteAll();

//   @Query("select * from FeeReceipt where serverId = :serverId")
//  Future<FeeReceipt?> getFeeReceiptsByServerId(int serverId);

//   @Query(
//       "select * from FeeReceipt where studentFeesServerId = :studentFeeId and feePaymentType = :paymentType")
//   Future<List<FeeReceipt?>> getFeeReceiptsByStudentFeesServerId(
//       int studentFeeId, int paymentType);

//   @Query(
//       "select * from FeeReceipt where studentFeesLocalId = :studentFeeId and feePaymentType = :paymentType")
//   Future<List<FeeReceipt?>> getFeeReceiptsByStudentFeesLocalId(
//       int studentFeeId, int paymentType);

//   @Query("select * from FeeReceipt where id = :feeReceiptId")
//    Future<FeeReceipt?> getFeeReceiptsById(int feeReceiptId);

//   @Query(
//       "update FeeReceipt SET feeReceiptName  = :localPath, studentFeesLocalId = :studFeeLocalId where id = :receiptLocalId")
//   Future<void> updateLocalPathAndStudFeesLocalId(
//       String localPath, int studFeeLocalId, int receiptLocalId);

//   @Query("update FeeReceipt SET url = :firebaseURL  where id = :localReceiptId")
//   Future<void> updateServerReceiptPathByLocalId(String firebaseURL, int localReceiptId);

//   @Query("select * from FeeReceipt where hashValue = :feeReceiptHash")
//    Future<FeeReceipt?> getFeeReceiptTotalByFeeReceiptHash(String feeReceiptHash);
// }
