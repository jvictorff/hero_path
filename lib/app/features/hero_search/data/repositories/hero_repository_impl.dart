// lib/app/features/hero_search/data/repositories/hero_repository_impl.dart

import 'package:dio/dio.dart';
import 'package:hero_path/app/core/domain/entities/hero_model.dart';
import 'package:hero_path/app/features/hero_search/domain/repositories/i_hero_repository.dart';

class HeroRepositoryImpl implements IHeroRepository {
  // 💡 Recebe o cliente HTTP (Dio) por injeção de dependência.
  final Dio _dio;
  
  HeroRepositoryImpl(this._dio); 

  @override
  Future<List<Hero>> searchHeroByName(String name) async {
    const String accessToken = 'b002eed95785af9713e94f90ac008f0c'; 
    final String url = 'https://superheroapi.com/api.php/$accessToken/search/$name';

    try {
      final response = await _dio.get(url);

      if (response.statusCode == 200 && response.data['results'] is List) {
        final List<dynamic> results = response.data['results'];
        
        // Mapeia o JSON (sujo da internet) para a Entidade Hero (limpa e tipada)
        return results.map((json) => Hero.fromJson(json)).toList();
      }
      
      // Se a API retornar sucesso, mas sem resultados, podemos retornar uma lista vazia.
      return [];
      
    } on DioException catch (e) {
      // 💡 Se for um erro da API, podemos relançar uma exceção mais amigável
      // ou específica do domínio para o Cubit tratar.
      throw Exception('Erro de conexão ou API: ${e.message}');
    } catch (e) {
      // Erros genéricos de parsing ou outros
      throw Exception('Falha desconhecida ao buscar heróis: $e'); 
    }
  }
  
  // Exemplo de implementação para o outro método do contrato:
  @override
Future<Hero> getHeroById(String id) async {
  const String accessToken = 'b002eed95785af9713e94f90ac008f0c'; 
  final String url = 'https://superheroapi.com/api.php/$accessToken/$id';

  try {
    final response = await _dio.get(url);

    if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
      final Map<String, dynamic> data = response.data;
      
      if (data['response'] == 'error') {
          throw Exception('Herói com ID $id não encontrado.');
      }
      
      return Hero.fromJson(data);
    }
    
    throw Exception('Resposta inválida do servidor.');
      
  } on DioException catch (e) {
   
    throw Exception('Erro de conexão ou API: ${e.message}');
  } catch (e) {
    rethrow;
  }
}
}