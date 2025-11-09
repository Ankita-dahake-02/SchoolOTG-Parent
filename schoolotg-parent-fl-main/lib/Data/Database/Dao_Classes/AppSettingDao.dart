import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/AppInfo.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/AppSetting.dart';

@dao
abstract class AppSettingDao {
  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertAppSetting(AppSetting appSetting);

  @Update()
  Future<void> updateAppSetting(AppSetting appSetting);

  @Query("select * from AppSetting")
  Future<AppSetting?> getAppSetting();

  @Query('SELECT * FROM AppInfo WHERE serverId = :serverAppInfoId')
  Future<AppInfo?> getAppInfoByServerId(int serverAppInfoId);

  @Query("DELETE FROM AppSetting")
  Future<void> deleteAll();
}
