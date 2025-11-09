import 'package:floor_annotation/floor_annotation.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SubjectForDivision.dart';

@dao
abstract class SubjectForDivisionDao {
  @Query("select * from SubjectForDivision where serverId = :serverId")
  Future<SubjectForDivision?> getSubjectForDivisionByServerId(int serverId);

  @Query("select * from SubjectForDivision where divisionId = :divisionId")
  Future<List<SubjectForDivision?>> getListOfSubjectFromDivisionId(int divisionId);

  @Insert()
  Future<void> insertSubjectForDivision(SubjectForDivision subjectForDivision);

  @Query("DELETE FROM SubjectForDivision")
  Future<void> deleteAll();

  @Update()
  Future<void> updateSubjectForDivision(SubjectForDivision subjectForDivision);
}
