import 'package:clean_architecture/fetaures/restaurants/Domain/entities/items_entities.dart';

class ItemsModel extends ItemsEntities {
  ItemsModel({
    required super.itemID,
    required super.imageUrl,
    required super.itemPrice,
    required super.restaurantName,
    required super.restuarantID,
    required super.itemName,
    required super.itemDescription,
  });

  factory ItemsModel.fromJson(Map<String, dynamic> json) {
    return ItemsModel(
      itemID: json['itemID'],
      imageUrl: json['imageUrl'],
      itemPrice: json['itemPrice'],
      restaurantName: json['restaurantName'],
      restuarantID: json['restaurantID'],
      itemName: json['itemName'] ?? '',
      itemDescription: json['itemDescription'] ?? '',
    );
  }
}
