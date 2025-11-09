import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class StudentHoursForDivision extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String date;

  final String dayOfWeek;

  final int numberOfHours;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int studentId;

  final int divisionId;

  final int subjectForDivisionId;

  StudentHoursForDivision(
      {this.id,
      required this.serverId,
      required this.date,
      required this.dayOfWeek,
      required this.numberOfHours,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.studentId,
      required this.divisionId,
      required this.subjectForDivisionId});

  factory StudentHoursForDivision.fromJson(Map<String, dynamic> json,
      {int? localId}) {
    return StudentHoursForDivision(
      id: localId,
      serverId: json["id"] ?? 0,
      date: json["date"]?.toString() ?? "",
      dayOfWeek: json["dayOfWeek"]?.toString() ?? "",
      status: json["status"]?.toString() ?? "",
      numberOfHours: json["numberOfHours"] ?? 0,
      divisionId: json["divisionId"] ?? 0,
      subjectForDivisionId: json["subjectForDivisionId"] ?? 0,
      studentId: json["studentId"] ?? 0,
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
        date,
        dayOfWeek,
        status,
        numberOfHours,
        divisionId,
        subjectForDivisionId,
        studentId
      ];
}
