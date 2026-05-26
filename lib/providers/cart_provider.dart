import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class CartProvider with ChangeNotifier {
  final Map<String, CartItem> _items = {};
  double _discountRate = 0.0;
  String? _appliedPromo;

  // Getters
  List<CartItem> get items => _items.values.toList();
  
  int get itemCount {
    int totalCount = 0;
    _items.forEach((key, cartItem) {
      totalCount += cartItem.quantity;
    });
    return totalCount;
  }

  double get subtotal {
    double total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.totalPrice;
    });
    return total;
  }

  double get discount => subtotal * _discountRate;
  
  double get tax => (subtotal - discount) * 0.11; // 11% PPN

  double get shippingFee {
    if (subtotal == 0 || subtotal >= 100.0) {
      return 0.0; // Free shipping for orders over $100 or empty cart
    }
    return 10.0; // Flat $10.00 shipping fee
  }

  double get total {
    if (subtotal == 0) return 0.0;
    return subtotal - discount + tax + shippingFee;
  }

  String? get appliedPromo => _appliedPromo;
  double get discountRate => _discountRate;

  // Cart operations
  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      // Increase quantity
      _items.update(
        product.id,
        (existingItem) => CartItem(
          product: existingItem.product,
          quantity: existingItem.quantity + 1,
        ),
      );
    } else {
      // Add new item
      _items.putIfAbsent(
        product.id,
        () => CartItem(product: product, quantity: 1),
      );
    }
    notifyListeners();
  }

  void incrementQuantity(String productId) {
    if (_items.containsKey(productId)) {
      _items.update(
        productId,
        (existingItem) => CartItem(
          product: existingItem.product,
          quantity: existingItem.quantity + 1,
        ),
      );
      notifyListeners();
    }
  }

  void decrementQuantity(String productId) {
    if (!_items.containsKey(productId)) return;

    if (_items[productId]!.quantity > 1) {
      _items.update(
        productId,
        (existingItem) => CartItem(
          product: existingItem.product,
          quantity: existingItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  bool applyPromo(String code) {
    final cleanCode = code.trim().toUpperCase();
    if (cleanCode == 'TUGAS10') {
      _discountRate = 0.10; // 10% discount
      _appliedPromo = 'TUGAS10';
      notifyListeners();
      return true;
    } else if (cleanCode == 'SOLSTICE20') {
      _discountRate = 0.20; // 20% discount for premium feel
      _appliedPromo = 'SOLSTICE20';
      notifyListeners();
      return true;
    }
    return false;
  }

  void removePromo() {
    _discountRate = 0.0;
    _appliedPromo = null;
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _discountRate = 0.0;
    _appliedPromo = null;
    notifyListeners();
  }
}
