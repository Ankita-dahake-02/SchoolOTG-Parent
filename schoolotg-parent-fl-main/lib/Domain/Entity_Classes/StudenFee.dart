// import 'package:floor/floor.dart';
// import 'package:equatable/equatable.dart';

// @entity
// class StudentFees extends Equatable{
//   @PrimaryKey(autoGenerate: true)
//   final int? id;

//   final int serverId;

//   final double admissionFees;

//   final double totalAmount;

//   final double paidTillDate;

//   final double pendingAmount;

//   final String reminderOn;

//   final String studentFeesHash;

//   final String lastPaidOnDate;

//   final String status;

//   final DateTime createdOn;

//   final String createdBy;

//   final String modifiedBy;

//   final DateTime modifiedOn;

//   final int studentId;

//   final int divisionId;

//   final int subjectForDivisionId;

//   final bool serverUpdated;

//   final String hashValue;

//   final String feePaymentType;

//   final String feeMode;

//   final int educationalYearId;

//   StudentFees(
//       {this.id,
//       required this.serverId,
//       required this.admissionFees,
//       required this.totalAmount,
//       required this.paidTillDate,
//       required this.pendingAmount,
//       required this.reminderOn,
//       required this.studentFeesHash,
//       required this.lastPaidOnDate,
//       required this.status,
//       required this.createdOn,
//       required this.createdBy,
//       required this.modifiedBy,
//       required this.modifiedOn,
//       required this.studentId,
//       required this.divisionId,
//       required this.subjectForDivisionId,
//       required this.serverUpdated,
//       required this.hashValue,
//       required this.feePaymentType,
//       required this.feeMode,
//       required this.educationalYearId});

//   factory StudentFees.fromJson(Map<String, dynamic> json) {
//     return StudentFees(
//         serverId: json["id"],
//         admissionFees: json["id"],
//         totalAmount: json["id"],
//         paidTillDate: json["id"],
//         pendingAmount: json["id"],
//         reminderOn: json["id"],
//         studentFeesHash: json["id"],
//         lastPaidOnDate: json["id"],
//         status: json["id"],
//         createdOn: json["id"],
//         createdBy: json["id"],
//         modifiedBy: json["id"],
//         modifiedOn: json["id"],
//         studentId: json["id"],
//         divisionId: json["id"],
//         subjectForDivisionId: json["id"],
//         serverUpdated: json["id"],
//         hashValue: json["id"],
//         feePaymentType: json["id"],
//         feeMode: json["id"],
//         educationalYearId: json["id"]);
//   }  
//   @override
//   List<Object?> get props => [];
// }
