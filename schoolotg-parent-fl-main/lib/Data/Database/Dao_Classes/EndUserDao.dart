import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUser.dart';

@dao
abstract class EndUserDao {
  @Query("select * from EndUser")
  Future<List<EndUser?>> getAllUsers();

  @Query("select * from EndUser where id = :user_id")
  Future<EndUser?> loadUserById(int user_id);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertUser(EndUser user);

  @Query("DELETE FROM EndUser")
  Future<void> deleteAll();

  @Update()
  Future<void> updateEndUser(EndUser user);

  @Query("select * from EndUser where serverId = :serverUserId")
  Future<EndUser?> getUserByServerUserId(int serverUserId);
}
