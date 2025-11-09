// import 'package:floor/floor.dart';
// import 'package:equatable/equatable.dart';

// @entity
// class SubjectAndDivisionFee extends Equatable{
//   @PrimaryKey(autoGenerate: true)
//   final int? id;

//   final int serverId;

//   final int totalAmount;

//   final String status;

//   final DateTime createdOn;

//   final String createdBy;

//   final String modifiedBy;

//   final DateTime modifiedOn;

//   final int divisionId;

//   final int subjectForDivisionId;

//   final bool serverUpdated = true;

//   final String hashValue;

//   final String feesTypes;

//   final int educationalYearId;

//   SubjectAndDivisionFee(
//       {this.id,
//       required this.serverId,
//       required this.totalAmount,
//       required this.status,
//       required this.createdOn,
//       required this.createdBy,
//       required this.modifiedBy,
//       required this.modifiedOn,
//       required this.divisionId,
//       required this.subjectForDivisionId,
//       required this.hashValue,
//       required this.feesTypes,
//       required this.educationalYearId});

//   factory SubjectAndDivisionFee.fromJson(Map<String, dynamic> json,
//       {int? localId}) {
//     return SubjectAndDivisionFee(
//         id: localId,
//         serverId: json["id"],
//         totalAmount: json["totalAmount"] ?? "",
//         status: json["status"] ?? "",
//         createdOn: json["createdOn"] == null
//             ? DateTime.now()
//             : DateTime.parse(json["createdOn"]),
//         createdBy: json["createdBy"].toString(),
//         modifiedBy: json["modifiedBy"].toString(),
//         modifiedOn: json["modifiedOn"] == null
//             ? DateTime.now()
//             : DateTime.parse(json["modifiedOn"]),
//         divisionId: json["divisionId"] ?? 0,
//         subjectForDivisionId: json["subjectForDivisionId"] ?? 0,
//         hashValue: "",
//         feesTypes: json["feesTypes"] ?? "",
//         educationalYearId: json["educationalYearId"] ?? 0);
//   }
    
//   @override
//   List<Object?> get props => [];
// }
