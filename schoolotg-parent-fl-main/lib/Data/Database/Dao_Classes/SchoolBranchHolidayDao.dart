import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranchToHoliday.dart';

@dao
abstract class SchoolBranchHolidayDao {
  @Query("select * from SchoolBranchHoliday where serverId = :serverHolidayId")
 Future< SchoolBranchHoliday?> getHolidayByServerId(int serverHolidayId);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertHoliday(SchoolBranchHoliday schoolBranchHoliday);

  @Update()
  Future<int?> updateHoliday(SchoolBranchHoliday schoolBranchHoliday);

  @Query("DELETE FROM SchoolBranchHoliday")
    Future<void> deleteAll();

  @Query("select * from SchoolBranchHoliday")
  Future<List<SchoolBranchHoliday?>> getAllHolidays();

  @Query("select * from SchoolBranchHoliday where schoolBranchId = :schoolId")
  Future<List<SchoolBranchHoliday?>> getHolidaysBySchoolId(int schoolId);
}
