import 'package:equatable/equatable.dart';

enum FormStatus { inValidUsername, inValidPasssword, Valid }

enum LoginStatus { initial, loading, success, error }

class LoginState extends Equatable {
  final String username;
  final String password;
  final FormStatus status;
  final LoginStatus? loginStatus;

  LoginState({
    required this.username,
    required this.password,
    required this.status,
    required this.loginStatus,
  });

  LoginState copyWith({
    String? username,
    String? password,
    FormStatus? status,
    LoginStatus? loginStatus,
  }) {
    return LoginState(
      username: username ?? this.username,
      password: password ?? this.password,
      status: status ?? this.status,
      loginStatus: loginStatus ?? this.loginStatus,
    );
  }

  @override
  List<Object?> get props => [status, password, username, loginStatus];
}
