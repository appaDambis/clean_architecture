import 'package:clean_architecture/fetaures/restaurants/Domain/entities/items_entities.dart';

abstract class ItemsRepo {
  Future<List<ItemsEntities>> getItems();
}
