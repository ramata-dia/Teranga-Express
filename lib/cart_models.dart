import 'main.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => product.price * quantity;

  Map<String, dynamic> toJson() => {
    'productId': product.id,
    'productName': product.name,
    'price': product.price,
    'quantity': quantity,
    'totalPrice': totalPrice,
  };
}

class Cart {
  final List<CartItem> items = [];

  void addItem(Product product) {
    final existingIndex = items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex >= 0) {
      items[existingIndex].quantity++;
    } else {
      items.add(CartItem(product: product));
    }
  }

  void removeItem(String productId) {
    items.removeWhere((item) => item.product.id == productId);
  }

  void updateQuantity(String productId, int quantity) {
    final index = items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        items.removeAt(index);
      } else {
        items[index].quantity = quantity;
      }
    }
  }

  void clear() {
    items.clear();
  }

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      items.fold(0.0, (sum, item) => sum + item.totalPrice);

  bool get isEmpty => items.isEmpty;

  List<Map<String, dynamic>> toJson() =>
      items.map((item) => item.toJson()).toList();
}

class OrderRequest {
  final String customerName;
  final String customerPhone;
  final String customerEmail;
  final String deliveryAddress;
  final String city;
  final String postalCode;
  final String paymentMethod;
  final List<Map<String, dynamic>> items;
  final double totalAmount;
  final String? notes;

  OrderRequest({
    required this.customerName,
    required this.customerPhone,
    required this.customerEmail,
    required this.deliveryAddress,
    required this.city,
    required this.postalCode,
    required this.paymentMethod,
    required this.items,
    required this.totalAmount,
    this.notes,
  });

  Map<String, dynamic> toJson() => {
    'customerName': customerName,
    'customerPhone': customerPhone,
    'customerEmail': customerEmail,
    'deliveryAddress': deliveryAddress,
    'city': city,
    'postalCode': postalCode,
    'paymentMethod': paymentMethod,
    'items': items,
    'totalAmount': totalAmount,
    'notes': notes,
    'orderDate': DateTime.now().toIso8601String(),
  };
}

class OrderResponse {
  final String orderId;
  final String status;
  final String message;
  final DateTime? estimatedDelivery;

  OrderResponse({
    required this.orderId,
    required this.status,
    required this.message,
    this.estimatedDelivery,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      orderId: json['orderId'] ?? '',
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      estimatedDelivery: json['estimatedDelivery'] != null
          ? DateTime.parse(json['estimatedDelivery'])
          : null,
    );
  }
}
