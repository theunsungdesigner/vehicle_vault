class Vehicle {
  const Vehicle({
    required this.id,
    required this.make,
    required this.model,
    required this.year,
    required this.price,
    required this.color,
    required this.mileage,
    required this.isDemo,
    required this.arrivedAt,
    required this.vin,
  });

  final String id;
  final String make;
  final String model;
  final int year;
  final double price;
  final String color;
  final int mileage;

  // Demo units carry wear beyond their odometer reading, so the priority
  // algorithm applies an additional penalty to surface them sooner.
  final bool isDemo;

  final DateTime arrivedAt;
  final String vin;

  int get daysOnLot => DateTime.now().difference(arrivedAt).inDays;
  String get displayTitle => '$year $make $model';
}
