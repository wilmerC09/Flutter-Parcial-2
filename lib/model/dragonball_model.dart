class DragonballModel {
  int id;
  String name;
  String description;
  String race;
  String gender;
  String image;
  String ki;       
  String maxKi;    
  List<String> transformationImages;

  DragonballModel({
    required this.id,
    required this.name,
    required this.description,
    required this.race,
    required this.gender,
    required this.image,
    required this.ki,
    required this.maxKi,
    required this.transformationImages,
  });

  factory DragonballModel.fromJsonMap(Map<String, dynamic> json) {
    // Extraer imágenes de transformaciones
    List<dynamic> transformations = json["transformations"] ?? [];
    List<String> images = transformations
        .map((t) => t["image"]?.toString() ?? "")
        .where((url) => url.isNotEmpty)
        .toList();

    return DragonballModel(
      id: json["id"] ?? 0,
      name: json["name"] ?? "Not name",
      description: json["description"] ?? "Not description",
      race: json["race"] ?? "Not race",
      gender: json["gender"] ?? "Not gender",
      image: json["image"] ?? "",
      ki: json["ki"] ?? "Unknown",          // 👈 nuevo
      maxKi: json["maxKi"] ?? "Unknown",    // 👈 nuevo
      transformationImages: images,
    );
  }
}
