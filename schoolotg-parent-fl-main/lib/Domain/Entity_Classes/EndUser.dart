import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class EndUser extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final int serverId;
  final int createdBy;
  final DateTime createdOn;
  final String deviceOsType;
  final String email;
  final String mobileNo;
  final String modelNo;
  final int modifiedBy;
  final DateTime modifiedOn;
  final String name;
  final String password;
  final String profilePicUrl;
  final String socialIdent;
  final String status;

  EndUser(
      {this.id,
      required this.serverId,
      required this.createdBy,
      required this.createdOn,
      required this.deviceOsType,
      required this.email,
      required this.mobileNo,
      required this.modelNo,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.name,
      required this.password,
      required this.profilePicUrl,
      required this.socialIdent,
      required this.status});

  factory EndUser.fromJson(Map<String, dynamic> json, {int? localId}) {
    return EndUser(
      id: localId,
      serverId: json["id"] ?? 0,
      name: json["name"]?.toString() ?? "",
      email: json["email"]?.toString() ?? "",
      mobileNo: json["mobileNo"]?.toString() ?? "",
      password: json["password"]?.toString() ?? "",
      status: json["status"]?.toString() ?? "",
      profilePicUrl: json["profilePicUrl"]?.toString() ?? "",
      deviceOsType: json["deviceOsType"]?.toString() ?? "",
      modelNo: json["modelNo"]?.toString() ?? "",
      socialIdent: json["socialIdent"]?.toString() ?? "",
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
        name,
        email,
        mobileNo,
        password,
        status,
        profilePicUrl,
        deviceOsType,
        modelNo,
        socialIdent,
      ];
}
