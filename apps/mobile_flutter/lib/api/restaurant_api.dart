import 'package:intl/intl.dart';
import '../models/restaurant.dart';
import 'api_client.dart';

/// Fetches nearby restaurants. The backend automatically gets lat/lng from user's location.
/// 
/// Optional parameters:
/// - [radius] - radius in meters (default: 2000)
/// - [date] - ISO date string, e.g. "2025-01-20" (default: today)
/// - [time] - ISO time string, e.g. "19:00" (default: current time)
Future<List<Restaurant>> fetchNearbyRestaurants({
  int? radius,
  String? date,
  String? time,
}) async {
  final queryParams = <String, String>{};
  
  if (radius != null) {
    queryParams['radius'] = radius.toString();
  }
  
  if (date != null) {
    queryParams['date'] = date;
  } else {
    // Default to today
    final now = DateTime.now();
    queryParams['date'] = DateFormat('yyyy-MM-dd').format(now);
  }
  
  if (time != null) {
    queryParams['time'] = time;
  } else {
    // Default to current time
    final now = DateTime.now();
    queryParams['time'] = DateFormat('HH:mm').format(now);
  }

  final res = await ApiClient.instance.get<List<dynamic>>(
    '/restaurants/nearby',
    queryParameters: queryParams.isEmpty ? null : queryParams,
  );

  final data = res.data ?? [];
  return data.map((e) => Restaurant.fromJson(e as Map<String, dynamic>)).toList();
}


