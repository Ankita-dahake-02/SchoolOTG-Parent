import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class Messages extends Equatable{
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final int serverId;
  final String text;
  final DateTime postedOn;
  final DateTime scheduledOn;
  final int postedFor;
  final int postedBy;
  final String roleType;
  final String genderSpecific;
  final String messageHash;
  final int schoolBranchId;
  final int divisionId;
  final int subjectForDivisionId;
  final int TypeId;

  Messages(
      {this.id,
      required this.serverId,
      required this.text,
      required this.postedOn,
      required this.scheduledOn,
      required this.postedFor,
      required this.postedBy,
      required this.roleType,
      required this.genderSpecific,
      required this.messageHash,
      required this.schoolBranchId,
      required this.divisionId,
      required this.subjectForDivisionId,
      required this.TypeId});

  factory Messages.fromJson(Map<String, dynamic> json, {int? localId}) {
    return Messages(
        id: localId,
        serverId: json["id"],
        text: json["text"]?.toString() ?? "",
        postedOn: json["postedOn"] == null
            ? DateTime.now()
            : DateTime.parse(json["postedOn"]),
        scheduledOn: json["scheduledOn"] == null
            ? DateTime.now()
            : DateTime.parse(json["scheduledOn"]),
        postedFor: json["postedFor"] ?? 0,
        postedBy: json["postedBy"] ?? 0,
        roleType: json["roleType"]?.toString() ?? "",
        genderSpecific: json["genderSpecific"]?.toString() ?? "",
        messageHash: json["messageHash"]?.toString() ?? "",
        schoolBranchId: json["schoolBranchId"] ?? 0,
        divisionId: json["divisionId"] ?? 0,
        subjectForDivisionId: json["subjectForDivisionId"] ?? 0,
        TypeId: json["typeId"] ?? 0);
  }

  @override
  List<Object?> get props => [
        serverId,
        text,
        postedFor,
        postedBy,
        roleType,
        genderSpecific,
        messageHash,
        schoolBranchId,
        divisionId,
        subjectForDivisionId,
        TypeId
      ];
}
