// lib/app/features/hero_search/presentation/pages/search_page.dart

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hero_path/app/features/hero_search/domain/repositories/i_hero_repository.dart';
import 'package:hero_path/app/features/hero_search/presentation/widgets/hero_list_widget.dart';
import 'package:hero_path/app/features/hero_search/presentation/widgets/search_bar_widget.dart';

// Importa os Contratos/Implementações:
import '../../data/repositories/hero_repository_impl.dart';

// Importa o Cubit e o State:
import '../cubit/hero_search_cubit.dart';
import '../cubit/hero_search_state.dart';

// -------------------------------------------------------------------
// 1. A Página Principal: Responsável pela Injeção de Dependência
// -------------------------------------------------------------------

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 💡 PASSO A: Criação das Dependências (Dio e Repositório)
    // Opcional: Em um app grande, o Dio seria injetado no construtor.
    final Dio dio = Dio(); 
    final IHeroRepository repository = HeroRepositoryImpl(dio); 

    // 💡 PASSO B: Criação do Cubit via BlocProvider
    return BlocProvider(
      // 'create' é onde a instância do Cubit é feita, injetando o Repositório
      create: (context) => HeroSearchCubit(repository),
      
      // O child é a interface real que irá consumir esse Cubit.
      child: const HeroSearchView(),
    );
  }
}

// -------------------------------------------------------------------
// 2. A View: Responsável por Desenhar a UI e Reagir aos Estados
// -------------------------------------------------------------------

class HeroSearchView extends StatelessWidget {
  const HeroSearchView({super.key});

  @override
  Widget build(BuildContext context) {
    // Acessa a instância do Cubit para poder chamar seus métodos
    final cubit = context.read<HeroSearchCubit>(); 

    return Scaffold(
      appBar: AppBar(
        title: const Text('Busca de Heróis'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          // Widget de busca que dispara o evento no Cubit
          SearchBarWidget(
            onSearch: (name) => cubit.searchHero(name),
          ), 
          
          Expanded(
            // 💡 BlocBuilder: Ouve as mudanças no HeroSearchState
            child: BlocBuilder<HeroSearchCubit, HeroSearchState>(
              builder: (context, state) {
                // Usa o método '.when()' gerado pelo Freezed para tratar todos os estados
                return state.when(
                  initial: () => const Center(child: Text('Aguardando a sua busca...')),
                  
                  loading: () => const Center(child: CircularProgressIndicator()),
                  
                  error: (message) => Center(
                    child: Text(
                      'ERRO: $message', 
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  
                  loaded: (heroes) {
                    if (heroes.isEmpty) {
                      return const Center(child: Text('Nenhum herói encontrado. 😥'));
                    }
                    // Desenha a lista de heróis
                    return HeroListWidget(heroes: heroes); 
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}