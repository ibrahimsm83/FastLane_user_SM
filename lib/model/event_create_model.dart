class EventResponse {
  int? userId;
  String? name;
  String? startDatetime;
  String? endDatetime;
  String? description;
  List<String>? images;
  bool? ladiesFree;
  bool? studentFriendly;
  String? entryType;
  String? updatedAt;
  String? createdAt;
  int? id;
  List<Ticket>? tickets;

  EventResponse({
    this.userId,
    this.name,
    this.startDatetime,
    this.endDatetime,
    this.description,
    this.images,
    this.ladiesFree,
    this.studentFriendly,
    this.entryType,
    this.updatedAt,
    this.createdAt,
    this.id,
    this.tickets,
  });

  factory EventResponse.fromJson(Map<String, dynamic> json) {
    return EventResponse(
      userId: json['user_id'],
      name: json['name'],
      startDatetime: json['start_datetime'],
      endDatetime: json['end_datetime'],
      description: json['description'],
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      ladiesFree: json['ladies_free'],
      studentFriendly: json['student_friendly'],
      entryType: json['entry_type'],
      updatedAt: json['updated_at'],
      createdAt: json['created_at'],
      id: json['id'],
      tickets: json['tickets'] != null
          ? (json['tickets'] as List)
          .map((e) => Ticket.fromJson(e))
          .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'name': name,
      'start_datetime': startDatetime,
      'end_datetime': endDatetime,
      'description': description,
      'images': images,
      'ladies_free': ladiesFree,
      'student_friendly': studentFriendly,
      'entry_type': entryType,
      'updated_at': updatedAt,
      'created_at': createdAt,
      'id': id,
      'tickets': tickets?.map((e) => e.toJson()).toList(),
    };
  }
}

class Ticket {
  int? id;
  int? eventId;
  String? tier;
  String? price;
  int? limit;
  List<String>? perks;
  String? qrCode;
  String? createdAt;
  String? updatedAt;

  Ticket({
    this.id,
    this.eventId,
    this.tier,
    this.price,
    this.limit,
    this.perks,
    this.qrCode,
    this.createdAt,
    this.updatedAt,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['id'],
      eventId: json['event_id'],
      tier: json['tier'],
      price: json['price'],
      limit: json['limit'],
      perks: json['perks'] != null ? List<String>.from(json['perks']) : null,
      qrCode: json['qr_code'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'event_id': eventId,
      'tier': tier,
      'price': price,
      'limit': limit,
      'perks': perks,
      'qr_code': qrCode,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
