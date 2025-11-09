import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class AppInfo extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final int serverId;

  final String message;

  final int numberOfTimes;

  final double version;

  final String status;

  final DateTime modifiedOn;

  final String infoMessageType;

  const AppInfo(
      {this.id,
      required this.serverId,
      required this.message,
      required this.numberOfTimes,
      required this.version,
      required this.status,
      required this.modifiedOn,
      required this.infoMessageType});

  factory AppInfo.fromJson(Map<String, dynamic> json, {int? localId}) {
    return AppInfo(
      id: localId,
      serverId: json["id"] ?? 0,
      message: json["message"]?.toString() ?? "",
      numberOfTimes: json["numberOfTimes"] ?? 0,
      version: json["version"] != null ? json["version"].toDouble() : 0.0,
      status: json["status"]?.toString() ?? "",
      modifiedOn: json["modifiedOn"] != null
          ? DateTime.parse(json["modifiedOn"])
          : DateTime.now(),
      infoMessageType: json["infoMessageType"]?.toString() ?? "",
    );
  }

  @override
  List<Object?> get props =>
      [serverId, message, numberOfTimes, version, status, infoMessageType];
}
