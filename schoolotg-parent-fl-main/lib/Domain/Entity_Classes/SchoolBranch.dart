import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class SchoolBranch extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String name;

  final String otgCode;

  final String address;

  final String city;

  final String state;

  final String pinCode;

  final String country;

  final String phone1;

  final String phone2;

  final String logo;

  final String website;

  final String email;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final String desc;

  final String localLogoPath;

  final int schoolFranchiseId;

  SchoolBranch(
      {this.id,
      required this.serverId,
      required this.name,
      required this.otgCode,
      required this.address,
      required this.city,
      required this.state,
      required this.pinCode,
      required this.country,
      required this.phone1,
      required this.phone2,
      required this.logo,
      required this.website,
      required this.email,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.desc,
      required this.localLogoPath,
      required this.schoolFranchiseId});

  factory SchoolBranch.fromJson(Map<String, dynamic> json, {int? localId}) {
    return SchoolBranch(
      id: localId,
      serverId: json["id"] ?? 0,
      name: json["name"]?.toString() ?? "",
      otgCode: json["sotgCode"]?.toString() ?? "",
      address: json["address"]?.toString() ?? "",
      city: json["city"]?.toString() ?? "",
      state: json["state"]?.toString() ?? "",
      pinCode: json["pinCode"]?.toString() ?? "",
      country: json["country"]?.toString() ?? "",
      phone1: json["contactNo1"]?.toString() ?? "",
      phone2: json["contactNo2"]?.toString() ?? "",
      logo: json["logo"]?.toString() ?? "",
      website: json["website"]?.toString() ?? "",
      email: json["contactMail"]?.toString() ?? "",
      status: json["status"]?.toString() ?? "",
      desc: json["shortDesc"]?.toString() ?? "",
      localLogoPath: json["localLogoPath"]?.toString() ?? "",
      schoolFranchiseId: json["schoolFranchiseId"] ?? 0,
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
        otgCode,
        address,
        city,
        state,
        pinCode,
        country,
        phone1,
        phone2,
        logo,
        website,
        email,
        status,
        desc,
        localLogoPath,
        schoolFranchiseId
      ];
}
