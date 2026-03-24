import 'dart:convert';
import 'package:http/http.dart' as http;
import 'cart_models.dart';

// ============================================================================
// SERVICE POUR GÉRER LES APPELS API DU PANIER ET DES COMMANDES
// ============================================================================

class CartService {
  // URL de base du backend Spring Boot
  static const String baseUrl = 'http://10.0.2.2:8083/api';

  // Singleton pattern
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  // Instance globale du panier
  final Cart cart = Cart();

  // Créer une commande
  Future<OrderResponse> createOrder(OrderRequest orderRequest) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/orders/create'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(orderRequest.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return OrderResponse.fromJson(data);
      } else {
        throw Exception(
          'Erreur lors de la création de la commande: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  // Vérifier la disponibilité des produits
  Future<bool> checkProductAvailability(List<CartItem> items) async {
    try {
      final productIds = items.map((item) => item.product.id).toList();

      final response = await http.post(
        Uri.parse('$baseUrl/products/check-availability'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'productIds': productIds}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['available'] ?? false;
      }
      return false;
    } catch (e) {
      print('Erreur lors de la vérification: $e');
      return false;
    }
  }

  // Calculer les frais de livraison
  Future<double> calculateDeliveryFee(String city, String postalCode) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/delivery/calculate-fee'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'city': city, 'postalCode': postalCode}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return (data['deliveryFee'] ?? 0).toDouble();
      }
      return 2500.0; // Frais par défaut
    } catch (e) {
      print('Erreur lors du calcul des frais: $e');
      return 2500.0;
    }
  }

  // Valider un code promo
  Future<Map<String, dynamic>?> validatePromoCode(
    String promoCode,
    double totalAmount,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/promo/validate'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'promoCode': promoCode, 'totalAmount': totalAmount}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['valid'] == true) {
          return {
            'discountAmount': (data['discountAmount'] ?? 0).toDouble(),
            'discountPercentage': (data['discountPercentage'] ?? 0).toDouble(),
          };
        }
      }
      return null;
    } catch (e) {
      print('Erreur lors de la validation du code promo: $e');
      return null;
    }
  }

  // Obtenir l'historique des commandes
  Future<List<OrderResponse>> getOrderHistory(String customerPhone) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/orders/history/$customerPhone'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => OrderResponse.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print('Erreur lors de la récupération de l\'historique: $e');
      return [];
    }
  }

  // Suivre une commande
  Future<Map<String, dynamic>?> trackOrder(String orderId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/orders/track/$orderId'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      print('Erreur lors du suivi de la commande: $e');
      return null;
    }
  }
}
