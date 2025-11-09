import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class Timetable extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final DateTime startTime;

  final DateTime endTime;

  final String dayOfWeek;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int subjectForDivisionId;


  Timetable(
      {this.id,
      required this.serverId,
      required this.startTime,
      required this.endTime,
      required this.dayOfWeek,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.subjectForDivisionId});

  factory Timetable.fromJson(Map<String, dynamic> json, {int? localId}) {
    return Timetable(
      id: localId,
      serverId: json['id'] ?? 0,
      startTime: json["startTime"] != null
          ? DateTime.parse(json["startTime"])
          : DateTime.now(),
      endTime: json["endTime"] != null
          ? DateTime.parse(json["endTime"])
          : DateTime.now(),
      dayOfWeek: json['dayOfWeek']?.toString() ?? '',
      status: json['status']?.toString() ?? "",
      subjectForDivisionId: json['subjectForDivisionId'] ?? 0,
      createdOn: json["createdOn"] != null
          ? DateTime.parse(json["createdOn"])
          : DateTime.now(),
      createdBy: json['createdBy'] ?? 0,
      modifiedBy: json['modifiedBy'] ?? 0,
      modifiedOn: json["modifiedOn"] != null
          ? DateTime.parse(json["modifiedOn"])
          : DateTime.now(),
    );
  }

  @override
  List<Object?> get props => [
        serverId,
        startTime.toUtc().toIso8601String(),
        endTime.toUtc().toIso8601String(),
        dayOfWeek,
        status,
        subjectForDivisionId
      ];
}
