import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hero_path/app/core/domain/entities/hero_model.dart';
part 'hero_search_state.freezed.dart';

@freezed
abstract class HeroSearchState with _$HeroSearchState {
  // Estado 1: Inicial (A tela acabou de abrir ou está vazia)
  const factory HeroSearchState.initial() = _Initial;
  
  // Estado 2: Carregando (A busca na API está em andamento)
  const factory HeroSearchState.loading() = _Loading;
  
  // Estado 3: Carregado (Sucesso na busca)
  // 💡 Carrega a lista do Model limpo que o Repositório retornou
  const factory HeroSearchState.loaded({
    required List<Hero> heroes,
  }) = _Loaded;
  
  // Estado 4: Erro (Ocorreu uma falha na busca ou na API)
  // 💡 Carrega a mensagem de erro que o Repositório lançou
  const factory HeroSearchState.error({
    required String message,
  }) = _Error;
}
