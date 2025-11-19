import 'package:flutter/material.dart';
import '../../../../core/domain/entities/hero_model.dart' as hr;

class HeroListWidget extends StatelessWidget {
  final List<hr.Hero> heroes;
  const HeroListWidget({required this.heroes, super.key});
  
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: heroes.length,
      itemBuilder: (context, index) {
        final hero = heroes[index];
        return ListTile(
          leading: Image.network(hero.heroImage.url, width: 50, fit: BoxFit.cover),
          title: Text(hero.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('Inteligência: ${hero.powerstats.intelligence}'),
          // Você pode adicionar um onTap para ir para a tela de detalhes (getHeroById)
          onTap: () {
            // Lógica para navegação...
          },
        );
      },
    );
  }
}