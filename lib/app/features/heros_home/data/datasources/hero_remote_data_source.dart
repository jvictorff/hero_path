// lib/features/heroes_home/data/datasources/hero_remote_data_source.dart

import '../../../../core/domain/entities/hero_model.dart';
import '../../../../core/services/api_service.dart'; // Importe o ApiService que criamos

// O CONTRATO do DataSource (mora aqui na camada de dados)
abstract class IHeroRemoteDataSource {
  Future<List<Hero>> getAllHeros();
}

// A IMPLEMENTAÇÃO do DataSource (mora aqui também)
class HeroRemoteDataSourceImpl implements IHeroRemoteDataSource {
  final ApiService _apiService;

  HeroRemoteDataSourceImpl(this._apiService);

  @override
  Future<List<Hero>> getAllHeros() async {
    final String url = 'all.json';
    final responseData = await _apiService.get(url);
    if (responseData is List) {
      final List<dynamic> results = responseData;
      return results.map((json) => Hero.fromJson(json)).toList();
    }
    throw Exception('Formato de dados inesperado recebido da API.');
  }
}