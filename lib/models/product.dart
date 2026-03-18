class Product {
  final String id;
  final String title;
  final double price; //bug 14 
  // solve "Refactor the product to use double in the price the decimal number"
  final String imageUrl;
  final String description;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.description,
  });
}