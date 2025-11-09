abstract class SignInState {
  const SignInState();

  List<Object> get props => [];
}

class SignInitiateState extends SignInState {}

class SignInLoadingState extends SignInState {
  final bool isLoading;
  SignInLoadingState({required this.isLoading});
}

class SignInSuccessState extends SignInState {
  final String username;
  SignInSuccessState(this.username);

  @override
  List<Object> get props => [username];
}

class SignInFailureState extends SignInState {
  final String errorMessage;

  const SignInFailureState(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}
