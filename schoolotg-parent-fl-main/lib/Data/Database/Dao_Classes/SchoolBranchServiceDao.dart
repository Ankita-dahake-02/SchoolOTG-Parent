import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranchService.dart';

@dao
abstract class SchoolBranchServiceDao {
  @Query("select * from SchoolBranchService where serverId = :serverId")
  Future<SchoolBranchService?> getSchoolBranchServiceByServerId(int serverId);

  @Query(
      "select isOnlinePaymentAllowed from SchoolBranchService where schoolBranchId = :schoolBranchId")
  Future<bool?> checkOnlinePaymentAvaibalilityBySchoolId(int schoolBranchId);

  @Query(
      "select isCCTVViewAllowed from SchoolBranchService where schoolBranchId = :schoolId")
  Future<bool?> checkCCTVAvaibalilityBySchoolId(int schoolId);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertSchoolBranchService(SchoolBranchService schoolBranchService);

  @Update()
  Future<void> updateSchoolBranchService(SchoolBranchService schoolBranchService);

  @Query("DELETE FROM SchoolBranchService")
    Future<void> deleteAll();
}
