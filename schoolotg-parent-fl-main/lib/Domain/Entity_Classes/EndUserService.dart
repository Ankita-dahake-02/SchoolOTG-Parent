import 'package:floor/floor.dart';
import 'package:equatable/equatable.dart';

@entity
class EndUserService extends Equatable {
  @PrimaryKey(autoGenerate: true)
  final int? id;
  final int serverId;
  final bool isOnlinepaymentallowed;
  final bool isCCtveviewallowed;
  final bool isVehicleTrackingAllowed;
  final bool isEclassAllowed;
  final bool arereportsareallowed;
  final bool isResultCardAllowed;
  final String Status;
  final DateTime createdon;
  final int createdby;
  final int modifiedby;
  final DateTime modifiedon;
  final int studentid;

  EndUserService(
      {this.id,
      required this.serverId,
      required this.isOnlinepaymentallowed,
      required this.isCCtveviewallowed,
      required this.isVehicleTrackingAllowed,
      required this.isEclassAllowed,
      required this.arereportsareallowed,
      required this.isResultCardAllowed,
      required this.Status,
      required this.createdon,
      required this.createdby,
      required this.modifiedby,
      required this.modifiedon,
      required this.studentid});

  factory EndUserService.fromJson(Map<String, dynamic> json, {int? localId}) {
    return EndUserService(
      id: localId,
      serverId: json["id"] ?? 0,
      isOnlinepaymentallowed: json["isOnlinePaymentAllowed"] ?? false,
      isCCtveviewallowed: json["isCCTVViewAllowed"] ?? false,
      isVehicleTrackingAllowed: json["isVehicleTrackingAllowed"] ?? false,
      isEclassAllowed: json["isEClassAllowed"] ?? false,
      arereportsareallowed: json["areReportsAllowed"] ?? false,
      isResultCardAllowed: json["isResultCardAllowed"] ?? false,
      Status: json["status"]?.toString() ?? "",
      studentid: json["studentId"] ?? 0,
      createdon: json["createdOn"] == null
          ? DateTime.now()
          : DateTime.parse(json["createdOn"]),
      createdby: json["createdBy"] ?? 0,
      modifiedby: json["modifiedBy"] ?? 0,
      modifiedon: json["modifiedOn"] == null
          ? DateTime.now()
          : DateTime.parse(json["modifiedOn"]),
    );
  }

  @override
  List<Object?> get props => [
        serverId,
        isOnlinepaymentallowed,
        isCCtveviewallowed,
        isVehicleTrackingAllowed,
        isEclassAllowed,
        arereportsareallowed,
        isResultCardAllowed,
        Status,
        studentid
      ];
}
