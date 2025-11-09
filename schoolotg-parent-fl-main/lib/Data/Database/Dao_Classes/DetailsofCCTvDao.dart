import 'package:floor/floor.dart';

import 'package:schoolotg_parent/Domain/Entity_Classes/DetailsofCCTvStreaming.dart';

@dao
abstract class DetailsofcctvDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertDetailsCctvForStreaming(
      DetailsCctvForStreaming detailsCctvForStreaming);

  @Query(
      "select * from DetailsCctvForStreaming where studentId = :childId AND subjectForDivisionId =:subjectForDivisionId AND url = :location")
  Future<DetailsCctvForStreaming?> getByChildAndSubjectAndLocation(
      int childId, int subjectForDivisionId, String location);

  @Update()
  Future<int?> updateDetailsCctvForStreaming(
      DetailsCctvForStreaming detailsCctvForStreaming);

  @Query("DELETE FROM DetailsCctvForStreaming")
  Future<void> deleteAll();    

  @Query("select * from DetailsCctvForStreaming where studentId = :childId")
  Future<List<DetailsCctvForStreaming?>> getByChild(int childId);

  @Query("select * from DetailsCctvForStreaming where serverId = :serverId")
  Future<DetailsCctvForStreaming?> getDetailsCctvForStreamingByServerId(int serverId);

  @Query("select * from DetailsCctvForStreaming")
  Future<List<DetailsCctvForStreaming?>> getAllDetailsCctvForStreaming();

  @Query(
      "select * from DetailsCctvForStreaming where studentId = :studentId and subjectForDivisionId = :subForDivId")
 Future< List<DetailsCctvForStreaming?>> getCCTVDetailsByStudentAndSubForDiv(
      int studentId, int subForDivId);
}
