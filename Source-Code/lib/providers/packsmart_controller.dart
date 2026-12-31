import 'package:flutter/foundation.dart';

import '../models/trip.dart';
import '../services/local_storage_service.dart';

class PackSmartController extends ChangeNotifier {
  PackSmartController({LocalStorageService? storage})
      : _storage = storage ?? LocalStorageService();

  final LocalStorageService _storage;
  List<Trip> _trips = [];

  List<Trip> get trips => List.unmodifiable(_trips);

  Future<void> load() async {
    _trips = await _storage.loadTrips();
    notifyListeners();
  }

  Future<void> addTrip(Trip trip) async {
    _trips = [..._trips, trip];
    await _storage.saveTrips(_trips);
    notifyListeners();
  }
}
