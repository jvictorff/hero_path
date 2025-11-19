
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hero_path/app/features/hero_search/domain/repositories/i_hero_repository.dart';
import 'package:hero_path/app/features/hero_search/presentation/cubit/hero_search_state.dart';


class HeroSearchCubit extends Cubit<HeroSearchState> {
  
  // 💡 Dependência Injetada: O Cubit recebe a PROMESSA (o Contrato)
  final IHeroRepository _repository; 

  HeroSearchCubit(this._repository) 
      : super(const HeroSearchState.initial()); // Começa no estado 'initial'

  Future<void> searchHero(String name) async {
    // Validação básica (opcional): se a busca for vazia, volta para o estado inicial
    if (name.trim().isEmpty) {
        emit(const HeroSearchState.initial());
        return;
    }
    
    // 1. Emite o estado de Carregamento (Loading)
    emit(const HeroSearchState.loading()); 
    
    try {
      // 2. Chama a regra de negócio (Contrato do Repositório)
      final heroes = await _repository.searchHeroByName(name);
      
      // 3. Emite o estado de Sucesso (Loaded) com os dados limpos
      emit(HeroSearchState.loaded(heroes: heroes)); 
      
    } catch (e) {
      // 4. Emite o estado de Erro com a mensagem (a exceção lançada pelo Repositório)
      emit(HeroSearchState.error(message: e.toString().contains('Exception:') 
        ? e.toString().replaceAll('Exception: ', '') // Limpa a string de exceção
        : 'Ocorreu um erro desconhecido.'
      ));
    }
  }
}