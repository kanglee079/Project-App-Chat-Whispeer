class TopicModel {
  final String id;
  final String name;
  final String slug;
  final String description;

  TopicModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
  });

  factory TopicModel.fromJson(Map<String, dynamic> json) {
    return TopicModel(
      id: json['id']?.toString() ?? json['_id']?.toString() ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

