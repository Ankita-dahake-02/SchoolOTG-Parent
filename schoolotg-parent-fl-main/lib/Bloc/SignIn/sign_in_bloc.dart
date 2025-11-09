import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:schoolotg_parent/Bloc/SignIn/sign_in_event.dart';
import 'package:schoolotg_parent/Bloc/SignIn/sign_in_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc() : super(SignInitiateState()) {
    on<SignInEvent>((event, emit) async {
      if (event is SignInButtonEvent) {
        emit(SignInLoadingState(isLoading: true));
        try {
          final AuthApiUrl =
              Uri.parse("http://sotgapi.vedanshis.com:15100/api/authenticate");
          final http.Response authenticateApiResponse = await http.post(
            AuthApiUrl,
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              "username": event.username,
              "password": event.password,
              "rememberMe": true,
            }),
          );
          if (authenticateApiResponse.statusCode == 200) {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            final Map<String, dynamic> authApiResponseBody =
                jsonDecode(authenticateApiResponse.body);
            final String idToken = authApiResponseBody["id_token"];

            try {
              final mobileNo = event.username;
              final getUserByMobileNoApiUrl = Uri.parse(
                  "http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-users/get-by-mobile-no/$mobileNo");
              final headers = {
                'Authorization': 'Bearer $idToken',
                'Content-Type': 'application/json',
              };
              final getUserByMobileNoApiResponse = await http.get(
                getUserByMobileNoApiUrl,
                headers: headers,
              );
              if (getUserByMobileNoApiResponse.statusCode == 200) {
                final Map<String, dynamic> endUserApiResponseBody =
                    jsonDecode(getUserByMobileNoApiResponse.body);
                try {
                  final endUserRolesApiUrl = Uri.parse(
                      "http://sotgapi.vedanshis.com:15100/services/sotgrest/api/end-user-roles");
                  final headers = {
                    'Content-Type': 'application/json',
                    'Authorization': 'Bearer $idToken',
                  };
                  final endUserRolesApiResponse = await http.get(
                    endUserRolesApiUrl,
                    headers: headers,
                  );
                  if (endUserRolesApiResponse.statusCode == 200) {
                    final decodedEndUserRolesApiResponseBody =
                        jsonDecode(endUserRolesApiResponse.body);
                    bool matchFound = false;
                    bool hasParentRole = false;
                    bool isParentInactive = false;

                    for (final enduserRole
                        in decodedEndUserRolesApiResponseBody) {
                      if (enduserRole["endUserId"] ==
                          endUserApiResponseBody["id"]) {
                        matchFound = true;
                        if (enduserRole["role"] == "PARENT") {
                          hasParentRole = true;
                          if (enduserRole["status"] == "ACTIVE") {
                            prefs.setString('idToken', idToken);
                            prefs.setString('enduserMobileNo', event.username);
                            prefs.setInt(
                                'userId', endUserApiResponseBody["id"]);
                            emit(SignInSuccessState(event.password));
                            return;
                          } else if (enduserRole["status"] == "INACTIVE") {
                            isParentInactive = true;
                          }
                        }
                      }
                    }
                    if (!matchFound) {
                      emit(SignInFailureState(
                          "Login failed! \nNo matching user found.".tr));
                    } else if (!hasParentRole) {
                      emit(SignInFailureState(
                          "Login failed! \nPlease assign parent role.".tr));
                    } else if (isParentInactive) {
                      emit(SignInFailureState(
                          "User account is disabled,\nplease contact admin."
                              .tr));
                    }
                  } else {
                    emit(SignInFailureState(
                        endUserRolesApiResponse.reasonPhrase.toString()));
                  }
                } catch (e) {
                  emit(SignInFailureState("Login Failed !".tr));
                }
              } else {
                emit(SignInFailureState(
                    getUserByMobileNoApiResponse.reasonPhrase.toString()));
              }
            } catch (e) {
              emit(SignInFailureState("Login Failed !".tr));
            }
          } else {
            emit(SignInFailureState("Phone number or password incorrect".tr));
          }
        } catch (error) {
          emit(SignInFailureState("Login Failed !".tr));
        }

        emit(SignInLoadingState(isLoading: false));
      }
    });
  }
}
