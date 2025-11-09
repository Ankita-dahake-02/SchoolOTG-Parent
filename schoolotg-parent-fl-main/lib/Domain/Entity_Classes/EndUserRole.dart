import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class EndUserRole extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final int serverId;
  final int createdBy;
  final int modifiedBy;
  final String createdOn;
  final String modifiedOn;
  final String role;
  final String status;
  final int endUserId;

  EndUserRole({
    this.id,
    required this.serverId,
    required this.createdBy,
    required this.createdOn,
    required this.modifiedBy,
    required this.modifiedOn,
    required this.role,
    required this.status,
    required this.endUserId,
  });

  factory EndUserRole.fromJson(Map<String, dynamic> json, {int? localId}) {
    return EndUserRole(
      id: localId,
      serverId: json["id"] ?? 0,
      role: json["role"]?.toString() ?? "",
      status: json["status"]?.toString() ?? "",
      endUserId: json["endUserId"] ?? 0,
      createdBy: json["createdBy"] ?? 0,
      createdOn: json["createdOn"]?.toString() ?? "",
      modifiedBy: json["modifiedBy"] ?? 0,
      modifiedOn: json["modifiedOn"]?.toString() ?? "",
    );
  }

  @override
  List<Object?> get props => [serverId, role, status, endUserId];
}
