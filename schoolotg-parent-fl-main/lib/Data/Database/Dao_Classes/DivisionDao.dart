import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Division.dart';

@dao
abstract class DivisionDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
 Future<void> insertgradeBatch(Division division);

 @Query("select * from Division")
  Future<List<Division?>> getAllDivision();

  @Query("DELETE FROM Division")
  Future<void> deleteAll();

  @Query("select * from Division where serverId = :serverId")
  Future<Division?> getGradeBatchByServerId(int serverId);


  @Update()
  Future<int?> updateGradeBatch(Division division);
}
