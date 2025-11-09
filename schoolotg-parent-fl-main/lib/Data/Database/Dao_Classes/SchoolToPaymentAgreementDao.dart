// import 'package:floor/floor.dart';

// import 'package:schoolotg_parent/domain/entity/SchoolBranchToPaymentAgreement.dart';

// @dao
// abstract class SchooltopaymentagreementDao {
//   @Query(
//       "select * from SchoolBranchToPaymentAgreement where serverId = :serverId")
//   Future<SchoolBranchToPaymentAgreement?> getSchoolToPaymentAgreementByServerId(
//       int serverId);

//   @Insert(onConflict: OnConflictStrategy.ignore)
//   Future<void> insertSchoolToPaymentAgreement(
//       SchoolBranchToPaymentAgreement schoolBranchToPaymentAgreement);

//   @Update()
//   Future<int?> updateSchoolToPaymentAgreement(
//       SchoolBranchToPaymentAgreement schoolBranchToPaymentAgreement);

//   @Query("DELETE FROM SchoolBranchToPaymentAgreement")
//     Future<void> deleteAll();    

//   @Query(
//       "select * from SchoolBranchToPaymentAgreement where schoolBranchId = :schoolId")
//   Future<SchoolBranchToPaymentAgreement?> getSchoolToPaymentAgreementBySchoolId(
//       int schoolId);

//   @Query("select * from SchoolBranchToPaymentAgreement")
//   Future<List<SchoolBranchToPaymentAgreement?>> getAllSchoolToPaymentAgreement();

//   @Query(
//       "select agreementSigned from SchoolBranchToPaymentAgreement where schoolBranchId = :schoolId")
//  Future<bool?> getPaymentAgreementBySchoolId(int schoolId);
// }
