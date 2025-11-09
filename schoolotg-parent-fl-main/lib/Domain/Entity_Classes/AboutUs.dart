import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class AboutUs extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final int serverId;
  final String companyName;
  final String contactNo1;
  final String contactNo2;
  final String email;
  final String city;
  final String website;

  AboutUs({
    this.id,
    required this.serverId,
    required this.companyName,
    required this.contactNo1,
    required this.contactNo2,
    required this.email,
    required this.city,
    required this.website,
  });
  factory AboutUs.fromJson(Map<String, dynamic> json, {int? localId}) {
    return AboutUs(
      id: localId,
      serverId: json["id"] ?? 0,
      companyName: json["companyName"]?.toString() ?? "",
      contactNo1: json["contactNo1"]?.toString() ?? "",
      contactNo2: json["contactNo2"]?.toString() ?? "",
      email: json["email"]?.toString() ?? "",
      city: json["city"]?.toString() ?? "",
      website: json["website"]?.toString() ?? ""
    );
  }

  @override
  List<Object?> get props =>
      [serverId, companyName, contactNo1, contactNo2, email, city, website];
}
