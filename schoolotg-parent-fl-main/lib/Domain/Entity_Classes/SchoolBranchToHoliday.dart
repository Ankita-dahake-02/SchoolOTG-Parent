import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class SchoolBranchHoliday extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final int serverId;
  final String day;
  final String dayOfWeek;
  final String shortDesc;
  final String status;
  final DateTime createdOn;
  final int createdBy;
  final int modifiedBy;
  final DateTime modifiedOn;
  final int schoolBranchId;

  SchoolBranchHoliday(
      {this.id,
      required this.serverId,
      required this.day,
      required this.dayOfWeek,
      required this.shortDesc,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.schoolBranchId});

  factory SchoolBranchHoliday.fromJson(Map<String, dynamic> json,
      {int? localId}) {
    return SchoolBranchHoliday(
      id: localId,
      serverId: json["id"] ?? 0,
      day: json["day"]?.toString() ?? "",
      dayOfWeek: json["dayOfWeek"]?.toString() ?? "",
      shortDesc: json["shortDesc"]?.toString() ?? "",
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
        day,
        dayOfWeek,
        shortDesc,
        schoolBranchId,
        status,
      ];
}
