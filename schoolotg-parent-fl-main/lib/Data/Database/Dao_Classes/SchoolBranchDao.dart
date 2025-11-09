import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranch.dart';

@dao
abstract class SchoolBranchDao {
  @Query("select * from SchoolBranch")
  Future<List<SchoolBranch?>> getAllUsers();

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertSchool(SchoolBranch schoolBranch);

  @Update()
  Future<int?> updateSchool(SchoolBranch schoolBranch);

  @Query("DELETE FROM SchoolBranch")
  Future<void> deleteAll();

  @Query("select * from SchoolBranch where serverId = :id")
  Future<SchoolBranch?> getSchoolByServerSchoolId(int id);

  @Query("select * from SchoolBranch")
  Future<List<SchoolBranch?>> getAllSchool();

}
