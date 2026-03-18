import 'package:flutter/foundation.dart';
import '../models/product.dart';

class ShopProvider with ChangeNotifier {
  // bug 11
  //vatRate must be decimal number (0.14) not integer (14) to correct calculation.
  static const double vatRate = 0.14;

  List<Product> products = [
    const Product(
      id: 'p1',
      title: 'كاميرا احترافية',
      price: 23000,
      imageUrl: 'https://picsum.photos/seed/p1/400/300',
      description: 'كاميرا بدقة عالية مناسبة للتصوير.',
    ),
    const Product(
      id: 'p2',
      title: 'لابتوب 14 بوصة',
      price: 44500,
      imageUrl: 'https://picsum.photos/seed/p2/400/300',
      description: 'لابتوب أداء قوي.',
    ),
  ];

  List<Product> cart = [];
  double total = 0;

  Product byId(String id) {
    return products.firstWhere((p) => p.id == id);
  }

  void addToCart(Product product) {
    if (!cart.any((p) => p.id == product.id)) {
      cart.add(product);
    }
    // bug 12
    // I added notifyListeners so when i click on add to cart product must be added and its value appear in home screen
    notifyListeners();
    recalculateTotal();
  }

  void removeFromCart(Product product) {
    cart.remove(product);

    recalculateTotal();

    notifyListeners();
  }

  double calculateFinalPrice(Product product) {
    double price = product.price;
    // bug 13 check calculation order

    // I correct order so that the discount is applied before vat in all price calculations/
    if (price > 10000) {
      price -= price * 0.10;
    }
    price += (price * 0.14);

    return price;
  }

  void recalculateTotal() {
    total = 0;

    for (var item in cart) {
      total += calculateFinalPrice(item);
    }

    total = double.parse(total.toStringAsFixed(2));
  }
}
