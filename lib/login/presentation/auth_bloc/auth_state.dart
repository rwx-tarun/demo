part of 'auth_bloc.dart';

class AuthState extends Equatable {
  final AuthStatus authStatus;
  final User? user;

  AuthState({required this.user, required this.authStatus});

  AuthState copyWith(AuthStatus? status, User? user) {
    return AuthState(
      authStatus: status ?? this.authStatus,
      user: user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [authStatus, user];
}
