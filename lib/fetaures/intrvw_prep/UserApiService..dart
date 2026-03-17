import 'dart:convert';

import 'package:clean_architecture/fetaures/intrvw_prep/users_model.dart';
import 'package:http/http.dart' as http;

class Userapiservice {
  Future<UserModel> fetchUser() async {
    final response = await http.get(
      Uri.parse("http://jsonplaceholder.typicode.com/users/1"),
    );
    final body = jsonDecode(response.body);
    print(body);
    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
      // return UserModel(
      //   id: body['id'],
      //   name: body['name'],
      //   email: body['email'],
      // );
    } else {
      throw Exception("Failed to load user");
    }
  }

  Future<String> createUser(UserModel user) async {
    final response = await http.post(
      Uri.parse("http://jsonplaceholder.typicode.com/users"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );
    final res = jsonDecode(response.body);
    print(res);
    print(response.statusCode);

    if (response.statusCode == 201) {
      print("user created");
      return "User created Successfully";
    } else {
      throw Exception("Failed to create user");
    }
  }
}
