import 'dart:async';

enum AuthStatus { unauthenticated, authenticated, unknown }

class AuthRepo {
  final controller = StreamController<AuthStatus>();

  Stream<AuthStatus> get status async* {
    yield AuthStatus.unauthenticated;
    yield* controller.stream;
  }

  Future<void> login(String username, String password) async {
    await Future.delayed(Duration(seconds: 2));
    controller.add(AuthStatus.authenticated);
  }

  void logout() {
    controller.add(AuthStatus.unauthenticated);
  }

  void dispose() => controller.close();
}
