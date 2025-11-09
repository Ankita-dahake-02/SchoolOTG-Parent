
abstract class AssignRoleState {
  @override
  List<Object> get props => [];
}

class AssignRoleInitial extends AssignRoleState {}

class UserInfoLoaded extends AssignRoleState {
  final bool isLoading;

  UserInfoLoaded({required this.isLoading});

  @override
  List<Object> get props => [isLoading];
}

class OtpSent extends AssignRoleState {}

class OtpVerified extends AssignRoleState {}

class SaveAssignedRole extends AssignRoleState {}

class AssignRoleError extends AssignRoleState {
  final String message;

  AssignRoleError(this.message);

  @override
  List<Object> get props => [message];
}