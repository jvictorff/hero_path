// lib/app/features/hero_search/data/repositories/hero_repository_impl.dart

import 'package:dio/dio.dart';
import 'package:hero_path/app/core/domain/entities/hero_model.dart';

import '../../domain/repositories/i_hero_repository.dart';

class HeroRepositoryImpl implements IHeroRepository {
  // 💡 Recebe o cliente HTTP (Dio) por injeção de dependência.

  final Dio _dio;
  
  HeroRepositoryImpl(this._dio);

  @override
  Future<List<Hero>> getAllHeros() async {
    final String url = 'https://akabab.github.io/superhero-api/api/all.json';

    try {
      final response = await _dio.get(url);

      if (response.statusCode == 200 && response.data is List) {
        final List<dynamic> results = response.data;
        return results.map((json) => Hero.fromJson(json)).toList();
      }

      return [];

    } on DioException catch (e) {
      throw Exception('Erro de conexão ou API: ${e.message}');
    } catch (e) {
      throw Exception('Falha desconhecida ao buscar heróis: $e');
    }
  }
}