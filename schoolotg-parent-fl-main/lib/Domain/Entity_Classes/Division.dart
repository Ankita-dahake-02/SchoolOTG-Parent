import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class Division extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final DateTime startDate;

  final DateTime endDate;

  final String name;

  final String divType;

  final double eachPeriodLength;

  final double firstRecessLength;

  final double secondRecessLength;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int standardOfSbId;

  final int sbCctvDetailsId;

  final int educationalYearId;

  Division(
      {this.id,
      required this.serverId,
      required this.startDate,
      required this.endDate,
      required this.name,
      required this.divType,
      required this.eachPeriodLength,
      required this.firstRecessLength,
      required this.secondRecessLength,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.standardOfSbId,
      required this.sbCctvDetailsId,
      required this.educationalYearId});
  factory Division.fromJson(Map<String, dynamic> json, {int? localId}) {
    return Division(
      id: localId,
      serverId: json["id"] ?? 0,
      startDate: json["startDate"] != null
          ? DateTime.parse(json["startDate"])
          : DateTime.now(),
      endDate: json["endDate"] != null
          ? DateTime.parse(json["endDate"])
          : DateTime.now(),
      name: json["name"]?.toString() ?? "",
      divType: json["divType"]?.toString() ?? "",
      eachPeriodLength: (json["eachPeriodLength"] ?? 0.0).toDouble(),
      firstRecessLength: (json["firstRecessLength"] ?? 0.0).toDouble(),
      secondRecessLength: (json["secondRecessLength"] ?? 0.0).toDouble(),
      status: json["status"]?.toString() ?? "",
      standardOfSbId: json["standardOfSbId"] ?? 0,
      sbCctvDetailsId: json["sbCctvDetailsId"] ?? 0,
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
        startDate.toUtc().toIso8601String(),
        endDate.toUtc().toIso8601String(),
        name,
        divType,
        eachPeriodLength,
        firstRecessLength,
        secondRecessLength,
        status,
        standardOfSbId,
        sbCctvDetailsId,
        educationalYearId
      ];
}
