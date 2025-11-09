import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class MessageType extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final int serverId;
  final String name;
  final String type;
  final String Icon;

  MessageType(
      {this.id,
      required this.serverId,
      required this.name,
      required this.type,
      required this.Icon});

  factory MessageType.fromJson(Map<String, dynamic> json, {int? localId}) {
    return MessageType(
      id: localId,
      serverId: json["id"] ?? 0,
      name: json["name"]?.toString() ?? "",
      type: json["type"]?.toString() ?? "",
      Icon: json["icon"]?.toString() ?? "",
    );
  }

  @override
  List<Object?> get props => [
        serverId,
        name,
        type,
        Icon,
      ];
}
