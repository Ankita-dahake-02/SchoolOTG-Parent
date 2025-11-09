import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class Attachment extends Equatable{
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String url;

  final String attachmentType;

  final String attachmentHashValue;

  final DateTime postedOn;

  final String attachmentName;

  final int flagNDY;

  const Attachment(
      {this.id,
      required this.serverId,
      required this.url,
      required this.attachmentType,
      required this.attachmentHashValue,
      required this.postedOn,
      required this.attachmentName,
      required this.flagNDY});
  factory Attachment.fromJson(Map<String, dynamic> json, {int? localId}) {
    return Attachment(
      id: localId,
      serverId: json["id"],
      url: json["url"]?.toString() ?? "",
      attachmentType: json["attachmentType"]?.toString() ?? "",
      attachmentHashValue: json["attachmentHash"]?.toString() ?? "",
      attachmentName: json["attachmentName"]?.toString() ?? "",
      postedOn: json["postedOn"] == null
          ? DateTime.now()
          : DateTime.parse(json["postedOn"]),
      flagNDY: 0,
    );
  }

  @override
  List<Object?> get props =>
      [serverId, url, attachmentType, attachmentHashValue, attachmentName];
}
