import 'dart:convert';

import 'package:clean_architecture/fetaures/restaurants/Data/model/restaurant_model.dart';
import 'package:http/http.dart' as http;

class RestaurantDataSource {
  Future<List<RestaurantModel>> getRestaurants() async {
    final response = await http.get(
      Uri.parse('https://fakerestaurantapi.runasp.net/api/Restaurant'),
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => RestaurantModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load restaurants');
    }
  }
}
