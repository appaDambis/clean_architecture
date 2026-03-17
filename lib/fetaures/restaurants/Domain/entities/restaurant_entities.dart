class RestaurantEntities {
  final int restaurantID;
  final String restaurantName;
  final String address;
  final String type;
  final bool? parkingLot;

  RestaurantEntities({
    required this.restaurantID,
    required this.restaurantName,
    required this.address,
    required this.type,
    this.parkingLot,
  });
}
