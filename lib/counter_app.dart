import 'package:demo/counter_bloc/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => CounterCubit(0),
        child: BlocBuilder<CounterCubit, int>(
          builder: (context, state) {
            return Column(
              children: [
                Text(state.toString()),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        context.read<CounterCubit>().increment();
                      },
                      child: Text("+"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CounterCubit>().decrement();
                      },
                      child: Text("-"),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
