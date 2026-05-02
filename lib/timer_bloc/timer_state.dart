import 'package:equatable/equatable.dart';

enum Status { paused, play, completed, initial }

class TimerState extends Equatable {
  final int seconds;
  final Status status;

  TimerState({required this.seconds, required this.status});

  TimerState copyWith({int? seconds, Status? status}) {
    return TimerState(
      seconds: seconds ?? this.seconds,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [seconds, status];
}
