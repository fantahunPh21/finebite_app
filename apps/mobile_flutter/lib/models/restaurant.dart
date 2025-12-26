class Restaurant {
  final int restaurantId;
  final String name;
  final String description;
  final String city;
  final String address;
  final double latitude;
  final double longitude;
  final int discountSlotId;
  final String date;
  final String startTime;
  final String endTime;
  final int discountPercentage;
  final int maxBookings;
  final int currentBookings;
  final String? imageUrl;

  const Restaurant({
    required this.restaurantId,
    required this.name,
    required this.description,
    required this.city,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.discountSlotId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.discountPercentage,
    required this.maxBookings,
    required this.currentBookings,
    this.imageUrl,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      restaurantId: json['restaurantId'] as int,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      city: json['city'] as String? ?? '',
      address: json['address'] as String? ?? '',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      discountSlotId: json['discountSlotId'] as int,
      date: json['date'] as String,
      startTime: json['startTime'] as String,
      endTime: json['endTime'] as String,
      discountPercentage: json['discountPercentage'] as int,
      maxBookings: json['maxBookings'] as int,
      currentBookings: json['currentBookings'] as int,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  int get remainingTables => maxBookings - currentBookings;
}

