import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class StandardOfSchoolBranch extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int standardId;

  final int schoolBranchId;

  final int boardOfSbId;

  final String genre;

  StandardOfSchoolBranch(
      {this.id,
      required this.serverId,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.standardId,
      required this.schoolBranchId,
      required this.boardOfSbId,
      required this.genre});

  factory StandardOfSchoolBranch.fromJson(Map<String, dynamic> json,
      {int? localId}) {
    return StandardOfSchoolBranch(
      id: localId,
      serverId: json["id"] ?? 0,
      status: json["status"]?.toString() ?? "",
      standardId: json["standardId"] ?? 0,
      schoolBranchId: json["schoolBranchId"] ?? 0,
      boardOfSbId: json["boardOfSbId"] ?? 0,
      genre: json["genre"]?.toString() ?? "",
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
  List<Object?> get props =>
      [serverId, status, standardId, schoolBranchId, boardOfSbId, genre];
}
