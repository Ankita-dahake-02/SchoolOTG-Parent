import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/Subject.dart';

@dao
abstract class SubjectDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertSubject(Subject subject);

  @Update()
  Future<void> updateSubject(Subject subject);

  @Query("DELETE FROM Subject")
    Future<void> deleteAll();

  @Query("select * from Subject where serverId = :serverId")
  Future<Subject?> getSubjectByServerId(int serverId);


  @Query("select * from Subject ")
  Future<List<Subject?>> getAllSubjects();
}
