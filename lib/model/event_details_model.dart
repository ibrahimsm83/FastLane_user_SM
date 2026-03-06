import 'event_create_model.dart';

class EventDetails {
  int? id;
  String? name;
  String? userAddress;
  String? startDatetime;
  String? endDatetime;
  List<String>? images;
  String? entryType;
  String? description;
  List<Ticket>? tickets;

  EventDetails({
    this.id,
    this.name,
    this.userAddress,
    this.startDatetime,
    this.endDatetime,
    this.images,
    this.entryType,
    this.description,
    this.tickets,

  });

  // 🟢 Empty constructor
  EventDetails.empty() {
    id = 0;
    name = '';
    userAddress = '';
    startDatetime = '';
    endDatetime = '';
    images = [];
    entryType = '';
    description = '';
    tickets = [];
  }

  factory EventDetails.fromJson(Map<String, dynamic> json) {
    return EventDetails(
      id: json['id'],
      name: json['name'],
      userAddress: json['user_address'],
      startDatetime: json['start_datetime'],
      endDatetime: json['end_datetime'],
      images: (json['images'] as List?)?.map((e) => e.toString()).toList(),
      entryType: json['entry_type'],
      description: json['description'],
      tickets: (json['tickets'] as List?)
          ?.map((e) => Ticket.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'user_address': userAddress,
      'start_datetime': startDatetime,
      'end_datetime': endDatetime,
      'images': images,
      'entry_type': entryType,
      'description': description,
      'tickets': tickets?.map((e) => e.toJson()).toList(),
    };
  }
}