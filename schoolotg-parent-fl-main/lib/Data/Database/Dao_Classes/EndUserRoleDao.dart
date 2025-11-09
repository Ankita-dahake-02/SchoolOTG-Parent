import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserRole.dart';

@dao
abstract class EndUserRoleDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertUserRole(EndUserRole endUserRole);

  @Update()
  Future<void> updateUserRole(EndUserRole endUserRole);

  @Query("DELETE FROM EndUserRole")
  Future<void> deleteAll();

  @Query("select * from EndUserRole where serverId = :serverId")
  Future<EndUserRole?> getUserRoleByServerId(int serverId);

  @Query("select * from EndUserRole where endUserId = :endUserId")
  Future<List<EndUserRole?>> getUserRoleByEndUserId(int endUserId);

  @Query("select * from EndUserRole where role = :role and endUserId = :userId")
  Future<EndUserRole?> getUserRoleByUserIdAndRole(int userId, String role);
}
