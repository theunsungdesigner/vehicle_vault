import 'package:flutter/foundation.dart';

import '../models/vehicle.dart';
import '../utils/priority_algorithm.dart';

class VehicleProvider extends ChangeNotifier {
  VehicleProvider() {
    _vehicles = _seedInventory();
  }

  late final List<Vehicle> _vehicles;
  String _searchQuery = '';

  String get searchQuery => _searchQuery;

  void updateSearch(String query) {
    final String normalised = query.trim().toLowerCase();
    // Avoid rebuilding the list when the effective query hasn't changed.
    if (normalised == _searchQuery) return;
    _searchQuery = normalised;
    notifyListeners();
  }

  List<Vehicle> get sortedInventory {
    final List<Vehicle> sorted = [..._vehicles]
      ..sort(
        (a, b) => VehiclePriorityAlgorithm.score(b)
            .compareTo(VehiclePriorityAlgorithm.score(a)),
      );

    if (_searchQuery.isEmpty) return sorted;

    return sorted.where((Vehicle vehicle) {
      return vehicle.make.toLowerCase().contains(_searchQuery) ||
          vehicle.model.toLowerCase().contains(_searchQuery) ||
          vehicle.year.toString().contains(_searchQuery);
    }).toList();
  }

  List<Vehicle> _seedInventory() {
    final DateTime now = DateTime.now();
    return [
      Vehicle(
        id: '1',
        make: 'Toyota',
        model: 'Camry',
        year: 2022,
        price: 24500,
        color: 'Pearl White',
        mileage: 12400,
        isDemo: false,
        arrivedAt: now.subtract(const Duration(days: 5)),
        vin: '4T1BF1FK5CU123456',
      ),
      Vehicle(
        id: '2',
        make: 'Ford',
        model: 'F-150',
        year: 2021,
        price: 38900,
        color: 'Magnetic Gray',
        mileage: 28000,
        isDemo: true,
        arrivedAt: now.subtract(const Duration(days: 22)),
        vin: '1FTFW1E8XLKD98765',
      ),
      Vehicle(
        id: '3',
        make: 'Honda',
        model: 'Accord',
        year: 2023,
        price: 27800,
        color: 'Sonic Gray',
        mileage: 5200,
        isDemo: false,
        arrivedAt: now.subtract(const Duration(days: 35)),
        vin: '1HGCV1F35NA011223',
      ),
      Vehicle(
        id: '4',
        make: 'Chevrolet',
        model: 'Silverado',
        year: 2022,
        price: 42100,
        color: 'Rally Green',
        mileage: 19500,
        isDemo: true,
        arrivedAt: now.subtract(const Duration(days: 10)),
        vin: '1GCUDDED8MZ334455',
      ),
      Vehicle(
        id: '5',
        make: 'Tesla',
        model: 'Model 3',
        year: 2023,
        price: 41900,
        color: 'Midnight Silver',
        mileage: 3100,
        isDemo: false,
        arrivedAt: now.subtract(const Duration(days: 2)),
        vin: '5YJ3E1EA7PF667788',
      ),
      Vehicle(
        id: '6',
        make: 'BMW',
        model: '3 Series',
        year: 2021,
        price: 35600,
        color: 'Alpine White',
        mileage: 31200,
        isDemo: true,
        arrivedAt: now.subtract(const Duration(days: 40)),
        vin: 'WBA5A5C56FD520112',
      ),
      Vehicle(
        id: '7',
        make: 'Hyundai',
        model: 'Tucson',
        year: 2022,
        price: 28400,
        color: 'Phantom Black',
        mileage: 14800,
        isDemo: false,
        arrivedAt: now.subtract(const Duration(days: 18)),
        vin: '5NMJE3AE5NH223344',
      ),
      Vehicle(
        id: '8',
        make: 'Jeep',
        model: 'Wrangler',
        year: 2023,
        price: 49200,
        color: 'Hydro Blue',
        mileage: 8700,
        isDemo: false,
        arrivedAt: now.subtract(const Duration(days: 12)),
        vin: '1C4HJXDG4PW556677',
      ),
    ];
  }
}
