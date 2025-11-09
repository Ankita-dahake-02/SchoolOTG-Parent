// import 'package:floor/floor.dart';

// import 'package:schoolotg_parent/domain/entity/PaymentGatewayInfo.dart';

// @dao
// abstract class PaymentgatewayinfoDao {
//   @Query("select * from PaymentGatewayInfo")
//   Future<PaymentGatewayInfo?> getAllPaymentGatewayInfo();

//   @Insert(onConflict: OnConflictStrategy.ignore)
//   Future<void> insertPaymentGatewayInfo(PaymentGatewayInfo paymentGatewayInfo);

//   @Update()
//   Future<void> updatePaymentGatewayInfo(PaymentGatewayInfo paymentGatewayInfo);

//   @Query("select * from PaymentGatewayInfo where serverId = :serverId")
//   Future<PaymentGatewayInfo?> getPaymentGatewayInfoByServerId(int serverId);

//   @Query("DELETE FROM PaymentGatewayInfo")
//   Future<void> deleteAll();
// }
