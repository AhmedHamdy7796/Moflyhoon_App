import '../../../core/networking/api_service.dart';
import '../models/prayer_time.dart';

class PrayerTimesRepository {
  final ApiService _apiService;

  PrayerTimesRepository(this._apiService);

  Future<List<PrayerTime>> getPrayerTimes(String city, String country) async {
    return await _apiService.getPrayerTimes(city, country);
  }
}
