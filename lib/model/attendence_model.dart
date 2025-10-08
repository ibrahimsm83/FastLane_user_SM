class Attendee {
  int? userId;
  String? userName;
  String? userImage;
  String? ticketTier;

  Attendee({
    this.userId,
    this.userName,
    this.userImage,
    this.ticketTier,
  });

  // ✅ fromJson factory (safe null handling)
  factory Attendee.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Attendee();
    return Attendee(
      userId: json['user_id'] is int
          ? json['user_id']
          : int.tryParse(json['user_id']?.toString() ?? ''),
      userName: json['user_name']?.toString(),
      userImage: json['user_image']?.toString(),
      ticketTier: json['ticket_tier']?.toString(),
    );
  }

  // ✅ toJson (for sending back to API if needed)
  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'user_name': userName,
      'user_image': userImage,
      'ticket_tier': ticketTier,
    };
  }

  // ✅ Optional: fromList helper
  static List<Attendee> fromList(List<dynamic>? list) {
    if (list == null) return [];
    return list.map((e) => Attendee.fromJson(e)).toList();
  }
}
