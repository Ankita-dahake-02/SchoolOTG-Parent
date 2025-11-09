import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/Standart.dart';

@dao
abstract class StandardDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertGrades(Standard standard);

  @Query("select * from Standard where serverId = :server_id")
  Future<Standard?> getGradeByServerId(int server_id);

  @Update()
  Future<void> updateGrade(Standard standard);

  @Query("DELETE FROM Standard")
  Future<void> deleteAll();

  @Query("select * from Standard")
  Future<List<Standard?>> getAllGrades();

}
