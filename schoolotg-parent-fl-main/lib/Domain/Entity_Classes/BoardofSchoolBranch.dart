import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class BoardOfSchoolBranch extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int schoolBranchId;

  final int boardId;

  final String boardNoOfSchool;

  final String oldOrCurrent;

  final int educationalYearId;

  BoardOfSchoolBranch(
      {this.id,
      required this.serverId,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.schoolBranchId,
      required this.boardId,
      required this.boardNoOfSchool,
      required this.oldOrCurrent,
      required this.educationalYearId});

  factory BoardOfSchoolBranch.fromJson(Map<String, dynamic> json,
      {int? localId}) {
    return BoardOfSchoolBranch(
      id: localId,
      serverId: json["id"] ?? 0,
      status: json["status"]?.toString() ?? "",
      schoolBranchId: json["schoolBranchId"] ?? 0,
      boardId: json["boardId"] ?? 0,
      boardNoOfSchool: json["boardNoOfSchool"]?.toString() ?? "",
      oldOrCurrent: json["oldOrCurrent"]?.toString() ?? "",
      educationalYearId: json["educationalYearId"] ?? 0,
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
        status,
        schoolBranchId,
        boardId,
        boardNoOfSchool,
        oldOrCurrent,
        educationalYearId,
      ];
}
