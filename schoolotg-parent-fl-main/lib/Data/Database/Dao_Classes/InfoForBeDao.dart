import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/InfoForBe.dart';

@dao
abstract class InfoForBeDao {
  @Query("select * from InfoForBe where serverId = :serverId")
  Future<InfoForBe?> getInfoForBeByServerId(int serverId);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertInfoForBe(InfoForBe infoForBe);

  @Update()
  Future<void> updateInfoForBe(InfoForBe infoForBe);

  @Query("DELETE FROM InfoForBe")
  Future<void> deleteAll();

  @Query("select value from InfoForBe where name = :name")
  Future<String?> getAllBatchIdByName(String name);
}
