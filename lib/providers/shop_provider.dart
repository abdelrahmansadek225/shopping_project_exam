import 'package:flutter/foundation.dart';
import '../models/product.dart';

class ShopProvider with ChangeNotifier {
  // bug 11 change the Vat rate value to be 14% instead of 14 as a percentage value to be used in the calculation of the final price correctly
  static const double vatRate = 0.14;

  List<Product> products = [
    const Product(
      id: 'p1',
      title: 'كاميرا احترافية',
      price: 2300,
      imageUrl: 'https://picsum.photos/seed/p1/400/300',
      description: 'كاميرا بدقة عالية مناسبة للتصوير.',
    ),
    const Product(
      id: 'p2',
      title: 'لابتوب 14 بوصة',
      price: 4450,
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

  //Bug 15 make the user add the product more than one time to the cart

          cart.add(product);

    // bug 12 add notifyListeners to update the UI and total price when adding a product to the cart

    notifyListeners();

    recalculateTotal();
  }

  void removeFromCart(Product product) {
    cart.remove(product);

    recalculateTotal();

    notifyListeners();
  }

  double calculateFinalPrice(Product product) {
    double price = (product.price);
    // bug 13 change the order of applying the discount and VAT to apply the discount first and then apply VAT on the discounted price to calculate the final price correctly

    if (price > 10000) {
      price -= price * 0.10;
    }
    price += price * 0.14; 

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
