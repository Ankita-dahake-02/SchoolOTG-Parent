import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class Attendance extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String dayOfWeek;

  final String time;

  final String attendanceType;

  final DateTime createdOn;

  final String createdBy;

  final String modifiedBy;

  final DateTime modifiedOn;

  final int studentId;

  final int divisionId;

  final int subjectForDivisionId;

  final bool serverUpdated;

  final String attendanceHash;

  final String periodNumber;

  Attendance(
      {this.id,
      required this.serverId,
      required this.dayOfWeek,
      required this.time,
      required this.attendanceType,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.studentId,
      required this.divisionId,
      required this.subjectForDivisionId,
      required this.serverUpdated,
      required this.attendanceHash,
      required this.periodNumber});

  factory Attendance.fromJson(Map<String, dynamic> json, {int? localId}) {
    return Attendance(
      id: localId,
      serverId: json["id"] ?? 0,
      dayOfWeek: json["dayOfWeek"]?.toString() ?? "",
      time: json["time"]?.toString() ?? "",
      attendanceType: json["attendanceType"]?.toString() ?? "",
      studentId: json["studentId"] ?? 0,
      divisionId: json["divisionId"] ?? 0,
      subjectForDivisionId: json["subjectForDivisionId"] ?? 0,
      attendanceHash: json["attendanceHash"]?.toString() ?? "",
      periodNumber: json["periodNumber"]?.toString() ?? "",
      createdOn: json["createdOn"] != null
          ? DateTime.parse(json["createdOn"])
          : DateTime.now(),
      createdBy: json["createdBy"]?.toString() ?? "",
      modifiedBy: json["modifiedBy"]?.toString() ?? "",
      modifiedOn: json["modifiedOn"] != null
          ? DateTime.parse(json["modifiedOn"])
          : DateTime.now(),
      serverUpdated: json["serverUpdated"] ?? true,
    );
  }

  @override
  List<Object?> get props => [
        serverId,
        dayOfWeek,
        time,
        attendanceType,
        studentId,
        divisionId,
        subjectForDivisionId,
        attendanceHash,
        periodNumber
      ];
}
