// To parse this JSON data, do
//
//     final registrationRequest = registrationRequestFromJson(jsonString);

import 'dart:convert';

RegistrationRequest registrationRequestFromJson(String str) => RegistrationRequest.fromJson(json.decode(str));

String registrationRequestToJson(RegistrationRequest data) => json.encode(data.toJson());

class RegistrationRequest {
    ManagedUserVm managedUserVm;
    String mobileOsType;
    String modelNo;
    String otp;
    int roleType;
    String sotgEntityCode;
    int sotgEntityCodeType;
    String sotgUserEnteredCode;

    RegistrationRequest({
        required this.managedUserVm,
        required this.mobileOsType,
        required this.modelNo,
        required this.otp,
        required this.roleType,
        required this.sotgEntityCode,
        required this.sotgEntityCodeType,
        required this.sotgUserEnteredCode,
    });

    factory RegistrationRequest.fromJson(Map<String, dynamic> json) => RegistrationRequest(
        managedUserVm: ManagedUserVm.fromJson(json["managedUserVM"]),
        mobileOsType: json["mobileOsType"],
        modelNo: json["modelNo"],
        otp: json["otp"],
        roleType: json["roleType"],
        sotgEntityCode: json["sotgEntityCode"],
        sotgEntityCodeType: json["sotgEntityCodeType"],
        sotgUserEnteredCode: json["sotgUserEnteredCode"],
    );

    Map<String, dynamic> toJson() => {
        "managedUserVM": managedUserVm.toJson(),
        "mobileOsType": mobileOsType,
        "modelNo": modelNo,
        "otp": otp,
        "roleType": roleType,
        "sotgEntityCode": sotgEntityCode,
        "sotgEntityCodeType": sotgEntityCodeType,
        "sotgUserEnteredCode": sotgUserEnteredCode,
    };
}

class ManagedUserVm {
    bool activated;
    List<String> authorities;
    String createdBy;
    DateTime createdDate;
    String email;
    String firstName;
    int id;
    String imageUrl;
    String lastModifiedBy;
    DateTime lastModifiedDate;
    String lastName;
    String login;
    String password;

    ManagedUserVm({
        required this.activated,
        required this.authorities,
        required this.createdBy,
        required this.createdDate,
        required this.email,
        required this.firstName,
        required this.id,
        required this.imageUrl,
        required this.lastModifiedBy,
        required this.lastModifiedDate,
        required this.lastName,
        required this.login,
        required this.password,
    });

    factory ManagedUserVm.fromJson(Map<String, dynamic> json) => ManagedUserVm(
        activated: json["activated"],
        authorities: List<String>.from(json["authorities"].map((x) => x)),
        createdBy: json["createdBy"],
        createdDate: DateTime.parse(json["createdDate"]),
        email: json["email"],
        firstName: json["firstName"],
        id: json["id"],
        imageUrl: json["imageUrl"],
        lastModifiedBy: json["lastModifiedBy"],
        lastModifiedDate: DateTime.parse(json["lastModifiedDate"]),
        lastName: json["lastName"],
        login: json["login"],
        password: json["password"],
    );

    Map<String, dynamic> toJson() => {
        "activated": activated,
        "authorities": List<dynamic>.from(authorities.map((x) => x)),
        "createdBy": createdBy,
        "createdDate": createdDate.toIso8601String(),
        "email": email,
        "firstName": firstName,
        "id": id,
        "imageUrl": imageUrl,
        "lastModifiedBy": lastModifiedBy,
        "lastModifiedDate": lastModifiedDate.toIso8601String(),
        "lastName": lastName,
        "login": login,
        "password": password,
    };
}
