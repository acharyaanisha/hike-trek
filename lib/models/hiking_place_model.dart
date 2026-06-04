class HikingPlaceModel {
  final String id;
  final String name;
  final String description;
  final String category;
  final String difficulty;
  final String duration;
  final double distance;
  final double elevation;
  final double latitude;
  final double longitude;
  final List<String> images;
  final double rating;
  final bool isSaved;
  final bool isCompleted;

  HikingPlaceModel({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.difficulty,
    required this.duration,
    required this.distance,
    required this.elevation,
    required this.latitude,
    required this.longitude,
    required this.images,
    required this.rating,
    this.isSaved = false,
    this.isCompleted = false,
  });

  factory HikingPlaceModel.fromJson(Map<String, dynamic> json) {
    return HikingPlaceModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      difficulty: json['difficulty'] as String,
      duration: json['duration'] as String,
      distance: (json['distance'] as num).toDouble(),
      elevation: (json['elevation'] as num).toDouble(),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      images: List<String>.from(json['images'] as List<dynamic>),
      rating: (json['rating'] as num).toDouble(),
      isSaved: json['isSaved'] as bool? ?? false,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  HikingPlaceModel copyWith({bool? isSaved, bool? isCompleted}) {
    return HikingPlaceModel(
      id: id,
      name: name,
      description: description,
      category: category,
      difficulty: difficulty,
      duration: duration,
      distance: distance,
      elevation: elevation,
      latitude: latitude,
      longitude: longitude,
      images: images,
      rating: rating,
      isSaved: isSaved ?? this.isSaved,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
