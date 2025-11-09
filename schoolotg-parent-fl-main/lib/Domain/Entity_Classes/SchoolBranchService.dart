import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class SchoolBranchService extends Equatable{
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final bool isCCTVViewAllowed;

  final bool isOnlinePaymentAllowed;

  final bool isVehicleTrackingAllowed;

  final bool isEClassAllowed;

  final bool areReportsAllowed;

  final bool isResultCardAllowed;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int schoolBranchId;

  SchoolBranchService(
      {this.id,
      required this.serverId,
      required this.isCCTVViewAllowed,
      required this.isOnlinePaymentAllowed,
      required this.isVehicleTrackingAllowed,
      required this.isEClassAllowed,
      required this.areReportsAllowed,
      required this.isResultCardAllowed,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.schoolBranchId});

 factory SchoolBranchService.fromJson(Map<String, dynamic> json,
      {int? localId}) {
    return SchoolBranchService(
      id: localId,
      serverId: json["id"] ?? 0,
      isCCTVViewAllowed: json["isCCTVViewAllowed"] ?? false,
      isOnlinePaymentAllowed: json["isOnlinePaymentAllowed"] ?? false,
      isVehicleTrackingAllowed: json["isVehicleTrackingAllowed"] ?? false,
      isEClassAllowed: json["isEClassAllowed"] ?? false,
      areReportsAllowed: json["areReportsAllowed"] ?? false,
      isResultCardAllowed: json["isResultCardAllowed"] ?? false,
      schoolBranchId: json["schoolBranchId"] ?? 0,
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
        isCCTVViewAllowed,
        isOnlinePaymentAllowed,
        isVehicleTrackingAllowed,
        isEClassAllowed,
        areReportsAllowed,
        isResultCardAllowed,
        schoolBranchId
      ];
}
