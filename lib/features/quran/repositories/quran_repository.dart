import '../../../core/networking/api_service.dart';
import '../models/surah_model.dart';

class QuranRepository {
  final ApiService _apiService;

  QuranRepository(this._apiService);

  Future<List<SurahModel>> getSurahs() async {
    return await _apiService.getSurahs();
  }

  Future<String> getSurahContent(int number) async {
    return await _apiService.getSurahContent(number);
  }
}
