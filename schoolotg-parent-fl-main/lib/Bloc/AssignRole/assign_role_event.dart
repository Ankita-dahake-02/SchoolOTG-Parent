abstract class AssignRoleEvent {
  const AssignRoleEvent();

  @override
  List<Object> get props => [];
}

class LoadUserInfo extends AssignRoleEvent {}

class SendOTP extends AssignRoleEvent {
  final int userId;
  final String mobile;

  SendOTP(this.userId, this.mobile);

  @override
  List<Object> get props => [userId, mobile];
}

class VerifyOTP extends AssignRoleEvent {
  final String mobile;
  final String otpCode;

  VerifyOTP(this.mobile, this.otpCode);

  @override
  List<Object> get props => [otpCode];
}

class SaveRole extends AssignRoleEvent {
  final int userId;
  String schoolcode;
  String teachercode;

  SaveRole(this.userId, this.schoolcode, this.teachercode);

  @override
  List<Object> get props => [userId];
}
