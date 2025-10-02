class EventListModel {
  int? id;
  String? name;
  String? userAddress;
  String? startDatetime;
  String? endDatetime;
  String? images;
  String? entryType;

  EventListModel({
    this.id,
    this.name,
    this.userAddress,
    this.startDatetime,
    this.endDatetime,
    this.images,
    this.entryType,
  });

  // Empty constructor
  EventListModel.empty()
      : id = 0,
        name = "",
        userAddress = "",
        startDatetime = "",
        endDatetime = "",
        images = "",
        entryType = "";

  // From JSON
  factory EventListModel.fromJson(Map<String, dynamic> json) {
    return EventListModel(
      id: json['id'],
      name: json['name'],
      userAddress: json['user_address'],
      startDatetime: json['start_datetime'],
      endDatetime: json['end_datetime'],
      images: json['images'],
      entryType: json['entry_type'],
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "user_address": userAddress,
      "start_datetime": startDatetime,
      "end_datetime": endDatetime,
      "images": images,
      "entry_type": entryType,
    };
  }
}
