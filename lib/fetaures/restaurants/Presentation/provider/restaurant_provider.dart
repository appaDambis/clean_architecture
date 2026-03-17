import 'package:clean_architecture/fetaures/restaurants/Domain/entities/restaurant_entities.dart';
import 'package:clean_architecture/fetaures/restaurants/Domain/usecases/restaurant_usecase.dart';
import 'package:flutter/material.dart';

class RestaurantProvider extends ChangeNotifier {
  List<RestaurantEntities> restaurants = [];

  List<RestaurantEntities> get_list() => restaurants;

  final GetRestaurantsUseCase getRestaurantsUseCase;

  RestaurantProvider(this.getRestaurantsUseCase);

  Future<void> getRestaurants() async {
    try {
      final result = await getRestaurantsUseCase.getRestaurants();
      restaurants = result;
      notifyListeners();
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
