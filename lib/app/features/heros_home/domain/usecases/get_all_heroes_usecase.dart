// lib/features/heroes_home/domain/usecases/get_all_heroes_usecase.dart

import '../../../../core/domain/entities/hero_model.dart';
import '../repositories/i_hero_repository.dart';

class GetAllHeroesUseCase {
  final IHeroRepository _repository;

  GetAllHeroesUseCase(this._repository);

  // Um Use Case geralmente tem um único mét odo público,
  // por convenção, chamado de `call` ou `execute`.
  // Usar `call` nos permite chamar a instância da classe como se fosse uma função!
  Future<List<Hero>> call() async {
    // Por enquanto, a lógica é simples: apenas repassar a chamada.
    // Mas se houvesse uma lógica complexa (filtrar, ordenar, etc.),
    // ela moraria AQUI, não no Cubit.
    return await _repository.getAllHeros();
  }
}