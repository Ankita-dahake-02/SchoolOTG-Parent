import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:schoolotg_parent/Bloc/ChangePassword/change_password_event.dart';
import 'package:schoolotg_parent/Bloc/ChangePassword/change_password_state.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class ChangePasswordBloc
    extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  ChangePasswordBloc() : super(ChangePassworditiateState()) {
    on<ChangePasswordEvent>((event, emit) async {});
    on<SaveButtonEvent>(
      (event, emit) async {
        emit(ChangePasswordLoadingState(isLoading: true));
        try {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          String token = (prefs.getString('idToken') ?? "");

          var headers = {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          };
          var request = http.Request(
              'POST',
              Uri.parse(
                  'http://sotgapi.vedanshis.com:15100/api/account/change-password'));
          request.body = json.encode({
            "currentPassword": event.currentPassword,
            "newPassword": event.newPassword
          });
          request.headers.addAll(headers);

          http.StreamedResponse response = await request.send();

          if (response.statusCode == 200) {
            emit(ChangePasswordSuccessState());
          } else {
          }
        } catch (e) {
        }
        emit(ChangePasswordLoadingState(isLoading: false));
      },
    );
  }
}
