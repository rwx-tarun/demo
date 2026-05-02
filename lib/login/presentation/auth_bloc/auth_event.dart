part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

class AuthStateListerner extends AuthEvent {}

class OnLogoutPressed extends AuthEvent {}
