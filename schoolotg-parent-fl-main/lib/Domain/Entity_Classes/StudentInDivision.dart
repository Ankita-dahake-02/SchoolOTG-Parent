import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class StudentInDivision extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final int rollNo;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int studentId;

  final int divisionId;

  final int stdOfSbId;

  final int subjectForDivisionId;

  StudentInDivision(
      {this.id,
      required this.serverId,
      required this.rollNo,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.studentId,
      required this.divisionId,
      required this.stdOfSbId,
      required this.subjectForDivisionId});

  factory StudentInDivision.fromJson(Map<String, dynamic> json,
      {int? localId}) {
    return StudentInDivision(
      id: localId,
      serverId: json["id"] ?? 0,
      rollNo: json["rollNo"] ?? 0,
      status: json["status"]?.toString() ?? "",
      studentId: json["studentId"] ?? 0,
      divisionId: json["divisionId"] ?? 0,
      subjectForDivisionId: json["subjectForDivisionId"] ?? 0,
      stdOfSbId: json["stdOfSbId"] ?? 0,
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
        rollNo,
        status,
        studentId,
        divisionId,
        subjectForDivisionId,
        stdOfSbId
      ];
}
