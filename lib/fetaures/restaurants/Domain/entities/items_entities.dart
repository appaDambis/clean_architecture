class ItemsEntities {
  final int itemID;
  final num itemPrice;
  final String restaurantName;
  final int restuarantID;
  final String imageUrl;
  final String itemName;
  final String itemDescription;

  ItemsEntities({
    required this.itemID,
    required this.imageUrl,
    required this.itemPrice,
    required this.restaurantName,
    required this.restuarantID,
    required this.itemName,
    required this.itemDescription,
  });
}
