import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class Standard extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String name;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  Standard(
      {this.id,
      required this.serverId,
      required this.name,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn});

  factory Standard.fromJson(Map<String, dynamic> json, {int? localId}) {
    return Standard(
      id: localId,
      serverId: json["id"] ?? 0,
      name: json["name"]?.toString() ?? "",
      status: json["status"]?.toString() ?? "",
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
  List<Object?> get props => [serverId, name, status];
}
