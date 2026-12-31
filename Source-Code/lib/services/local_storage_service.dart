import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants.dart';
import '../models/packing_template.dart';
import '../models/trip.dart';
import '../utils/default_templates.dart';

class LocalStorageService {
  Future<List<Trip>> loadTrips() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageTripsKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => Trip.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveTrips(List<Trip> trips) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(trips.map((e) => e.toJson()).toList());
    await prefs.setString(AppConstants.storageTripsKey, encoded);
  }

  Future<List<PackingTemplate>> loadTemplates() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageTemplatesKey);
    if (raw == null || raw.isEmpty) return DefaultTemplates.all();
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      final templates = decoded
          .map((e) => PackingTemplate.fromJson(e as Map<String, dynamic>))
          .toList();
      return templates.isEmpty ? DefaultTemplates.all() : templates;
    } catch (_) {
      return DefaultTemplates.all();
    }
  }

  Future<void> saveTemplates(List<PackingTemplate> templates) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(templates.map((e) => e.toJson()).toList());
    await prefs.setString(AppConstants.storageTemplatesKey, encoded);
  }
}
