import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/prayer_times/models/prayer_time.dart';
import 'package:moflyhoon/features/prayer_times/viewmodels/prayer_times_state.dart';
import '../repositories/prayer_times_repository.dart';

class PrayerTimesCubit extends Cubit<PrayerTimesState> {
  final PrayerTimesRepository _repository;

  PrayerTimesCubit(this._repository) : super(PrayerTimesInitial());

  Future<void> loadPrayerTimes({String city = 'Cairo', String country = 'Egypt'}) async {
    emit(PrayerTimesLoading());
    try {
      final prayerTimes = await _repository.getPrayerTimes(city, country);
      
      // Mark next prayer
      final now = DateTime.now();
      bool foundNext = false;
      final updatedTimes = prayerTimes.map((p) {
        final timeParts = p.time.split(':');
        final prayerTime = DateTime(now.year, now.month, now.day, int.parse(timeParts[0]), int.parse(timeParts[1]));
        
        if (!foundNext && prayerTime.isAfter(now)) {
          foundNext = true;
          return PrayerTime(name: p.name, time: p.time, period: p.period, isNext: true);
        }
        return p;
      }).toList();

      emit(PrayerTimesLoaded(updatedTimes));
    } catch (e) {
      emit(PrayerTimesError(e.toString()));
    }
  }

  PrayerTime? get nextPrayer {
    if (state is PrayerTimesLoaded) {
      final loadedState = state as PrayerTimesLoaded;
      try {
        return loadedState.prayerTimes.firstWhere((p) => p.isNext);
      } catch (e) {
        return null;
      }
    }
    return null;
  }
}
