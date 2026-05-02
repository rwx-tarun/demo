import 'package:demo/login/domain/repo/auth_repo.dart';
import 'package:demo/login/presentation/login_bloc/login_event.dart';
import 'package:demo/login/presentation/login_bloc/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc({required AuthRepo authRepo})
    : _authRepo = authRepo,
      super(
        LoginState(
          username: '',
          password: '',
          loginStatus: LoginStatus.initial,
          status: FormStatus.Valid,
        ),
      ) {
    on<LoginPressed>(onLoginPressed);
    on<UserNameChanged>(userNameChanged);
    on<PasswordChanged>(passwordChanged);
  }

  AuthRepo _authRepo;

  void onLoginPressed(LoginPressed event, Emitter emit) async {
    emit(state.copyWith(loginStatus: LoginStatus.loading));
    try {
      Map fieldStatus = formValidation(state.username, state.password);

      if (true) {
        await _authRepo.login(state.username, state.password);
        emit(
          state.copyWith(
            username: state.username,
            password: state.password,
            status: FormStatus.Valid,
            loginStatus: LoginStatus.success,
          ),
        );
      } else {
        if (fieldStatus['username'] == false) {
          emit(state.copyWith(status: FormStatus.inValidUsername));
        }
        if (fieldStatus['password'] == false) {
          emit(state.copyWith(status: FormStatus.inValidPasssword));
        }
      }
    } catch (_) {
      emit(state.copyWith(loginStatus: LoginStatus.error));
    }
  }

  void userNameChanged(UserNameChanged event, Emitter emit) {
    print(state.username);
    emit(
      state.copyWith(
        username: event.username,
        status: event.username.isEmpty || event.username == null
            ? FormStatus.inValidUsername
            : FormStatus.Valid,
      ),
    );
  }

  void passwordChanged(PasswordChanged event, Emitter emit) {
    emit(
      state.copyWith(
        password: event.password,
        status: event.password.isEmpty || event.password == null
            ? FormStatus.inValidPasssword
            : FormStatus.Valid,
      ),
    );
  }

  Map formValidation(String password, String name) {
    Map mp = {};
    if (name == null || name.isEmpty) {
      mp["username"] = false;
    } else {
      mp["username"] = true;
    }
    if (password == null || password.isEmpty) {
      mp["password"] = false;
    } else {
      mp["password"] = true;
    }
    return mp;
  }
}
