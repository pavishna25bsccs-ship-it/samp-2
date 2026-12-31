import 'package:flutter/foundation.dart';

import '../models/packing_template.dart';
import '../models/trip.dart';
import '../services/local_storage_service.dart';
import '../utils/default_templates.dart';

class PackSmartController extends ChangeNotifier {
  PackSmartController({LocalStorageService? storage})
      : _storage = storage ?? LocalStorageService();

  final LocalStorageService _storage;
  List<Trip> _trips = [];
  List<PackingTemplate> _templates = DefaultTemplates.all();
  bool _isLoaded = false;

  List<Trip> get trips => List.unmodifiable(_trips);
  List<PackingTemplate> get templates => List.unmodifiable(_templates);
  bool get isLoaded => _isLoaded;

  Future<void> load() async {
    _trips = await _storage.loadTrips();
    _templates = await _storage.loadTemplates();
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> addTrip(Trip trip) async {
    _trips = [..._trips, trip];
    await _storage.saveTrips(_trips);
    notifyListeners();
  }

  Future<void> updateTrip(Trip updated) async {
    _trips = _trips.map((t) => t.id == updated.id ? updated : t).toList();
    await _storage.saveTrips(_trips);
    notifyListeners();
  }

  Future<void> deleteTrip(String tripId) async {
    _trips = _trips.where((t) => t.id != tripId).toList();
    await _storage.saveTrips(_trips);
    notifyListeners();
  }

  Future<void> saveTemplate(PackingTemplate template) async {
    final exists = _templates.any((t) => t.id == template.id);
    _templates = exists
        ? _templates.map((t) => t.id == template.id ? template : t).toList()
        : [..._templates, template];
    await _storage.saveTemplates(_templates);
    notifyListeners();
  }

  Future<void> deleteTemplate(String templateId) async {
    _templates = _templates.where((t) => t.id != templateId).toList();
    await _storage.saveTemplates(_templates);
    notifyListeners();
  }
}
