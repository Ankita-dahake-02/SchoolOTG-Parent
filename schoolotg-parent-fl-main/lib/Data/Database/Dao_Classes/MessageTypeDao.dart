import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/MessageType.dart';

@dao
abstract class MessageTypeDao {
  @Query("select * from MessageType")
  Future<List<MessageType?>> getAllMessageType();

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertMessageType(MessageType m);

  @Query("select * from MessageType where serverId = :serverMessageTypeId")
  Future<MessageType?> getMessagesByServerMessagTypeId(int serverMessageTypeId);

  @Query("DELETE FROM MessageType")
  Future<void> deleteAll();

  @Update()
  Future<int?> updateMessageType(MessageType messages);
}
