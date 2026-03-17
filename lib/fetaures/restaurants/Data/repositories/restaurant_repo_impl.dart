import 'package:clean_architecture/fetaures/restaurants/Data/datasources/restaurant_datasource.dart';
import 'package:clean_architecture/fetaures/restaurants/Domain/entities/restaurant_entities.dart';
import 'package:clean_architecture/fetaures/restaurants/Domain/repositories/restaurant_repositories.dart';

class RestaurantRepoImpl implements RestaurantRepositories {
  final RestaurantDataSource restaurantDataSource;

  RestaurantRepoImpl(this.restaurantDataSource);

  @override
  Future<List<RestaurantEntities>> getRestaurants() async {
    try {
      final result = await restaurantDataSource.getRestaurants();
      return result;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
