import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/AppInfo.dart';
// Assuming you have an AppInfo entity defined

@dao
abstract class AppInfoDao {
  @Query('SELECT * FROM AppInfo WHERE serverId = :serverAppInfoId')
  Future<AppInfo?> getAppInfoByServerId(int serverAppInfoId);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertAppInfo(AppInfo appInfo);

  @Update()
  Future<int> updateAppInfo(AppInfo appInfo);

  @Query("DELETE FROM AppInfo")
  Future<void> deleteAll();

  @Query('SELECT * FROM AppInfo')
  Future<List<AppInfo>> getAllAppInfo();
}
