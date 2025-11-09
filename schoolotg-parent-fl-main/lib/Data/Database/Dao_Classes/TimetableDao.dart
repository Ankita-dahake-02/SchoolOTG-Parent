import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/TimeTable.dart';

@dao
abstract class TimetableDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<int?> insertDayWiseSubToGB(Timetable timetable);

  @Update()
  Future<void> updateDayWiseSubToGB(Timetable timetable);

  @Query("DELETE FROM Timetable")
  Future<void> deleteAll();

  @Query("select * from Timetable where serverId= :serverId")
  Future<Timetable?> getDayWiseSubToGBByServerId(int serverId);

  @Query("select * from Timetable ")
  Future<List<Timetable?>> getAllDayWiseSubToGB();

  @Query(
      "select * from Timetable where subjectForDivisionId = :subjectToGbId and dayOfWeek = :dayOfWeek and status = 'ACTIVE'")
  Future<List<Timetable?>> getActiveDayWiseSubToGBBySubToGBAndDay(
      int subjectToGbId, String dayOfWeek);
}
