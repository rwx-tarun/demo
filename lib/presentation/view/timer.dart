import 'package:demo/timer_bloc/timer_bloc.dart';
import 'package:demo/timer_bloc/timer_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../timer_bloc/timer_state.dart' show TimerState, Status;

class TimerView extends StatelessWidget {
  const TimerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocProvider(
          create: (_) => TimerBloc(),
          child: BlocBuilder<TimerBloc, TimerState>(
            builder: (context, state) {
              int sec = state.seconds;
              return Column(
                children: [
                  Text(sec.toString()),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          context.read<TimerBloc>().add(
                            state.status == Status.play ? Pause() : Play(),
                          );
                        },
                        child: Text(
                          state.status == Status.play ? "Pause" : "Play",
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context.read<TimerBloc>().add(Reset());
                        },
                        child: Text("Reset"),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
