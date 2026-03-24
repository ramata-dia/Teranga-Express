class Supermarket {
  final String placeId;
  final String nom;
  final String adresse;
  final double latitude;
  final double longitude;
  final double? note;
  final int? totalAvis;
  final bool? ouvert;
  final String? photoReference;
  final double? distance; // En mètres

  Supermarket({
    required this.placeId,
    required this.nom,
    required this.adresse,
    required this.latitude,
    required this.longitude,
    this.note,
    this.totalAvis,
    this.ouvert,
    this.photoReference,
    this.distance,
  });

  factory Supermarket.fromGooglePlaces(Map<String, dynamic> json) {
    final geometry = json['geometry'];
    final location = geometry['location'];
    final photos = json['photos'] as List?;

    return Supermarket(
      placeId: json['place_id'],
      nom: json['name'] ?? 'Supermarché',
      adresse: json['vicinity'] ?? 'Adresse non disponible',
      latitude: location['lat'].toDouble(),
      longitude: location['lng'].toDouble(),
      note: json['rating']?.toDouble(),
      totalAvis: json['user_ratings_total'],
      ouvert: json['opening_hours']?['open_now'],
      photoReference: photos != null && photos.isNotEmpty
          ? photos[0]['photo_reference']
          : null,
    );
  }

  String get distanceFormatted {
    if (distance == null) return '';
    if (distance! < 1000) {
      return '${distance!.round()} m';
    }
    return '${(distance! / 1000).toStringAsFixed(1)} km';
  }

  String get horaireText {
    if (ouvert == null) return 'Horaires non disponibles';
    return ouvert! ? 'Ouvert maintenant' : 'Fermé';
  }

  String get emoji {
    // Emojis basés sur le nom du supermarché
    final nomLower = nom.toLowerCase();
    if (nomLower.contains('auchan')) return '🏪';
    if (nomLower.contains('carrefour')) return '🛍️';
    if (nomLower.contains('casino')) return '🛒';
    if (nomLower.contains('leader')) return '🏬';
    if (nomLower.contains('market')) return '🏪';
    return '🛒'; // Emoji par défaut
  }
}

class SupermarketDetails {
  final String nom;
  final String adresse;
  final String? telephone;
  final String? siteWeb;
  final double? note;
  final List<String>? horaires;
  final bool? ouvertMaintenant;
  final List<String>? photos;

  SupermarketDetails({
    required this.nom,
    required this.adresse,
    this.telephone,
    this.siteWeb,
    this.note,
    this.horaires,
    this.ouvertMaintenant,
    this.photos,
  });

  factory SupermarketDetails.fromJson(Map<String, dynamic> json) {
    final openingHours = json['opening_hours'];
    final photos = json['photos'] as List?;

    return SupermarketDetails(
      nom: json['name'],
      adresse: json['formatted_address'],
      telephone: json['formatted_phone_number'],
      siteWeb: json['website'],
      note: json['rating']?.toDouble(),
      horaires: openingHours != null
          ? List<String>.from(openingHours['weekday_text'] ?? [])
          : null,
      ouvertMaintenant: openingHours?['open_now'],
      photos: photos?.map((p) => p['photo_reference'] as String).toList(),
    );
  }
}
