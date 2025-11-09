import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class Student extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final String name;

  final String profilePic;

  final String phone;

  final String dob;

  final String gender;

  final String sotgCode;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int schoolBranchId;

  Student({
    this.id,
    required this.serverId,
    required this.name,
    required this.profilePic,
    required this.phone,
    required this.dob,
    required this.gender,
    required this.sotgCode,
    required this.status,
    required this.createdOn,
    required this.createdBy,
    required this.modifiedBy,
    required this.modifiedOn,
    required this.schoolBranchId,
  });

  factory Student.fromJson(Map<String, dynamic> json, {int? localId}) {
    return Student(
      id: localId,
      serverId: json['id'] ?? 0,
      name: json['name']?.toString() ?? '',
      profilePic: json['profilePic']?.toString() ?? '',
      phone: json['mobileNo']?.toString() ?? "",
      dob: json['dob']?.toString() ?? '',
      gender: json['gender']?.toString() ?? '',
      sotgCode: json['sotgCode']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      schoolBranchId: json['schoolBranchId'] ?? 0,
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
        profilePic,
        phone,
        dob,
        gender,
        sotgCode,
        status,
        schoolBranchId
      ];
}
