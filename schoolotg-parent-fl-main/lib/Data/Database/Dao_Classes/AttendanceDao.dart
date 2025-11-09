import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Attandence.dart';

@dao
abstract class AttendanceDao {
  @Query("select * from Attendance where serverId = :serverAttendanceId")
  Future<Attendance?> getAttendanceByServerAttendId(int serverAttendanceId);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertAttendance(Attendance attendance);

  @Update()
  Future<int> updateAttendance(Attendance attendance);

  @Query("DELETE FROM Attendance")
  Future<void> deleteAll();

  @Query("select * from Attendance")
  Future<List<Attendance>> getAllAtttendance();

  @Query(
      "select * from Attendance where studentId =:studentId and divisionId=:divisionId")
  Future<List<Attendance?>> getAttendanceByStudentIdAndDivisionId(
    int studentId,
    int divisionId,
  );

  @Query('SELECT * FROM Attendance '
      'WHERE SUBSTR(time, 1, 10) = :selectedDate '
      'AND studentId = :studentId '
      'AND divisionId = :divisionId '
      'AND subjectForDivisionId = :subjectForDivisionId '
      'AND serverId IS NOT NULL '
      'ORDER BY serverId DESC LIMIT 1')
  Future<Attendance?> getLastAttendanceRecordsBySelectedDateStuIdAndDivIdAndSubToDivId(
    String selectedDate,
    int studentId,
    int divisionId,
    int subjectForDivisionId,
  );

  @Query(
      "select * from Attendance where strftime('%Y-%m-%d', time) = :date and studentId = :studId and divisionId = :divId")
  Future<List<Attendance?>> getAttendanceOfSelectedDate(
      int studId, int divId, String date);
}
