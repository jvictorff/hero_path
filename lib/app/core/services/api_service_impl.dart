import 'package:dio/dio.dart';
import '../error/exceptions.dart';
import 'api_service.dart'; // <-- Criaremos este arquivo

class ApiServiceImpl implements ApiService {
  final Dio _dio;

  ApiServiceImpl(this._dio);

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      // Aqui centralizamos o tratamento de erros do Dio
      // e lançamos exceções personalizadas da nossa aplicação.
      throw ServerException('Erro ao comunicar com o servidor: ${e.message}');
    } catch (e) {
      throw ServerException('Ocorreu um erro inesperado.');
    }
  }
}