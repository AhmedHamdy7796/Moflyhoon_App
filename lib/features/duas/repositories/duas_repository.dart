import '../../../core/networking/api_service.dart';
import '../models/dua_item.dart';

class DuasRepository {
  final ApiService _apiService;

  DuasRepository(this._apiService);

  Future<Map<String, List<DuaItem>>> getDuas() async {
    return await _apiService.getDuas();
  }
}
