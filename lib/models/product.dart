class Product {
  final String id;
  final String title;
  //Price must be number not string to use it in calculations
  final double price; //bug 14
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
