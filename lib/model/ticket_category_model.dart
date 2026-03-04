class TicketCategoryModel {
  int? status;
  String? message;
  List<TicketCategoryData>? data;

  TicketCategoryModel({
    this.status,
    this.message,
    this.data,
  });

  factory TicketCategoryModel.fromJson(Map<String, dynamic> json) {
    return TicketCategoryModel(
      status: json['status'],
      message: json['message'],
      data: json['data'] != null
          ? (json['data'] as List)
          .map((e) => TicketCategoryData.fromJson(e))
          .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'data': data?.map((e) => e.toJson()).toList(),
    };
  }
}

class TicketCategoryData {
  int? id;
  String? ticketCategory;
  String? createdAt;
  String? updatedAt;

  TicketCategoryData({
    this.id,
    this.ticketCategory,
    this.createdAt,
    this.updatedAt,
  });

  factory TicketCategoryData.fromJson(Map<String, dynamic> json) {
    return TicketCategoryData(
      id: json['id'],
      ticketCategory: json['ticket_category'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ticket_category': ticketCategory,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}