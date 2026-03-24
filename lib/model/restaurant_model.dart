class Restaurant {
  final int? id;
  final String nom;
  final String cuisine;
  final double note;
  final String temps;
  final String image;
  final String? promo;

  Restaurant({
    this.id,
    required this.nom,
    required this.cuisine,
    required this.note,
    required this.temps,
    required this.image,
    this.promo,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'] as int?,
      nom: json['nom'] as String? ?? '',
      cuisine: json['cuisine'] as String? ?? '',
      // Gestion sécurisée de la conversion en double
      note: _parseDouble(json['note']),
      temps: json['temps'] as String? ?? '',
      image: json['image'] as String? ?? '🍽️',
      promo: json['promo'] as String?,
    );
  }

  // Méthode helper pour convertir en double en toute sécurité
  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'cuisine': cuisine,
      'note': note,
      'temps': temps,
      'image': image,
      'promo': promo,
    };
  }
}
