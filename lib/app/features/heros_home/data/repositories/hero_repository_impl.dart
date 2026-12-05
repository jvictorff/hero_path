// lib/features/heroes_home/data/repositories/hero_repository_impl.dart

// Importe as coisas novas
import '../../../../core/error/exceptions.dart';
import '../datasources/hero_remote_data_source.dart'; // O DataSource que acabamos de criar

import '../../../../core/domain/entities/hero_model.dart';
import '../../domain/repositories/i_hero_repository.dart';

class HeroRepositoryImpl implements IHeroRepository {
  // 1. ADEUS, DIO! OLÁ, DATASOURCE!
  // A dependência agora é do nosso contrato de DataSource.
  final IHeroRemoteDataSource remoteDataSource;

  HeroRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Hero>> getAllHeros() async {
    // 2. A RESPONSABILIDADE AGORA É SÓ DELEGAR E TRATAR ERROS
    try {
      // Ele não sabe como os heróis são buscados. Ele só pede!
      return await remoteDataSource.getAllHeros();
    } on ServerException catch (e) {
      // Aqui você pode converter a exceção da camada de dados
      // em um "Failure" para a camada de UI (usando Either, por exemplo).
      // Por enquanto, vamos só relançar uma exceção mais genérica.
      throw Exception('Falha ao buscar heróis: ${e.message}');
    } catch (e) {
      throw Exception('Ocorreu um erro inesperado.');
    }
  }
}