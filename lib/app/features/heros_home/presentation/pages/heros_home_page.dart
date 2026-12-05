
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';

// Importa o Cubit e o State:
import '../cubit/heros_home_cubit.dart';
import '../cubit/heros_home_state.dart';
import '../widgets/hero_list_widget.dart';
import '../widgets/search_bar_widget.dart';

// -------------------------------------------------------------------
// 1. A Página Principal: Responsável pela Injeção de Dependência
// -------------------------------------------------------------------

class HerosHomePage extends StatelessWidget {
  const HerosHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HerosHomeCubit>(), // <-- É SÓ ISSO!
      child: const HerosHomeSearchView(),
    );
  }
}

// -------------------------------------------------------------------
// 2. A View: Responsável por Desenhar a UI e Reagir aos Estados
// -------------------------------------------------------------------

class HerosHomeSearchView extends StatelessWidget {
  const HerosHomeSearchView({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Acessa a instância do Cubit
    final cubit = context.read<HerosHomeCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Busca de Heróis'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          SearchBarWidget(
            onSearch: (name) => cubit.searchHero(name),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () => cubit.getAll(),
              child: BlocBuilder<HerosHomeCubit, HerosHomeState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const Center(child: Text('Aguardando a sua busca...')),

                    loading: () => const Center(child: CircularProgressIndicator()), // Use a função auxiliar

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
                      // Desenha a lista de heróis (GridView)
                      return HeroListWidget(heroes: heroes);
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}