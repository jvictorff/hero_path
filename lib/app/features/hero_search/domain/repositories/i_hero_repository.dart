
import '../../../../core/domain/entities/hero_model.dart'; 

abstract class IHeroRepository {
  Future<List<Hero>> searchHeroByName(String name);

  Future<Hero> getHeroById(String id);
}