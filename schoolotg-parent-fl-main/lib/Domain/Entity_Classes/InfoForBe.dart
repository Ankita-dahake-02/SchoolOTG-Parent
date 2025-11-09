import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class InfoForBe extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;
  final String name;
  final String value;
  final String status;
  final DateTime createdOn;
  final String createdBy;
  final String modifiedBy;
  final DateTime modifiedOn;

  InfoForBe(
      {this.id,
      required this.serverId,
      required this.name,
      required this.value,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn});

  factory InfoForBe.fromJson(Map<String, dynamic> json, {int? localId}) {
    return InfoForBe(
        id: localId,
        serverId: json["id"],
        name: json["name"]?.toString() ?? "",
        value: json["value"]?.toString() ?? "",
        status: json["status"]?.toString() ?? "",
        createdOn: json["createdOn"] == null
            ? DateTime.now()
            : DateTime.parse(json["createdOn"]),
        createdBy: json["createdBy"]?.toString() ?? "",
        modifiedBy: json["modifiedBy"]?.toString() ?? "",
        modifiedOn: json["modifiedOn"] == null
            ? DateTime.now()
            : DateTime.parse(json["modifiedOn"]));
  }

  @override
  List<Object?> get props => [serverId, name, value, status];
}
