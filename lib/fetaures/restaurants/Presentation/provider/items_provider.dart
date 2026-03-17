import 'dart:developer';

import 'package:clean_architecture/fetaures/restaurants/Domain/entities/items_entities.dart';
import 'package:clean_architecture/fetaures/restaurants/Domain/usecases/items_usecase.dart';
import 'package:flutter/material.dart';

class ItemsProvider extends ChangeNotifier {
  List<ItemsEntities> items = [];

  final ItemsUsecase itemsUsecase;

  ItemsProvider(this.itemsUsecase);

  Future<void> get_items() async {
    try {
      final result = await itemsUsecase.getItems();
      items = result;
      notifyListeners();
    } catch (e) {
      log(e.toString());

      throw Exception(e.toString());
    }
  }
}
