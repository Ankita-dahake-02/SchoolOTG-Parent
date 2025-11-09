import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/StudentInDivision.dart';

@dao
abstract class StudentInDivisionDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertBatchTransaction(StudentInDivision studentInDivision);

  @Update()
  Future<void> updateBatchTransaction(StudentInDivision studentInDivision);

  @Query("DELETE FROM StudentInDivision")
  Future<void> deleteAll();

  @Query("select * from StudentInDivision")
  Future<List<StudentInDivision?>> getAllStudentInDivisionList();

  @Query("select * from StudentInDivision where serverId = :serverId")
  Future<StudentInDivision?> getBatchTransactionByServerId(int serverId);

  @Query("select * from StudentInDivision where studentId = :studentId")
  Future<List<StudentInDivision?>> getStudentInDivisionByStudentId(
      int studentId);

  @Query("SELECT * FROM StudentInDivision WHERE studentId = :studentId LIMIT 1")
  Future<StudentInDivision?> getSingleStudentInDivisionByStudentId(
      int studentId);

  @Query(
      "DELETE from StudentInDivision where studentId = :studentId and divisionId=:divisionId")
  Future<void> deleteStudentInDivisionByStudentIdAndDivisionId(int studentId, int divisionId);
}
