// import 'package:floor/floor.dart';
// import 'package:equatable/equatable.dart';

// @entity
// class PaymentGatewayInfo extends Equatable{
//   @PrimaryKey(autoGenerate: true)
//   final int? id;

//   final int serverId;

//   final String name;

//   final String accessCode;

//   final int merchantId;

//   final String rsaKeyUrl;

//   final String redirectUrl;

//   final String cancelUrl;

//   final String status;

//   final DateTime createdOn;

//   final String createdBy;

//   final String modifiedBy;

//   final DateTime modifiedOn;

//   PaymentGatewayInfo(
//       {this.id,
//       required this.serverId,
//       required this.name,
//       required this.accessCode,
//       required this.merchantId,
//       required this.rsaKeyUrl,
//       required this.redirectUrl,
//       required this.cancelUrl,
//       required this.status,
//       required this.createdOn,
//       required this.createdBy,
//       required this.modifiedBy,
//       required this.modifiedOn});

//   factory PaymentGatewayInfo.fromJson(Map<String, dynamic> json,
//       {int? localId}) {
//     return PaymentGatewayInfo(
//       id: localId,
//       serverId: json["id"],
//       name: json["name"] ?? "",
//       accessCode: json["accessCode"] ?? "",
//       merchantId: json["merchantId"] ?? 0,
//       rsaKeyUrl: json["rsaKeyUrl"] ?? "",
//       redirectUrl: json["redirectUrl"] ?? "",
//       cancelUrl: json["cancelUrl"] ?? "",
//       status: json["status"] ?? "",
//       createdOn: json["createdOn"] == null
//           ? DateTime.now()
//           : DateTime.parse(json["createdOn"]),
//       createdBy: json["createdBy"].toString(),
//       modifiedBy: json["modifiedBy"].toString(),
//       modifiedOn: json["modifiedOn"] == null
//           ? DateTime.now()
//           : DateTime.parse(json["modifiedOn"]),
//     );
//   }  
//   @override
//   List<Object?> get props => [];
// }
