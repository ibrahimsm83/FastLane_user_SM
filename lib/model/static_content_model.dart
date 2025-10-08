class StaticContent {
  final int id;
  final String content;
  final String type;
  final DateTime createdAt;
  final DateTime updatedAt;

  StaticContent({
    required this.id,
    required this.content,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
  });

  factory StaticContent.fromJson(Map<String, dynamic> json) {
    return StaticContent(
      id: json['id'],
      content: json['content'],
      type: json['type'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}