import 'package:demo/todo/core/shared_preference.dart';
import 'package:demo/todo/data/repository/todo_repo_imp.dart';
import 'package:demo/todo/data/repository/todos_api.dart';
import 'package:demo/todo/presentation/bloc/todo_bloc.dart' show TodoBloc;
import 'package:demo/todo/presentation/bloc/todo_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'todo/presentation/view/home_screen.dart';

void main() {
  runApp(const MyApp());
  Preference().init();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: RepositoryProvider(
        create: (_) =>
            TodoRepo(todoApi: TodosApi(sharedPreference: Preference())),
        child: BlocProvider(
          create: (context) =>
              TodoBloc(todoRepoInterface: context.read<TodoRepo>())
                ..add(TodoSubscriptionRequested()),
          child: HomeScreen(),
        ),
      ),
    );
  }
}
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: RepositoryProvider(
//         create: (_) => WeatherRepository(weatherRepoImpl: WeatherAPI()),
//         child: BlocProvider(
//           create: (context) =>
//               WeatherBloc(weatherRepoImpl: context.read<WeatherRepository>()),
//           child: const WeatherView(),
//         ),
//       ),
//     );
//   }
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MultiRepositoryProvider(
//       providers: [
//         RepositoryProvider(
//           lazy: false,
//           create: (_) => AuthRepo(),
//           dispose: (repository) => repository.dispose(),
//         ),
//         RepositoryProvider(create: (_) => UserRepo()),
//       ],
//       child: BlocProvider(
//         lazy: false,
//         create: (context) => AuthBloc(
//           authRepo: context.read<AuthRepo>(),
//           userRepo: context.read<UserRepo>(),
//         )..add(AuthStateListerner()),
//         child: const AppView(),
//       ),
//     );
//   }
// }
//
// class AppView extends StatefulWidget {
//   const AppView({super.key});
//
//   @override
//   State<AppView> createState() => _AppViewState();
// }
//
// class _AppViewState extends State<AppView> {
//   final _navigatorKey = GlobalKey<NavigatorState>();
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       navigatorKey: _navigatorKey,
//       builder: (context, child) {
//         return BlocListener<AuthBloc, AuthState>(
//           listener: (BuildContext context, AuthState state) {
//             switch (state.authStatus) {
//               case AuthStatus.authenticated:
//                 print("authen");
//                 _navigatorKey.currentState?.pushAndRemoveUntil(
//                   LoginView.route(),
//
//                   (route) => false,
//                 );
//
//               case AuthStatus.unknown:
//                 break;
//
//               case AuthStatus.unauthenticated:
//                 print("121131212");
//                 _navigatorKey.currentState?.pushAndRemoveUntil(
//                   SigninView.route(),
//                   (route) => false,
//                 );
//             }
//           },
//           child: child,
//         );
//         // return BlocListener<AuthBloc, AuthState>(
//         //   listener: (context, state) {
//         //     if (state.authStatus == AuthStatus.unauthenticated) {
//         //       _navigatorKey.currentState!.pushAndRemoveUntil(
//         //         MaterialPageRoute(builder: (_) => const SigninView()),
//         //         (route) => false,
//         //       );
//         //     } else if (state.authStatus == AuthStatus.authenticated) {
//         //       _navigatorKey.currentState!.pushAndRemoveUntil(
//         //         MaterialPageRoute(builder: (_) => const LoginView()),
//         //         (route) => false,
//         //       );
//         //     }
//         //   },
//         //   child: child ?? const SizedBox(),
//         // );
//       },
//       onGenerateRoute: (settings) => MaterialPageRoute<void>(
//         builder: (_) =>
//             Material(child: const Center(child: CircularProgressIndicator())),
//       ),
//     );
//   }
// }
