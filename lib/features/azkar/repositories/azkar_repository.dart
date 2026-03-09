import '../../../core/networking/api_service.dart';
import '../models/azkar_item.dart';

class AzkarRepository {
  final ApiService _apiService;

  AzkarRepository(this._apiService);

  Future<Map<String, List<AzkarItem>>> getAzkar() async {
    return await _apiService.getAzkar();
  }
}
