sealed class LoginEvent {}

class LoginPressed extends LoginEvent {}

class UserNameChanged extends LoginEvent {
  final String username;
  UserNameChanged({required this.username});
}

class PasswordChanged extends LoginEvent {
  final String password;
  PasswordChanged({required this.password});
}
