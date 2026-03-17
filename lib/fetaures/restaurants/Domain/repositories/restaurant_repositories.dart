import 'package:clean_architecture/fetaures/restaurants/Domain/entities/restaurant_entities.dart';

abstract class RestaurantRepositories {
  Future<List<RestaurantEntities>> getRestaurants();
}
