import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/restaurant_model.dart';

class RestaurantService {
  // Utilisez 10.0.2.2 pour l'émulateur Android (au lieu de localhost)
  // Utilisez localhost pour iOS Simulator ou appareil physique sur le même réseau
  static const String baseUrl = 'http://10.0.2.2:8083/api/restaurants';

  // Alternative : utilisez votre IP locale si vous testez sur un appareil physique
  // static const String baseUrl = 'http://192.168.1.X:8083/api/restaurants';

  Future<List<Restaurant>> getAllRestaurants() async {
    try {
      final response = await http
          .get(
            Uri.parse(baseUrl),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => Restaurant.fromJson(json)).toList();
      } else {
        throw Exception('Erreur HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  Future<List<Restaurant>> getRestaurantsByCuisine(String cuisine) async {
    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl/cuisine/$cuisine'),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => Restaurant.fromJson(json)).toList();
      } else {
        throw Exception('Erreur HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  Future<Restaurant> getRestaurantById(int id) async {
    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl/$id'),
            headers: {'Content-Type': 'application/json'},
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return Restaurant.fromJson(json.decode(response.body));
      } else {
        throw Exception('Restaurant non trouvé');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }
}
