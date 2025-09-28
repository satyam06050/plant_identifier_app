class Plant {
  final String id;
  final String name;
  final String scientificName;
  final String family;
  final String origin;
  final String lightRequirement;
  final String waterRequirement;
  final String status;
  final String imageUrl;
  final List<String> careInstructions;
  final List<String> gallery;

  Plant({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.family,
    required this.origin,
    required this.lightRequirement,
    required this.waterRequirement,
    required this.status,
    required this.imageUrl,
    required this.careInstructions,
    required this.gallery,
  });

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      scientificName: json['scientificName'] ?? '',
      family: json['family'] ?? '',
      origin: json['origin'] ?? '',
      lightRequirement: json['lightRequirement'] ?? '',
      waterRequirement: json['waterRequirement'] ?? '',
      status: json['status'] ?? 'Healthy',
      imageUrl: json['imageUrl'] ?? '',
      careInstructions: List<String>.from(json['careInstructions'] ?? []),
      gallery: List<String>.from(json['gallery'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'scientificName': scientificName,
      'family': family,
      'origin': origin,
      'lightRequirement': lightRequirement,
      'waterRequirement': waterRequirement,
      'status': status,
      'imageUrl': imageUrl,
      'careInstructions': careInstructions,
      'gallery': gallery,
    };
  }
}