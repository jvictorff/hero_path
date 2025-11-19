
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/entities/hero_model.dart';
import '../../domain/repositories/i_hero_repository.dart';
import 'heros_home_state.dart';


class HerosHomeCubit extends Cubit<HerosHomeState> {

  final IHeroRepository _repository;
  // 💡 NOVO: Armazenar a lista completa carregada da API
  List<Hero> _allHeros = [];

  HerosHomeCubit(this._repository)
      : super(const HerosHomeState.initial()) {
    getAll();
  }

  Future<void> getAll() async {
    emit(const HerosHomeState.loading());
    try {
      final heroes = await _repository.getAllHeros();

      // 🟢 1. Armazena a lista completa na variável privada
      _allHeros = heroes;

      // 2. Emite a lista completa (ou exibe uma mensagem se vazia)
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