import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserToStudent.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';

@dao
abstract class EndUserToStudentDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertUserChild(EndUserToStudent endUserToStudent);

  @Update()
  Future<void> updateUserChild(EndUserToStudent endUserToStudent);

  @Query("DELETE FROM EndUserToStudent")
  Future<void> deleteAll();

  @Query("select * from EndUserToStudent where serverId  = :serverId")
  Future<EndUserToStudent?> getUserChildByServerId(int serverId);

  @Query(
      "select * from Student INNER JOIN EndUserToStudent ON Student.serverId = EndUserToStudent.studentId WHERE EndUserToStudent.parentId = :endUserId")
  Future<List<Student>> getStudentsByEndUserId(int endUserId);

  @Query('SELECT * FROM EndUserToStudent WHERE parentId = :parentid')
  Future<List<EndUserToStudent?>> getChildrenByParentId(int parentid);

  @Query(
      "delete from EndUserToStudent where parentId = :parentId and studentId = :studentId")
  Future<void> deleteEnduserToStudentByParentIdAndStudentId(int parentId, int studentId);

  // @Query("delete from EndUserToStudent where id = :id")
  // Future<void> deleteEnduserToStudentByStudentId(int studentId);

  @Query(
      "select * from EndUserToStudent where parentId = :serverUserId and studentId = :serverChildId")
  Future<EndUserToStudent?> getUserChildByChildIdndParentId(
      int serverChildId, int serverUserId);
}
