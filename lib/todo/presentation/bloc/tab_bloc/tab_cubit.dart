import 'package:demo/todo/presentation/bloc/tab_bloc/tab_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TabCubit extends Cubit<TabState> {
  TabCubit() : super(TabState(index: 0));

  void setTab(int idx) {
    emit(state.copyWith(idx));
  }
}
