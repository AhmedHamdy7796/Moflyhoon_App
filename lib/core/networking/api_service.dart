import 'package:dio/dio.dart';
import '../../features/azkar/models/azkar_item.dart';
import '../../features/duas/models/dua_item.dart';
import '../../features/quran/models/surah_model.dart';
import '../../features/prayer_times/models/prayer_time.dart';
import 'api_constants.dart';
import 'dio_factory.dart';

class ApiService {
  final Dio _dio = DioFactory.getDio();

  Future<Map<String, List<AzkarItem>>> getAzkar() async {
    try {
      final response = await _dio.get(ApiConstants.azkar);
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data;
        final Map<String, List<AzkarItem>> azkarMap = {};

        data.forEach((key, value) {
          if (value is List) {
            azkarMap[key] = value
                .map((e) => AzkarItem.fromJson(e as Map<String, dynamic>))
                .toList();
          }
        });

        return azkarMap;
      } else {
        throw Exception("Failed to load Azkar");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, List<DuaItem>>> getDuas() async {
    try {
      final response = await _dio.get(ApiConstants.duas);
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data;
        final Map<String, List<DuaItem>> duasMap = {};

        data.forEach((key, value) {
          if (value is List) {
            duasMap[key] = value
                .map((e) => DuaItem.fromJson(e as Map<String, dynamic>))
                .toList();
          }
        });

        return duasMap;
      } else {
        throw Exception("Failed to load Duas");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<SurahModel>> getSurahs() async {
    try {
      final response = await _dio.get(ApiConstants.surahs);
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((e) => SurahModel.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load Surahs");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<String> getSurahContent(int number) async {
    try {
      // Falling back to alquran.cloud for content
      final response = await _dio.get(
        "${ApiConstants.alquranCloudBaseUrl}surah/$number/ar.alafasy",
      );
      if (response.statusCode == 200) {
        final data = response.data['data'];
        final List ayahs = data['ayahs'];
        return ayahs.map((e) => e['text']).join(" ");
      } else {
        throw Exception("Failed to load Surah content");
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<PrayerTime>> getPrayerTimes(
    String city,
    String country,
  ) async {
    try {
      final response = await _dio.get(
        "${ApiConstants.prayerTimesBaseUrl}timingsByCity",
        queryParameters: {"city": city, "country": country, "method": 8},
      );
      if (response.statusCode == 200) {
        final data = response.data['data']['timings'];
        final Map<String, String> prayerNames = {
          'Fajr': 'الفجر',
          'Sunrise': 'الشروق',
          'Dhuhr': 'الظهر',
          'Asr': 'العصر',
          'Maghrib': 'المغرب',
          'Isha': 'العشاء',
        };

        List<PrayerTime> times = [];
        prayerNames.forEach((en, ar) {
          if (data.containsKey(en)) {
            times.add(PrayerTime.fromJson(ar, data[en]));
          }
        });
        return times;
      } else {
        throw Exception("Failed to load Prayer Times");
      }
    } catch (e) {
      rethrow;
    }
  }
}
