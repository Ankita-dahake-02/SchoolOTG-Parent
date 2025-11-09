// import 'package:floor/floor.dart';
// import 'package:equatable/equatable.dart';

// @entity
// class SchoolBranchToPaymentAgreement extends Equatable{
//   @PrimaryKey(autoGenerate: true)
//   final int? id;

//   final int serverId;
//   final String currency;
//   final bool agreementSigned;
//   final String status;
//   final int schoolBranchId;
//   final DateTime createdOn;
//   final String createdBy;
//   final String modifiedBy;
//   final DateTime modifiedOn;

//   SchoolBranchToPaymentAgreement(
//       {this.id,
//       required this.serverId,
//       required this.currency,
//       required this.agreementSigned,
//       required this.status,
//       required this.schoolBranchId,
//       required this.createdOn,
//       required this.createdBy,
//       required this.modifiedBy,
//       required this.modifiedOn});

//   factory SchoolBranchToPaymentAgreement.fromJson(Map<String, dynamic> json,
//       {int? localId}) {
//     return SchoolBranchToPaymentAgreement(
//         id: localId,
//         serverId: json["id"],
//         currency: json["currency"] ?? "",
//         agreementSigned: json["agreementSigned"] ?? "",
//         status: json["status"] ?? "",
//         schoolBranchId: json["schoolBranchId"] ?? 0,
//         createdOn: json["createdOn"] == null
//             ? DateTime.now()
//             : DateTime.parse(json["createdOn"]),
//         createdBy: json["createdBy"].toString(),
//         modifiedBy: json["modifiedBy"].toString(),
//         modifiedOn: json["modifiedOn"] == null
//             ? DateTime.now()
//             : DateTime.parse(json["modifiedOn"]));
//   }  
//   @override
//   List<Object?> get props => [];
// }
