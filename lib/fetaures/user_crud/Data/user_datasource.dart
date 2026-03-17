import 'dart:convert';
import 'dart:developer';

import 'package:clean_architecture/fetaures/user_crud/Data/user_model.dart';
import 'package:http/http.dart' as http;

class UserDatasource {
  Future<List<UserModel>> getUser() async {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
    );
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      log(data.toString());
      return data.map((json) => UserModel.fromJson(json)).toList();
    } else {
      log("Inside else");
      throw Exception("Failed to load users: ${response.statusCode}");
    }
  }
}
