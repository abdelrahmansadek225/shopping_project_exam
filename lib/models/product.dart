class Product {
  final String id;
  final String title;
  final double price; //bug 14 change price type to double to be able to perform calculations on it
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