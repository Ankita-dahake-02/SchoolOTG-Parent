import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class DivisionService extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final int serverId;

  final bool isOnlinePaymentAllowed;

  final bool isCCTVViewAllowed;

  final bool isVehicleTrackingAllowed;

  final String status;

  final DateTime createdOn;

  final int createdBy;

  final int modifiedBy;

  final DateTime modifiedOn;

  final int divisionId;

  final bool isEClassAllowed;

  final bool areReportsAllowed;

  final bool isResultCardAllowed;

  DivisionService(
      {this.id,
      required this.serverId,
      required this.isOnlinePaymentAllowed,
      required this.isCCTVViewAllowed,
      required this.isVehicleTrackingAllowed,
      required this.status,
      required this.createdOn,
      required this.createdBy,
      required this.modifiedBy,
      required this.modifiedOn,
      required this.divisionId,
      required this.isEClassAllowed,
      required this.areReportsAllowed,
      required this.isResultCardAllowed});
  factory DivisionService.fromJson(Map<String, dynamic> json, {int? localId}) {
    return DivisionService(
      id: localId,
      serverId: json["id"] ?? 0,
      isOnlinePaymentAllowed: json["isOnlinePaymentAllowed"] ?? false,
      isCCTVViewAllowed: json["isCCTVViewAllowed"] ?? false,
      isVehicleTrackingAllowed: json["isVehicleTrackingAllowed"] ?? false,
      isEClassAllowed: json["isEClassAllowed"] ?? false,
      areReportsAllowed: json["areReportsAllowed"] ?? false,
      isResultCardAllowed: json["isResultCardAllowed"] ?? false,
      status: json["status"]?.toString() ?? "",
      divisionId: json["divisionId"] ?? 0,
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
        isOnlinePaymentAllowed,
        isCCTVViewAllowed,
        isVehicleTrackingAllowed,
        isEClassAllowed,
        areReportsAllowed,
        isResultCardAllowed,
        status,
        divisionId
      ];
}
