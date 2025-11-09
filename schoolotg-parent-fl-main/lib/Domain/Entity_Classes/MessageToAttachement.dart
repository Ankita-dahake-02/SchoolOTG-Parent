import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class MessageToAttachment extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String attachmentHash;

  final String messageHash;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int messageServerId;

  final int attachmentServerId;

  MessageToAttachment(
      {this.id,
      required this.serverId,
      required this.attachmentHash,
      required this.messageHash,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.messageServerId,
      required this.attachmentServerId});

  factory MessageToAttachment.fromJson(Map<String, dynamic> json,
      {int? localId}) {
    return MessageToAttachment(
      id: localId,
      serverId: json["id"],
      attachmentHash: json["attachmentHash"]?.toString() ?? "",
      messageHash: json["messageHash"]?.toString() ?? "",
      status: json["status"]?.toString() ?? "",
      messageServerId: json["messageId"] ?? 0,
      attachmentServerId: json["attachmentId"] ?? 0,
      createdOn: json["createdOn"] == null
          ? DateTime.now()
          : DateTime.parse(json["createdOn"]),
      createdBy: json["createdBy"] ?? 0,
      modifiedBy: json["modifiedBy"] ?? 0,
      modifiedOn: json["modifiedOn"] == null
          ? DateTime.now()
          : DateTime.parse(json["modifiedOn"]),
    );
  }

  @override
  List<Object?> get props => [
        serverId,
        attachmentHash,
        messageHash,
        status,
        messageServerId,
        attachmentServerId
      ];
}
