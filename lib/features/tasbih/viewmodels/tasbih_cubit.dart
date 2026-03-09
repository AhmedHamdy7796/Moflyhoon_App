import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/tasbih/viewmodels/tasbih_state.dart';

class TasbihCubit extends Cubit<TasbihState> {
  TasbihCubit() : super(TasbihInitial());

  void increment() {
    emit(TasbihUpdated(state.counter + 1));
  }

  void reset() {
    emit(TasbihUpdated(0));
  }
}
