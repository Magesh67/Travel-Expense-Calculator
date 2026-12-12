
import 'package:flutter/material.dart';
import '../models/trip_model.dart';

class ResultScreen extends StatelessWidget {
  final TripModel trip;

  const ResultScreen({
    super.key,
    required this.trip,
  });

  Widget _resultCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFE7F2EF),
            child: Icon(
              icon,
              color: const Color.fromARGB(255, 12, 12, 12),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text('Trip Summary'),
        backgroundColor: const Color.fromARGB(255, 82, 86, 90),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Center(
              child: Icon(
                Icons.check_circle,
                color: Color.fromARGB(255, 0, 0, 0),
                size: 65,
              ),
            ),

            const SizedBox(height: 12),

            const Center(
              child: Text(
                'Calculation Completed!',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color:Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Total expense
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 66, 68, 70),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [
                  const Text(
                    'Total Trip Expense',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    '₹${trip.totalCost.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Expense Breakdown',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            _resultCard(
              title: 'Distance Travelled',
              value: '${trip.distance.toStringAsFixed(2)} km',
              icon: Icons.route,
            ),

            _resultCard(
              title: 'Fuel Consumed',
              value: '${trip.fuelConsumed.toStringAsFixed(2)} L',
              icon: Icons.local_gas_station,
            ),

            _resultCard(
              title: 'Vehicle Mileage',
              value: '${trip.mileage.toStringAsFixed(2)} km/L',
              icon: Icons.speed,
            ),

            _resultCard(
              title: 'Fuel Price',
              value: '₹${trip.fuelPrice.toStringAsFixed(2)}/L',
              icon: Icons.currency_rupee,
            ),

            _resultCard(
              title: 'Fuel Expense',
              value: '₹${trip.fuelCost.toStringAsFixed(2)}',
              icon: Icons.local_gas_station,
            ),

            _resultCard(
              title: 'Other Expenses',
              value: '₹${trip.otherExpenses.toStringAsFixed(2)}',
              icon: Icons.account_balance_wallet,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.home),
                label: const Text('Back to Home'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
