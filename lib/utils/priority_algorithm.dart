import '../models/vehicle.dart';

enum UrgencyLevel { normal, warning, critical }

// Sell-priority score: daysOnLot + (isDemo ? demoPenaltyDays : 0)
//
// The demo penalty accounts for depreciation risk that isn't reflected in
// the odometer alone — demo units get treated as if they arrived earlier
// so they surface ahead of same-age stock vehicles.
//
// Score thresholds:  0–13 → normal  |  14–29 → warning  |  30+ → critical
class VehiclePriorityAlgorithm {
  VehiclePriorityAlgorithm._();

  // Exposed as public constants so UI layers never hardcode these values.
  static const int demoPenaltyDays = 15;
  static const int warningThreshold = 14;
  static const int criticalThreshold = 30;

  static double score(Vehicle vehicle) {
    final int effectiveDays =
        vehicle.daysOnLot + (vehicle.isDemo ? demoPenaltyDays : 0);
    return effectiveDays.toDouble();
  }

  static UrgencyLevel urgencyLevel(Vehicle vehicle) {
    final double s = score(vehicle);
    if (s >= criticalThreshold) return UrgencyLevel.critical;
    if (s >= warningThreshold) return UrgencyLevel.warning;
    return UrgencyLevel.normal;
  }
}
