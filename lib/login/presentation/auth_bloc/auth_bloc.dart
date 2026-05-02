import 'package:bloc/bloc.dart';
import 'package:demo/login/data/model/user.dart';
import 'package:demo/login/domain/repo/auth_repo.dart';
import 'package:demo/login/domain/repo/user_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({required AuthRepo authRepo, required UserRepo userRepo})
    : _authRepo = authRepo,
      _userRepo = userRepo,
      super(AuthState(user: null, authStatus: AuthStatus.unauthenticated)) {
    on<AuthStateListerner>(authStateListener);
    on<OnLogoutPressed>(onLogoutPressed);
  }
  AuthRepo _authRepo;
  UserRepo _userRepo;
  Future<void> authStateListener(
    AuthStateListerner event,
    Emitter<AuthState> emit,
  ) async {
    return emit.onEach(
      _authRepo.status,
      onData: (AuthStatus status) async {
        if (status == AuthStatus.authenticated) {
          final user = _userRepo.getUser();

          return emit(
            user == null
                ? AuthState(authStatus: AuthStatus.unauthenticated, user: null)
                : AuthState(authStatus: AuthStatus.authenticated, user: user),
          );
        }

        if (status == AuthStatus.unauthenticated) {
          return emit(
            AuthState(user: null, authStatus: AuthStatus.unauthenticated),
          );
        }
        // return emit(AuthState(user: null, authStatus: AuthStatus.unknown));
      },
    );
  }

  void onLogoutPressed(OnLogoutPressed event, Emitter<AuthState> emit) {
    _authRepo.logout();
  }
}
