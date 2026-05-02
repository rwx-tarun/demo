import 'package:demo/login/domain/repo/auth_repo.dart';
import 'package:demo/login/presentation/login_bloc/login_bloc.dart';
import 'package:demo/login/presentation/login_bloc/login_event.dart';
import 'package:demo/login/presentation/login_bloc/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SigninView extends StatefulWidget {
  const SigninView({super.key});

  static Route<void> route() {
    return MaterialPageRoute<void>(builder: (_) => const SigninView());
  }

  @override
  State<SigninView> createState() => _SigninViewState();
}

final _formKey = GlobalKey<FormState>();

class _SigninViewState extends State<SigninView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Builder(
        builder: (context) {
          return BlocProvider(
            create: (_) => LoginBloc(authRepo: context.read<AuthRepo>()),
            child: const LoginForm(),
          );
        },
      ),
    );
  }
}

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        // if (state.loginStatus == LoginStatus.loading)
        //   return CircularProgressIndicator();

        // if (state.status == FormStatus.inValid) {
        //   return Text("error");
        // }

        return Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                onChanged: (username) {
                  context.read<LoginBloc>().add(
                    UserNameChanged(username: username),
                  );
                },
                decoration: InputDecoration(
                  labelText: 'username',
                  errorText: state.status == FormStatus.inValidUsername
                      ? 'invalid username'
                      : null,
                ),
              ),
              TextFormField(
                onChanged: (password) {
                  context.read<LoginBloc>().add(
                    PasswordChanged(password: password),
                  );
                },
                decoration: InputDecoration(
                  labelText: 'password',
                  errorText: state.status == FormStatus.inValidPasssword
                      ? 'invalid password'
                      : null,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  context.read<LoginBloc>().add(LoginPressed());
                  // Navigator.of(context).pop();
                },
                child: Text("Login"),
              ),
            ],
          ),
        );
      },
    );
  }
}
