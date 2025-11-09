
abstract class AuthenticationEvent {
  const AuthenticationEvent();

  List<Object> get props => [];
}

class SignUpInitiatedUser extends AuthenticationEvent {
  bool data;
  final String mobile;

  SignUpInitiatedUser(this.data, this.mobile);

  @override
  List<Object> get props => [data, mobile];
}

class VerifyOtpEvent extends AuthenticationEvent {
  String email;
  String name;
  String password;
  final String mobile;
  String otp;

  VerifyOtpEvent(
    this.email,
    this.name,
    this.password,
    this.mobile,
    this.otp,
  );

  @override
  List<Object> get props => [otp, mobile];
}

class SignOut extends AuthenticationEvent {}
