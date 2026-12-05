// lib/features/heroes_home/presentation/cubit/heros_home_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/entities/hero_model.dart';
import '../../domain/usecases/get_all_heroes_usecase.dart'; // <-- OLÁ USE CASE!
import 'heros_home_state.dart';


class HerosHomeCubit extends Cubit<HerosHomeState> {
  // A dependência agora é do Use Case
  final GetAllHeroesUseCase _getAllHeroesUseCase;

  List<Hero> _allHeros = [];

  // O construtor recebe o Use Case
  HerosHomeCubit(this._getAllHeroesUseCase)
      : super(const HerosHomeState.initial()) {
    getAll();
  }

  Future<void> getAll() async {
    emit(const HerosHomeState.loading());
    try {
      // A chamada agora é para o Use Case!
      // Note como a gente pode chamar `_getAllHeroesUseCase()` como uma função.
      final heroes = await _getAllHeroesUseCase();

      _allHeros = heroes;
      emit(HerosHomeState.loaded(heroes: heroes));

    } catch (e) {
      emit(HerosHomeState.error(message: e.toString().contains('Exception:')
          ? e.toString().replaceAll('Exception: ', '')
          : 'Ocorreu um erro desconhecido.'
      ));
    }
  }

  // 💡 FUNÇÃO DE BUSCA LOCAL: Filtra a lista já carregada
  Future<void> searchHero(String name) async {
    final nameNormalized = name.trim().toLowerCase();

    // 1. Se a busca estiver vazia, retorna a lista completa
    if (nameNormalized.isEmpty) {
      emit(HerosHomeState.loaded(heroes: _allHeros));
      return;
    }

    // 2. Filtra a lista completa (_allHeros)
    final filteredHeros = _allHeros.where((hero) {
      // 💡 Verifica se o nome do herói contém o texto digitado
      return hero.name.toLowerCase().contains(nameNormalized);
    }).toList();

    // 3. Emite o novo estado com a lista filtrada
    emit(HerosHomeState.loaded(heroes: filteredHeros));
  }
}