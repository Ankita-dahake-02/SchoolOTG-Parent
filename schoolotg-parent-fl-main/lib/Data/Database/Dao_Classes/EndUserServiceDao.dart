import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserService.dart';

@dao
abstract class EndUserServiceDao {
  @Query("select * from EndUserService where serverId = :serverId ")
  Future<EndUserService?> getUserRoleByServerId(int serverId);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertEndUserService(EndUserService endUserService);

  @Update()
  Future<void> updateEndUserService(EndUserService endUserService);

  @Query("DELETE FROM EndUserService")
  Future<void> deleteAll();

  @Query("select * from EndUserService where studentId = :studentId")
  Future<EndUserService?> getEndUserServiceByStudent(int studentId);

  @Query(
      "select isCCtveviewallowed from EndUserService where studentId = :studentId")
  Future<bool?> checkCCTVAvaibalilityByStudent(int studentId);

  @Query(
      "select isOnlinePaymentAllowed from EndUserService where studentId = :studentId")
  Future<bool?> checkOnlinePaymentAvaibalilityByStudent(int studentId);

  @Query("DELETE from EndUserService where studentid = :studentId")
  Future<void> deleteEndUserServiceByStudentId(int studentId);
}
