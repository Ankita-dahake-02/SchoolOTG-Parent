import 'package:floor/floor.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/AboutUs.dart';
// Assuming you have an AboutUs entity defined

@dao
abstract class AboutUsDao {
  @Query('SELECT * FROM AboutUs WHERE serverId = :serverAboutUsId')
  Future<AboutUs?> getAboutUsByServerId(int serverAboutUsId);

  @Insert(onConflict: OnConflictStrategy.ignore)
  Future<void> insertAboutUs(AboutUs aboutUs);

  @Update()
  Future<void> updateAboutUs(AboutUs aboutUs);

  @Query("DELETE FROM AboutUs")
  Future<void> deleteAll();

  @Query('SELECT * FROM AboutUs')
  Future<List<AboutUs>> getAllAboutUs();
}
