import 'package:clean_architecture/fetaures/restaurants/Data/datasources/items_datasource.dart';
import 'package:clean_architecture/fetaures/restaurants/Domain/entities/items_entities.dart';
import 'package:clean_architecture/fetaures/restaurants/Domain/repositories/items_repo.dart';

class ItemsRepoimpl implements ItemsRepo {
  final ItemsDatasource itemsDatasource;

  ItemsRepoimpl(this.itemsDatasource);
  @override
  Future<List<ItemsEntities>> getItems() {
    try {
      final result = itemsDatasource.getItems();
      return result;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
