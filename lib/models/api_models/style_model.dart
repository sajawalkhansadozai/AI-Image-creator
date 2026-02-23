class StyleModel {
  final String id;
  final String name;

  StyleModel({required this.id, required this.name});

  factory StyleModel.fromJson(Map<String, dynamic> json) {
    return StyleModel(
      id: json['id'] ?? '',    // <-- use correct key from API
      name: json['name'] ?? '',
    );
  }
}
