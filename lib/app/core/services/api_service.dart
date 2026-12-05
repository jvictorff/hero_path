
abstract class ApiService {
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters});
}