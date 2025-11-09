import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Message.dart';

@dao
abstract class MessageDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<int?> insertMessages(Messages m);

  @Query("select * from Messages where serverId = :serverMessagesId")
  Future<Messages?> getMessagesByServerMessageId(int serverMessagesId);

  @Query("DELETE FROM Messages")
  Future<void> deleteAll();

  @Update()
  Future<int?> updateMessages(Messages messages);

  @Query(
      "select * from Messages where divisionId =:divisionId AND schoolBranchId=:schoolBranchId ORDER BY postedOn DESC")
  Future<List<Messages?>> getListOfMessagesByDivIdSBId(
      int divisionId, int schoolBranchId);

  @Query(
      "SELECT DISTINCT * FROM Messages WHERE divisionId = :divisionId AND schoolBranchId = :schoolBranchId ORDER BY serverId DESC")
  Future<List<Messages?>> getListOfMessagesByDivIdSBIdAndOrderByServerId(
      int divisionId, int schoolBranchId);
}
