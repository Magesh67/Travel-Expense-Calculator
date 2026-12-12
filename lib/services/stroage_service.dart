

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/trip_model.dart';

class StorageService {
  static const String _tripKey = 'last_saved_trip';

  // SAVE TRIP
  static Future<void> saveTrip(TripModel trip) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final data = jsonEncode(trip.toMap());

      final result = await prefs.setString(_tripKey, data);

      debugPrint('========== SAVE TEST ==========');
      debugPrint('Save successful: $result');
      debugPrint('Saved trip data: ${prefs.getString(_tripKey)}');
      debugPrint('===============================');

    } catch (e) {
      debugPrint('SAVE ERROR: $e');
      rethrow;
    }
  }

  // LOAD TRIP
  static Future<TripModel?> getSavedTrip() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      await prefs.reload();

      final data = prefs.getString(_tripKey);

      debugPrint('========== LOAD TEST ==========');
      debugPrint('Retrieved trip data: $data');
      debugPrint('===============================');

      if (data == null) {
        return null;
      }

      final decoded = jsonDecode(data);

      return TripModel.fromMap(
        Map<String, dynamic>.from(decoded),
      );

    } catch (e) {
      debugPrint('LOAD ERROR: $e');
      return null;
    }
  }

  // CLEAR TRIP
  static Future<void> clearTrip() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tripKey);
  }
}
