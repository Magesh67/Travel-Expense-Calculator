class TripModel {
  final double distance;
  final double fuelConsumed;
  final double fuelPrice;
  final double otherExpenses;
  final double mileage;
  final double fuelCost;
  final double totalCost;

  TripModel({
    required this.distance,
    required this.fuelConsumed,
    required this.fuelPrice,
    required this.otherExpenses,
    required this.mileage,
    required this.fuelCost,
    required this.totalCost,
  });

  Map<String, dynamic> toMap() {
    return {
      'distance': distance,
      'fuelConsumed': fuelConsumed,
      'fuelPrice': fuelPrice,
      'otherExpenses': otherExpenses,
      'mileage': mileage,
      'fuelCost': fuelCost,
      'totalCost': totalCost,
    };
  }

  factory TripModel.fromMap(Map<String, dynamic> map) {
    return TripModel(
      distance: (map['distance'] as num).toDouble(),
      fuelConsumed: (map['fuelConsumed'] as num).toDouble(),
      fuelPrice: (map['fuelPrice'] as num).toDouble(),
      otherExpenses: (map['otherExpenses'] as num).toDouble(),
      mileage: (map['mileage'] as num).toDouble(),
      fuelCost: (map['fuelCost'] as num).toDouble(),
      totalCost: (map['totalCost'] as num).toDouble(),
    );
  }

}
