import 'package:clean_architecture/fetaures/restaurants/Domain/entities/restaurant_entities.dart';
import 'package:clean_architecture/fetaures/restaurants/Domain/repositories/restaurant_repositories.dart';

class GetRestaurantsUseCase {
  final RestaurantRepositories restaurantRepositories;

  GetRestaurantsUseCase(this.restaurantRepositories);

  Future<List<RestaurantEntities>> getRestaurants() async {
    return await restaurantRepositories.getRestaurants();
  }
}
