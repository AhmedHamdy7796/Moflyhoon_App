import '../models/surah_model.dart';

abstract class QuranState {}

class QuranInitial extends QuranState {}

class QuranLoading extends QuranState {}

class QuranSurahsLoaded extends QuranState {
  final List<SurahModel> surahs;
  QuranSurahsLoaded(this.surahs);
}

class QuranContentLoaded extends QuranState {
  final String content;
  QuranContentLoaded(this.content);
}

class QuranError extends QuranState {
  final String message;
  QuranError(this.message);
}
