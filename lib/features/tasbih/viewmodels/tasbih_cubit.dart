import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/tasbih/viewmodels/tasbih_state.dart';

class TasbihCubit extends Cubit<TasbihState> {
  TasbihCubit() : super(TasbihInitial());

  void increment() {
    emit(TasbihUpdated(state.counter + 1, isFreeMode: state.isFreeMode, selectedDhikr: state.selectedDhikr));
  }

  void reset() {
    emit(TasbihUpdated(0, isFreeMode: state.isFreeMode, selectedDhikr: state.selectedDhikr));
  }

  void setMode({required bool isFreeMode, String? selectedDhikr}) {
    emit(TasbihUpdated(state.counter, isFreeMode: isFreeMode, selectedDhikr: selectedDhikr));
  }

  void resetAndSetMode({required bool isFreeMode, String? selectedDhikr}) {
    emit(TasbihUpdated(0, isFreeMode: isFreeMode, selectedDhikr: selectedDhikr));
  }
}
