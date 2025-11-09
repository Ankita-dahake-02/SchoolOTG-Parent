
import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/BoardofSchoolBranch.dart';

@dao
abstract class BoardOfSchoolBranchDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertBoardOfSchoolBranch(
      BoardOfSchoolBranch boardOfSchoolBranch);

  @Update()
  Future<void> updateBoardOfSchoolBranch(BoardOfSchoolBranch schoolToBoard);

  @Query("DELETE FROM BoardOfSchoolBranch")
  Future<void> deleteAll();

  @Query("select * from BoardOfSchoolBranch where serverId = :serverId")
  Future<BoardOfSchoolBranch?> getBoardOfSchoolBranchByServerId(int serverId);

  @Query("select * from BoardOfSchoolBranch")
  Future<List<BoardOfSchoolBranch?>> getAllBoardOfSchoolBranch();
}
