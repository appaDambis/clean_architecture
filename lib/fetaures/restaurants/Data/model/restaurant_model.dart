import 'package:clean_architecture/fetaures/restaurants/Domain/entities/restaurant_entities.dart';

class RestaurantModel extends RestaurantEntities {
  RestaurantModel({
    required super.restaurantID,
    required super.restaurantName,
    required super.address,
    required super.type,
    required super.parkingLot,
  });

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      restaurantID: json['restaurantID'],
      restaurantName: json['restaurantName'],
      address: json['address'],
      type: json['type'],
      parkingLot: json['parkingLot'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'restaurantID': restaurantID,
      'restaurantName': restaurantName,
      'address': address,
      'type': type,
      'parkingLot': parkingLot,
    };
  }
}
