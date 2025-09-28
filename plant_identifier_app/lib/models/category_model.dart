class PlantCategory {
  final String id;
  final String name;
  final String iconName;
  final int plantCount;
  final String description;

  PlantCategory({
    required this.id,
    required this.name,
    required this.iconName,
    required this.plantCount,
    required this.description,
  });

  factory PlantCategory.fromJson(Map<String, dynamic> json) {
    return PlantCategory(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      iconName: json['iconName'] ?? '',
      plantCount: json['plantCount'] ?? 0,
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'iconName': iconName,
      'plantCount': plantCount,
      'description': description,
    };
  }
}