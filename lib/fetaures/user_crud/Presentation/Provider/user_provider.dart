import 'dart:developer';

import 'package:clean_architecture/fetaures/user_crud/Domain/user_entities.dart';
import 'package:clean_architecture/fetaures/user_crud/Domain/user_usecase.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  List<UserEntities> list = [];

  final UserUsecase usecase;

  UserProvider({required this.usecase});

  bool isLoading = false;
  String error = '';

  Future<void> getUsers() async {
    try {
      isLoading = true;
      error = '';
      notifyListeners();

      final result = await usecase.getUsers();
      list = result;
    } catch (e) {
      log(e.toString());
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
