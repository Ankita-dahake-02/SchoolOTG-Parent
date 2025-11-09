import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/StandardofSchoolBranch.dart';

@dao
abstract class StandardOfSchoolBranchDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertSchoolGrade(StandardOfSchoolBranch standardOfSchoolBranch);

  @Update()
  Future<void> updateSchoolGrade(StandardOfSchoolBranch standardOfSchoolBranch);

  @Query("select * from StandardOfSchoolBranch where serverId = :serverId")
  Future<StandardOfSchoolBranch?> getStandardOfScoolBranchByServerId(
      int serverId);

  @Query("select * from StandardOfSchoolBranch ")
  Future<List<StandardOfSchoolBranch?>> getAllSchoolGrades();

  @Query("DELETE FROM StandardOfSchoolBranch")
  Future<void> deleteAll();
}
