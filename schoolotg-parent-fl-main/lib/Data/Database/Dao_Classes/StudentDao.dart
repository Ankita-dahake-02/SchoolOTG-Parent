import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/Student.dart';

@dao
abstract class StudentDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertChild(Student student);

  @Update()
  Future<void> updateChild(Student student);

  @Query("DELETE FROM Student")
  Future<void> deleteAll();

  @Query("select * from Student where serverId = :serverChildId")
  Future<Student?> getChildbyServerChildId(int serverChildId);

  @Query("select * from Student")
  Future<List<Student?>> getAllChild();

  @Query("DELETE from Student where serverId = :studentId")
  Future<void> deleteStudentByServerId(int studentId);
}
