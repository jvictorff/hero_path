
import '../../../../core/domain/entities/hero_model.dart'; 

abstract class IHeroRepository {
  Future<List<Hero>> getAllHeros();
}