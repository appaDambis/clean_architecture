import 'dart:convert';
import 'dart:developer';

import 'package:clean_architecture/fetaures/restaurants/Data/model/items_model.dart';
import 'package:http/http.dart' as http;

class ItemsDatasource {
  Future<List<ItemsModel>> getItems() async {
    final response = await http.get(
      Uri.parse("https://fakerestaurantapi.runasp.net/api/Restaurant/items"),
    );
    if (response.statusCode == 200) {
      log("Inside if from datasource");
      final List<dynamic> data = jsonDecode(response.body);
      log(data.toString());
      return data.map((json) => ItemsModel.fromJson(json)).toList();
    } else {
      throw Exception('Failde to load');
    }
  }
}
