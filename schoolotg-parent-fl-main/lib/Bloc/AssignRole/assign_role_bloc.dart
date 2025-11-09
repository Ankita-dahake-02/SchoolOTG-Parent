import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:get/get.dart';
import 'package:schoolotg_parent/Bloc/AssignRole/assign_role_event.dart';
import 'package:schoolotg_parent/Bloc/AssignRole/assign_role_state.dart';
import 'package:http/http.dart' as http;
import 'package:schoolotg_parent/Data/Database/app_database.dart';
import 'package:schoolotg_parent/Domain/Entity_Classes/EndUserRole.dart';
import 'package:schoolotg_parent/Db_Operations/insert_update_localdatabase.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AssignRoleBloc extends Bloc<AssignRoleEvent, AssignRoleState> {
  AssignRoleBloc() : super(AssignRoleInitial()) {
    on<AssignRoleEvent>((event, emit) async {});
    on<SendOTP>(
      (event, emit) async {
        emit(UserInfoLoaded(isLoading: true));
        try {
          var headers = {'Content-Type': 'application/json'};
          var url = Uri.parse(
              'http://sotgapi.vedanshis.com:15100/api/sms/otp/${event.mobile}');
          var response = await http.post(
            url,
            headers: headers,
            body: json.encode({}),
          );

          if (response.statusCode == 200) {
            emit(OtpSent());
          } else {
            emit(AssignRoleError(response.reasonPhrase.toString().tr));
          }
        } catch (e) {
          emit(AssignRoleError("Failed to send OTP".tr));
        }
        emit(UserInfoLoaded(isLoading: false));
      },
    );

    on<VerifyOTP>(
      (event, emit) async {
        emit(UserInfoLoaded(isLoading: true));
        try {
          var headers = {'Content-Type': 'text/plain'};
          var url = Uri.parse(
              'http://sotgapi.vedanshis.com:15100/api/sms/verifyotp/${event.mobile}');
          print("mobile number-${event.mobile} otp-${event.otpCode}");
          var response = await http.post(
            url,
            headers: headers,
            body: event.otpCode,
          );

          if (response.statusCode == 200) {
            if (response.body.contains("Failed")) {
              emit(AssignRoleError("Incorrect OTP!".tr));
            } else if (response.body.contains("Success")) {
              emit(OtpVerified());
            }
          } else {
            emit(AssignRoleError(response.reasonPhrase.toString()));
          }
        } catch (e) {
          emit(AssignRoleError("Failed to verify OTP".tr));
        }
        emit(UserInfoLoaded(isLoading: false));
      },
    );

    on<SaveRole>(
      (event, emit) async {
        emit(UserInfoLoaded(isLoading: true));
        try {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          String token = (prefs.getString('idToken') ?? "");
          int enduserId = (prefs.getInt('userId') ?? 0);

          var headers = {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          };

          var request = http.Request(
            'POST',
            Uri.parse(
                'http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-users/assign-new-role'),
          );
          request.headers.addAll(headers);
          request.body = json.encode({
            "schoolOTGCode": event.schoolcode,
            "teacherIdent": event.teachercode,
            "userId": enduserId,
            "userRoleType": 2
          });

          http.StreamedResponse response = await request.send();
          if (response.statusCode == 200) {
            String responseBody = await response.stream.bytesToString();
            final decodedResponseBody = jsonDecode(responseBody);
            int errorcode = decodedResponseBody["errorCode"];
            if (errorcode == 103) {
              emit(AssignRoleError(
                  "Your account is disabled. Please contact support to enable it"
                      .tr));
            } else if (errorcode == 106) {
              emit(AssignRoleError(
                  "Incorrect School Code provided. Please try again using correct Code"
                      .tr));
            } else if (errorcode == 107) {
              emit(AssignRoleError(
                  "School is disabled. Hence cannot assign role TEACHER. Please contact School"
                      .tr));
            } else if (errorcode == 108 ||
                errorcode == 112 ||
                errorcode == 113) {
              emit(AssignRoleError(
                  "Incorrect Teacher code provided. Please try again using correct code"
                      .tr));
            } else if (errorcode == 109) {
              emit(AssignRoleError(
                  "Teacher account that you want to assign is disabled. Please contact School"
                      .tr));
            } else if (errorcode == 111) {
              emit(AssignRoleError(
                  "Failed to assign Teacher role. Please try again after sometime"
                      .tr));
            } else if (errorcode == 0) {
              final database = await $FloorAppDatabase
                  .databaseBuilder('sotg_parent.db')
                  .build();
              // -----------------------------2)endUserRoleDTOs
              await syncData<EndUserRole>(
                dtoList: decodedResponseBody["endUserRoleDTOs"],
                dtoName: "listOfEndndUserRoleDTOs",
                getByServerId: database.endUserRoleDao.getUserRoleByServerId,
                insertEntity: database.endUserRoleDao.insertUserRole,
                updateEntity: database.endUserRoleDao.updateUserRole,
                fromJson: EndUserRole.fromJson,
                entityName: "EndUserRole",
              );
              emit(SaveAssignedRole());
            }
          } else {
            emit(AssignRoleError("Failed to assign Teacher role".tr));
          }
        } catch (e) {
          emit(AssignRoleError("Failed to assign Teacher role".tr));
        }
        emit(UserInfoLoaded(isLoading: false));
      },
    );
  }
}
