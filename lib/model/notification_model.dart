class NotificationModel {
  int? id;
  int? userId;
  int? eventId;
  String? title;
  String? message;
  String? type;
  int? isRead;
  String? createdAt;
  String? updatedAt;
  String? eventImage;

  // 🔹 Empty constructor
  NotificationModel({
    this.id,
    this.userId,
    this.eventId,
    this.title,
    this.message,
    this.type,
    this.isRead,
    this.createdAt,
    this.updatedAt,
    this.eventImage,
  });

  // 🔹 From JSON
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'],
      userId: json['user_id'],
      eventId: json['event_id'],
      title: json['title'],
      message: json['message'],
      type: json['type'],
      isRead: json['is_read'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      eventImage: json['event_image'],
    );
  }

  // 🔹 To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'event_id': eventId,
      'title': title,
      'message': message,
      'type': type,
      'is_read': isRead,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'event_image': eventImage,
    };
  }
}
