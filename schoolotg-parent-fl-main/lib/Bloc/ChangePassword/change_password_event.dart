abstract class ChangePasswordEvent {
  const ChangePasswordEvent();

  List<Object> get props => [];
}

class SaveButtonEvent extends ChangePasswordEvent {
  String currentPassword;
  String newPassword;

  SaveButtonEvent({
    required this.currentPassword,
    required this.newPassword,
  });
  @override
  List<Object> get props => [currentPassword, newPassword];
}