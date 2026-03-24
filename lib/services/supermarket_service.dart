import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import '../model/supermarket_model.dart';

class SupermarketService {
  static const String _apiKey = 'VOTRE_CLE_API_GOOGLE';
  static const String _baseUrl = 'https://maps.googleapis.com/maps/api/place';

  Future<Position> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Le service de localisation est désactivé');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Permission de localisation refusée');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Permission de localisation définitivement refusée');
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Future<List<Supermarket>> searchNearbySupemarkets({
    required double latitude,
    required double longitude,
    int radius = 5000,
    String? keyword,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl/nearbysearch/json').replace(
        queryParameters: {
          'location': '$latitude,$longitude',
          'radius': radius.toString(),
          'type': 'supermarket',
          if (keyword != null) 'keyword': keyword,
          'key': _apiKey,
          'language': 'fr',
        },
      );

      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'OK') {
          List<dynamic> results = data['results'];
          return results
              .map((json) => Supermarket.fromGooglePlaces(json))
              .toList();
        } else if (data['status'] == 'ZERO_RESULTS') {
          return [];
        } else {
          throw Exception('Erreur API: ${data['status']}');
        }
      } else {
        throw Exception('Erreur HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  Future<SupermarketDetails> getPlaceDetails(String placeId) async {
    try {
      final url = Uri.parse('$_baseUrl/details/json').replace(
        queryParameters: {
          'place_id': placeId,
          'fields':
              'name,formatted_address,formatted_phone_number,opening_hours,rating,photos,website,types',
          'key': _apiKey,
          'language': 'fr',
        },
      );

      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'OK') {
          return SupermarketDetails.fromJson(data['result']);
        } else {
          throw Exception('Erreur API: ${data['status']}');
        }
      } else {
        throw Exception('Erreur HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }

  String getPhotoUrl(String photoReference, {int maxWidth = 400}) {
    return '$_baseUrl/photo?maxwidth=$maxWidth&photo_reference=$photoReference&key=$_apiKey';
  }
}
