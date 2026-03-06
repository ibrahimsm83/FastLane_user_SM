import 'export_model.dart';
class Ticket {
  int? ticketId;
  String? tier;
  String? price;
  int? limit;
  int? remainingTickets;
  List<String>? perks;

  Ticket({
    this.ticketId,
    this.tier,
    this.price,
    this.limit,
    this.remainingTickets,
    this.perks,
  });

  Ticket.empty() {
    ticketId = 0;
    tier = '';
    price = '';
    limit = 0;
    remainingTickets = 0;
    perks = [];
  }

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      ticketId: json['ticket_id'],
      tier: json['tier'],
      price: json['price'],
      limit: json['limit'],
      remainingTickets: json['remaining_tickets'],
      perks: (json['perks'] as List?)?.map((e) => e.toString()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ticket_id': ticketId,
      'tier': tier,
      'price': price,
      'limit': limit,
      'remaining_tickets': remainingTickets,
      'perks': perks,
    };
  }
}