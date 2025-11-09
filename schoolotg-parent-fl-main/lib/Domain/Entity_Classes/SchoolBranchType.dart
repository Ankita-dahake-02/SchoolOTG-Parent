import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class SchoolBranchType extends Equatable{
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String type;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int schoolBranchId;

  SchoolBranchType(
      {this.id,
      required this.serverId,
      required this.type,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.schoolBranchId,});

  factory SchoolBranchType.fromJson(Map<String, dynamic> json, {int? localId}) {
    return SchoolBranchType(
      id: localId,
      serverId: json["id"] ?? 0,
      type: json["typeOfSchool"]?.toString() ?? "",
      schoolBranchId: json["schoolBranchId"] ?? 0,
      status: json["status"]?.toString() ?? "",
      createdOn: json["createdOn"] != null
          ? DateTime.parse(json["createdOn"])
          : DateTime.now(),
      createdBy: json["createdBy"] ?? 0,
      modifiedBy: json["modifiedBy"] ?? 0,
      modifiedOn: json["modifiedOn"] != null
          ? DateTime.parse(json["modifiedOn"])
          : DateTime.now(),
    );
  }

  @override
  List<Object?> get props => [
        serverId,
        type,
        schoolBranchId,
        status,
      ];
}
