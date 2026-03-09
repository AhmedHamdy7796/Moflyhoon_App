import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/quran_repository.dart';
import 'quran_state.dart';

class QuranCubit extends Cubit<QuranState> {
  final QuranRepository _repository;

  QuranCubit(this._repository) : super(QuranInitial());

  Future<void> loadSurahs() async {
    emit(QuranLoading());
    try {
      final surahs = await _repository.getSurahs();
      emit(QuranSurahsLoaded(surahs));
    } catch (e) {
      emit(QuranError(e.toString()));
    }
  }

  Future<void> loadSurahContent(int number) async {
    emit(QuranLoading());
    try {
      final content = await _repository.getSurahContent(number);
      emit(QuranContentLoaded(content));
    } catch (e) {
      emit(QuranError(e.toString()));
    }
  }
}
