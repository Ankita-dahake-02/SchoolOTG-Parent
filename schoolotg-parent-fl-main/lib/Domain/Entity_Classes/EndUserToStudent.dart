import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class EndUserToStudent extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final int serverId;
  final String relation;
  final String verificationStatus;
  final String status;
  final DateTime createdon;
  final String createdby;
  final String modifiedby;
  final DateTime modifiedon;
  final String rejectedby;
  final String rejectedon;
  final int parentId;
  final int studentId;

  EndUserToStudent(
      {this.id,
      required this.serverId,
      required this.relation,
      required this.verificationStatus,
      required this.status,
      required this.createdon,
      required this.createdby,
      required this.modifiedby,
      required this.modifiedon,
      required this.rejectedby,
      required this.rejectedon,
      required this.parentId,
      required this.studentId});

  factory EndUserToStudent.fromJson(Map<String, dynamic> json, {int? localId}) {
    return EndUserToStudent(
      id: localId,
      serverId: json["id"],
      relation: json["relation"]?.toString() ?? "",
      verificationStatus: json["verificationStatus"]?.toString() ?? "",
      status: json["status"]?.toString() ?? "",
      parentId: json["parentId"] ?? 0,
      studentId: json["studentId"] ?? 0,
      createdon: json["createdOn"] == null
          ? DateTime.now()
          : DateTime.parse(json["createdOn"]),
      createdby: json["createdBy"]?.toString() ?? "",
      modifiedby: json["modifiedBy"]?.toString() ?? "",
      modifiedon: json["modifiedOn"] == null
          ? DateTime.now()
          : DateTime.parse(json["modifiedOn"]),
      rejectedby: json["rejectedBy"]?.toString() ?? "",
      rejectedon: json["rejectedOn"]?.toString() ?? "",
    );
  }

  @override
  List<Object?> get props =>
      [serverId, relation, verificationStatus, status, parentId, studentId];
}
