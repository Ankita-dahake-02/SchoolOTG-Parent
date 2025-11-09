import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/SchoolBranchType.dart';

@dao
abstract class SchoolBranchTypeDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertSchoolType(SchoolBranchType schoolBranchType);

  @Update()
  Future<void> updateSchoolType(SchoolBranchType schoolBranchType);

  @Query("DELETE FROM SchoolBranchType")
    Future<void> deleteAll();

  @Query("select * from SchoolBranchType where serverId = :serverId")
  Future<SchoolBranchType?> getSchoolTypeByServerId(int serverId);

  @Query("select * from SchoolBranchType where schoolBranchId = :schoolId")
  Future<SchoolBranchType?> getSchoolTypeBySchoolId(int schoolId);
}
