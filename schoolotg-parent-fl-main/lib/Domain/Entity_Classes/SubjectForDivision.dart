import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class SubjectForDivision extends Equatable{
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int subjectId;

  final int divisionId;

  final bool disabledBySchool;

  final int educationalYearId;

  SubjectForDivision(
      {this.id,
      required this.serverId,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.subjectId,
      required this.divisionId,
      required this.disabledBySchool,
      required this.educationalYearId});

  factory SubjectForDivision.fromJson(Map<String, dynamic> json,
      {int? localId}) {
    return SubjectForDivision(
      id: localId,
      serverId: json['id'] ?? 0,
      status: json['status']?.toString() ?? '',
      subjectId: json['subjectId'] ?? 0,
      divisionId: json['divisionId'] ?? 0,
      disabledBySchool: json['disabledBySchool'] ?? false,
      educationalYearId: json['educationalYearId'] ?? 0,
      createdOn: json['createdOn'] == null
          ? DateTime.now()
          : DateTime.parse(json['createdOn']),
      createdBy: json['createdBy'] ?? 0,
      modifiedBy: json['modifiedBy'] ?? 0,
      modifiedOn: json['modifiedOn'] == null
          ? DateTime.now()
          : DateTime.parse(json['modifiedOn']),
    );
  }

  @override
  List<Object?> get props => [
        serverId,
        status,
        subjectId,
        divisionId,
        disabledBySchool,
        educationalYearId
      ];
}
