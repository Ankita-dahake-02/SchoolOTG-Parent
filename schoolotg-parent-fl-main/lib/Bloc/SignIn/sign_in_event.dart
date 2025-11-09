abstract class SignInEvent {
  const SignInEvent();

  List<Object> get props => [];
}

class SignInButtonEvent extends SignInEvent {
  String username;
  String password;
  bool rememberMe;

  SignInButtonEvent({
    required this.username,
    required this.password,
    required this.rememberMe
  });
  @override
  List<Object> get props => [username, password, rememberMe];
}
