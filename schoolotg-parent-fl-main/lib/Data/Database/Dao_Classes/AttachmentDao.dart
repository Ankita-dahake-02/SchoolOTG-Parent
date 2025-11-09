import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/Attachmet.dart';
// Assuming you have an AppInfo entity defined

@dao
abstract class AttachmentDao {
  @Update()
  Future<void> updateAttachment(Attachment appSetting);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<int> insertAttachment(Attachment attachment);

  @Query("DELETE FROM Attachment")
  Future<void> deleteAll();

  @Query("select * from Attachment where serverId =:serverId")
  Future<Attachment?> getAttachmentByServerId(int serverId);

}
