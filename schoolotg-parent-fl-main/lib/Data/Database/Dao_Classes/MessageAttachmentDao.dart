import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/MessageToAttachement.dart';

@dao
abstract class MessageToAttachmentDao {
  @Query("Select * from MessageToAttachment where serverId = :serverId")
  Future<MessageToAttachment?> getMessageToAttachmentByServerId(int serverId);

  @Insert()
  Future<int?> insertMessageToAttachment(
      MessageToAttachment messageToAttachment);

  @Update()
  Future<void> updateMessageToAttachment(
      MessageToAttachment messageToAttachment);

  @Query("DELETE FROM MessageToAttachment")
  Future<void> deleteAll();

  @Query(
      "Select * from MessageToAttachment where messageServerId = :messageServerId")
  Future<List<MessageToAttachment?>> getMessageToAttachmentByMessageServerId(
      int messageServerId);
}
