import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/StudenHoursForDivision.dart';

@dao
abstract class StudentHoursForDivisionDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertStudentHoursForSubjBatch(
      StudentHoursForDivision studentHoursForDivision);

  @Update()
  Future<void> updateStudentHoursForSubjBatch(
      StudentHoursForDivision studentHoursForDivision);

  @Query("DELETE FROM StudentHoursForDivision")
  Future<void> deleteAll();

  @Query("select * from StudentHoursForDivision where serverId = :serverId")
  Future<StudentHoursForDivision?> getStudentHoursForSubjBatchByServerId(
      int serverId);

  @Query(
      'SELECT * FROM StudentHoursForDivision WHERE SUBSTR(date, 1, 10) = :selectedDate AND studentId=:studentId AND divisionId=:divisionId')
  Future<StudentHoursForDivision?> getStuHoursForDivByDateAndStuIdDivId(
      String selectedDate, int divisionId, int studentId);
}
