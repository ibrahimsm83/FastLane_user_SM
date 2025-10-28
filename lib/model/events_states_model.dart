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

  EventStats.empty() {
    totalRevenue = '0';
    totalTicketsSold = 0;
    totalTicketsAvailable = 0;
    tiers = [];
  }

  factory EventStats.fromJson(Map<String, dynamic> json) {
    return EventStats(
      totalRevenue: json['total_revenue']?.toString() ?? '0',
      totalTicketsSold: _toInt(json['total_tickets_sold']),
      totalTicketsAvailable: _toInt(json['total_tickets_available']),
      tiers: (json['tiers'] as List?)
          ?.map((e) => Tier.fromJson(Map<String, dynamic>.from(e)))
          .toList() ??
          [],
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

  static int _toInt(dynamic val) {
    if (val == null) return 0;
    if (val is int) return val;
    if (val is String) return int.tryParse(val) ?? 0;
    if (val is double) return val.toInt();
    return 0;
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

  Tier.empty() {
    tier = '';
    sold = 0;
    available = 0;
  }

  factory Tier.fromJson(Map<String, dynamic> json) {
    return Tier(
      tier: json['tier']?.toString() ?? '',
      sold: EventStats._toInt(json['sold']),
      available: EventStats._toInt(json['available']),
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
