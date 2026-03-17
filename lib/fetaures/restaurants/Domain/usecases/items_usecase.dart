import 'package:clean_architecture/fetaures/restaurants/Domain/entities/items_entities.dart';
import 'package:clean_architecture/fetaures/restaurants/Domain/repositories/items_repo.dart';

class ItemsUsecase {
  final ItemsRepo itemsRepo;

  ItemsUsecase(this.itemsRepo);

  Future<List<ItemsEntities>> getItems() async {
    return await itemsRepo.getItems();
  }
}
