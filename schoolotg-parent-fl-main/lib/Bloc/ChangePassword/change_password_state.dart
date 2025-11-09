abstract class ChangePasswordState {
  const ChangePasswordState();

  List<Object> get props => [];
}

class ChangePassworditiateState extends ChangePasswordState {}

class ChangePasswordLoadingState extends ChangePasswordState {
  final bool isLoading;
  ChangePasswordLoadingState({required this.isLoading});
}

class ChangePasswordSuccessState extends ChangePasswordState {}

class ChangePasswordFailureState extends ChangePasswordState {
  final String errorMessage;

  const ChangePasswordFailureState(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}
