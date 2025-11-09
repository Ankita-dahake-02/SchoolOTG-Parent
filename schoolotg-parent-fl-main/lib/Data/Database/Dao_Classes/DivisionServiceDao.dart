import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/DivisionService.dart';

@dao
abstract class DivisionServiceDao {
  @Query("select * from DivisionService where serverId = :serverId")
  Future<DivisionService?> getDivisionServiceByServerId(int serverId);

  @Insert()
  Future<void> insertDivisionService(DivisionService divisionService);

  @Update()
  Future<void> updateDivisionService(DivisionService divisionService);

  @Query("DELETE FROM DivisionService")
  Future<void> deleteAll();

  @Query(
      "select isOnlinePaymentAllowed from DivisionService where divisionId = :divisionId")
  Future<bool?> checkOnlinePaymentAvaibalilityById(int divisionId);

  @Query(
      "select isCCTVViewAllowed from DivisionService where divisionId = :divisionId")
  Future<bool?> checkCCTVtAvaibalilityById(int divisionId);

  @Query(
      "select isVehicleTrackingAllowed from DivisionService where divisionId = :divisionId")
  Future<bool?> checkVehicleTrackingAvaibalilityById(int divisionId);
}
