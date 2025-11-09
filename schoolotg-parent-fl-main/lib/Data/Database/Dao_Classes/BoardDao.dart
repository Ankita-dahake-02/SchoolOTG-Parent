import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/Board.dart';

@dao
abstract class BoardDao {
  @Query("Select * from Board where serverId = :serverId")
Future<Board?> getBoardByServerId(int serverId);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertBoard(Board board);

  @Update()
  Future<void> updateBoard(Board board);

  @Query("DELETE FROM Board")
  Future<void> deleteAll();
}
