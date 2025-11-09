import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:schoolotg_parent/Bloc/Signup/sign_up_event.dart';
import 'package:schoolotg_parent/Bloc/Signup/sign_up_state.dart';
import 'package:schoolotg_parent/Network/model/reg_request.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc() : super(AuthenticationInitialState()) {
    on<AuthenticationEvent>((event, emit) {});

    on<SignUpInitiatedUser>((event, emit) async {
      emit(AuthenticationLoadingState(isLoading: true));
      try {
        final url = Uri.parse(
            'http://sotgapi.vedanshis.com:15100/api/users/checkinputs-and-send-otp');
        final headers = {
          'Content-Type': 'application/json',
        };
        Map<String, dynamic> requestBody = {
          "mobile": event.mobile,
          "sotgCode": "",
          "sotgCodeType": 0
        };
        var response = await http.post(
          url,
          headers: headers,
          body: jsonEncode(requestBody),
        );
        if (response.statusCode == 200) {
          if (response.body.contains("Mobile number already exists!".tr)) {
            emit(
                AuthenticationFailureState("Mobile number already exists!".tr));
          } else {
            emit(AuthenticationSuccessState());
          }
        } else {
          emit(AuthenticationFailureState(response.reasonPhrase.toString()));
        }
      } catch (e) {
        emit(AuthenticationFailureState(
            "Signup failed ! Unable to send OTP".tr));
      }
      emit(AuthenticationLoadingState(isLoading: false));
    });

    on<VerifyOtpEvent>((event, emit) async {
      emit(AuthenticationLoadingState(isLoading: true));
      try {
        final headers = {'Content-Type': 'text/plain'};
        final url = Uri.parse(
            'http://sotgapi.vedanshis.com:15100/api/sms/verifyotp/${event.mobile}');
        print("mobile number-${event.mobile} otp-${event.otp}");
        var response = await http.post(
          url,
          headers: headers,
          body: event.otp,
        );
        if (response.statusCode == 200) {
          if (response.body.contains("Failed")) {
            emit(AuthenticationFailureState("Incorrect OTP!".tr));
          } else if (response.body.contains("Success")) {
            try {
              final apiUrl = Uri.parse(
                  'http://sotgapi.vedanshis.com:15100/api/users/complete-registration');

              final managedUser = ManagedUserVm(
                activated: true,
                authorities: ["ROLE_USER"],
                createdBy: "",
                createdDate: DateTime.now().toUtc(),
                email: event.email,
                firstName: event.name,
                id: 0,
                imageUrl: "",
                lastModifiedBy: "",
                lastModifiedDate: DateTime.now().toUtc(),
                lastName: "",
                login: event.mobile,
                password: event.password,
              );

              final completeRegRequestBody = {
                'managedUserVM': managedUser.toJson(),
                'mobileOsType': 'Android',
                'modelNo': 'RMX3360',
                'otp': event.otp,
                'roleType': 1,
                'sotgEntityCode': '',
                'sotgEntityCodeType': 0,
                'sotgUserEnteredCode': '',
              };

              final completeRegresponse = await http.post(
                apiUrl,
                headers: {'Content-Type': 'application/json'},
                body: jsonEncode(completeRegRequestBody),
              );

              if (completeRegresponse.statusCode == 200) {
                emit(AuthenticationSuccessState());
              } else {
                emit(AuthenticationFailureState(
                    response.reasonPhrase.toString()));
              }
            } catch (e) {
              emit(AuthenticationFailureState(
                  "Signup failed ! Unable to create account".tr));
            }
          }
        } else {
          emit(AuthenticationFailureState(response.reasonPhrase.toString()));
        }
      } catch (e) {
        emit(AuthenticationFailureState(
            "Signup failed ! Unable to verify OTP".tr));
      }
      emit(AuthenticationLoadingState(isLoading: false));
    });
  }
}
