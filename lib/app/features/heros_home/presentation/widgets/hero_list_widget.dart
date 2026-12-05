import 'package:flutter/material.dart';
import '../../../../core/domain/entities/hero_model.dart' as hr;

class HeroListWidget extends StatelessWidget {
  final List<hr.Hero> heroes;

  const HeroListWidget({required this.heroes, super.key});

  @override
  Widget build(BuildContext context) {
    // 💡 GridView.builder com as 3 colunas fixas
    return GridView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: heroes.length,

      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // Três colunas
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        childAspectRatio: 0.62, // Proporção LARGURA/ALTURA para cards verticais
      ),

      itemBuilder: (context, index) {
        final hero = heroes[index];

        return GestureDetector(
          onTap: () {

          },
          child: Card(
            elevation: 4,
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Imagem: Usa um Container ou SizedBox para garantir o tamanho
                SizedBox(
                  height: 150, // 💡 Tamanho fixo para a imagem (ajuste conforme o childAspectRatio)
                  child: Image.network(
                    hero.images.md, // Acesso direto à URL
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(child: Icon(Icons.broken_image, size: 40));
                    },
                  ),
                ),

                // 2. Texto: Informações do Herói
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hero.name,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        // Usando operador '??' para garantir que não quebre se for null
                        Text(
                          'Inteligência: ${hero.powerstats.intelligence}',
                          style: TextStyle(color: Colors.grey[600], fontSize: 11),
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}