class PerfumeModel {
  final String id;
  final String name;
  final String brand;
  final double price50ml;
  final double price100ml;
  final double price200ml;
  final String imageAsset;
  final double rating;
  final int reviewsCount;
  final String scentFamily; // Oud, Floral, Amber, Fresh, Gourmand
  final String description;
  final String story;
  final List<String> topNotes;
  final List<String> middleNotes;
  final List<String> baseNotes;
  final int projection; // 1-5
  final int longevity; // 1-5
  final String gender; // Unisex, Pour Homme, Pour Femme

  const PerfumeModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.price50ml,
    required this.price100ml,
    required this.price200ml,
    required this.imageAsset,
    required this.rating,
    required this.reviewsCount,
    required this.scentFamily,
    required this.description,
    required this.story,
    required this.topNotes,
    required this.middleNotes,
    required this.baseNotes,
    required this.projection,
    required this.longevity,
    required this.gender,
  });

  factory PerfumeModel.fromJson(Map<String, dynamic> json) {
    return PerfumeModel(
      id: json['id'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String,
      price50ml: (json['price50ml'] as num).toDouble(),
      price100ml: (json['price100ml'] as num).toDouble(),
      price200ml: (json['price200ml'] as num).toDouble(),
      imageAsset: json['imageAsset'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewsCount: json['reviewsCount'] as int,
      scentFamily: json['scentFamily'] as String,
      description: json['description'] as String,
      story: json['story'] as String,
      topNotes: List<String>.from(json['topNotes'] as List),
      middleNotes: List<String>.from(json['middleNotes'] as List),
      baseNotes: List<String>.from(json['baseNotes'] as List),
      projection: json['projection'] as int,
      longevity: json['longevity'] as int,
      gender: json['gender'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'price50ml': price50ml,
      'price100ml': price100ml,
      'price200ml': price200ml,
      'imageAsset': imageAsset,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'scentFamily': scentFamily,
      'description': description,
      'story': story,
      'topNotes': topNotes,
      'middleNotes': middleNotes,
      'baseNotes': baseNotes,
      'projection': projection,
      'longevity': longevity,
      'gender': gender,
    };
  }
}
