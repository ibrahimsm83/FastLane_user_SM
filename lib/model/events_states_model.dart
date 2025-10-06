class EventStats {
  String? totalRevenue;
  int? totalTicketsSold;
  int? totalTicketsAvailable;
  List<Tier>? tiers;

  EventStats({
    this.totalRevenue,
    this.totalTicketsSold,
    this.totalTicketsAvailable,
    this.tiers,
  });

  // 🟢 Empty constructor
  EventStats.empty() {
    totalRevenue = '';
    totalTicketsSold = 0;
    totalTicketsAvailable = 0;
    tiers = [];
  }

  factory EventStats.fromJson(Map<String, dynamic> json) {
    return EventStats(
      totalRevenue: json['total_revenue'],
      totalTicketsSold: json['total_tickets_sold'],
      totalTicketsAvailable: json['total_tickets_available'],
      tiers: (json['tiers'] as List?)
          ?.map((e) => Tier.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_revenue': totalRevenue,
      'total_tickets_sold': totalTicketsSold,
      'total_tickets_available': totalTicketsAvailable,
      'tiers': tiers?.map((e) => e.toJson()).toList(),
    };
  }
}

class Tier {
  String? tier;
  int? sold;
  int? available;

  Tier({
    this.tier,
    this.sold,
    this.available,
  });

  // 🟢 Empty constructor
  Tier.empty() {
    tier = '';
    sold = 0;
    available = 0;
  }

  factory Tier.fromJson(Map<String, dynamic> json) {
    return Tier(
      tier: json['tier'],
      sold: json['sold'],
      available: json['available'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tier': tier,
      'sold': sold,
      'available': available,
    };
  }
}
