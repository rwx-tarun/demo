import 'dart:async';

import 'package:demo/timer_bloc/timer_event.dart';
import 'package:demo/timer_bloc/timer_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TimerBloc extends Bloc<TimerEvent, TimerState> {
  TimerBloc() : super(TimerState(seconds: 0, status: Status.initial)) {
    on<Pause>(onPausedPressed);
    on<Play>(onPlayPressed);
    on<Reset>(reset);
    // on<Tick>(onTick);
  }

  Timer? timer;

  void onPausedPressed(Pause event, Emitter<TimerState> emit) {
    timer?.cancel();
    emit(state.copyWith(seconds: state.seconds, status: Status.paused));
  }

  Future<void> onPlayPressed(Play event, Emitter<TimerState> emit) {
    print("onplay pressed ");
    emit(state.copyWith(status: Status.play));
    timer?.cancel();

    return emit.onEach(
      Stream<int>.periodic(Duration(seconds: 1), (x) {
        return state.seconds + 1;
      }),
      onData: (st) {
        return emit(
          state.copyWith(
            seconds: st,
            status: st == 60 ? Status.completed : Status.play,
          ),
        );
      },
    );
  }
  //
  // void onTick(Tick event, Emitter<TimerState> emit) {
  //   emit(state.copyWith(seconds: state.seconds + 1));
  // }

  void reset(Reset event, Emitter<TimerState> emit) {
    timer?.cancel();
    emit(state.copyWith(status: Status.initial, seconds: 0));
  }

  @override
  Future<void> close() {
    timer?.cancel();
    return super.close();
  }
}
