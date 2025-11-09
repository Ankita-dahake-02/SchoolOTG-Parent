import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class DetailsCctvForStreaming extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String url;

  final int subjectId;

  final int subjectForDivisionId;

  final int divisionId;

  final int studentId;

  DetailsCctvForStreaming(
      {this.id,
      required this.serverId,
      required this.url,
      required this.subjectId,
      required this.subjectForDivisionId,
      required this.divisionId,
      required this.studentId});

  factory DetailsCctvForStreaming.fromJson(Map<String, dynamic> json,
      {int? localId}) {
    return DetailsCctvForStreaming(
        id: localId,
        serverId: json["id"],
        url: json["url"]?.toString() ?? "",
        subjectId: json["subjectId"] ?? 0,
        subjectForDivisionId: json["subjectForDivisionId"] ?? 0,
        divisionId: json["divisionId"] ?? 0,
        studentId: json["studentId"] ?? 0);
  }

  @override
  List<Object?> get props =>
      [serverId, url, divisionId, studentId];
}
