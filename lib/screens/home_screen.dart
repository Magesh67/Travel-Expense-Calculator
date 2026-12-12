

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/trip_model.dart';
import 'package:travel_expense_tracker/services/stroage_service.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();

  final _distanceController = TextEditingController();
  final _fuelController = TextEditingController();
  final _fuelPriceController = TextEditingController();
  final _otherExpenseController = TextEditingController();

  Future<TripModel?>? _lastTripFuture;

  @override
  void initState() {
    super.initState();
    _lastTripFuture = StorageService.getSavedTrip();
  }

  @override
  void dispose() {
    _distanceController.dispose();
    _fuelController.dispose();
    _fuelPriceController.dispose();
    _otherExpenseController.dispose();
    super.dispose();
  }

  // Reusable input field
  Widget _buildField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool allowZero = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.allow(
              RegExp(r'[0-9.]'),
            ),
          ],
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter $label';
            }

            final number = double.tryParse(value.trim());

            if (number == null || !number.isFinite) {
              return 'Please enter a valid number';
            }

            if (number < 0 || (!allowZero && number == 0)) {
              return allowZero
                  ? 'Value cannot be negative'
                  : 'Value must be greater than zero';
            }

            return null;
          },
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon),
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            errorMaxLines: 2,
          ),
        ),
      ],
    );
  }

  // Reset input fields with confirmation
  Future<void> _resetForm() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Form?'),
        content: const Text(
          'Are you sure you want to clear all entered details?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      _formKey.currentState!.reset();

      _distanceController.clear();
      _fuelController.clear();
      _fuelPriceController.clear();
      _otherExpenseController.clear();
    }
  }

  // Calculate travel expenses
  Future<void> _calculateTrip() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final distance =
        double.parse(_distanceController.text.trim());

    final fuel =
        double.parse(_fuelController.text.trim());

    final fuelPrice =
        double.parse(_fuelPriceController.text.trim());

    final otherExpenses =
        double.parse(_otherExpenseController.text.trim());

    final mileage = distance / fuel;

    final fuelCost = fuel * fuelPrice;

    final totalCost = fuelCost + otherExpenses;

    final trip = TripModel(
      distance: distance,
      fuelConsumed: fuel,
      fuelPrice: fuelPrice,
      otherExpenses: otherExpenses,
      mileage: mileage,
      fuelCost: fuelCost,
      totalCost: totalCost,
    );

    // Save trip locally
    await StorageService.saveTrip(trip);

    if (!mounted) return;

    setState(() {
      _lastTripFuture = Future<TripModel?>.value(trip);
    });

    // Navigate to result screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(trip: trip),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(15),
            bottomRight: Radius.circular(15)
          )
        ),
        title: const Text(
          'Travel Expense',
          style: TextStyle(fontSize:20 ,fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 115, 117, 117),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Container(
        
        decoration: BoxDecoration(
          gradient: LinearGradient(colors:[ const Color.fromARGB(255, 218, 226, 228),const Color.fromARGB(255, 180, 182, 184)]
          ,begin: Alignment.topLeft,
          end: Alignment.topRight)
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
        
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        
              // Header
              const Text(
                'Plan Your Journey',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 83, 85, 87),
                ),
              ),
        
              const SizedBox(height: 6),
        
              Text(
                'Calculate your mileage and trip expenses easily.',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
              ),
        
              const SizedBox(height: 25),
        
              // Input form
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
        
                child: Form(
                  key: _formKey,
        
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
        
                      const Text(
                        'Trip Details',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
        
                      const SizedBox(height: 22),
        
                      _buildField(
                        label: 'Distance Travelled (km)',
                        hint: 'Example: 150',
                        icon: Icons.route,
                        controller: _distanceController,
                      ),
        
                      const SizedBox(height: 20),
        
                      _buildField(
                        label: 'Fuel Consumed (litres)',
                        hint: 'Example: 5',
                        icon: Icons.local_gas_station,
                        controller: _fuelController,
                      ),
        
                      const SizedBox(height: 20),
        
                      _buildField(
                        label: 'Fuel Price (per litre)',
                        hint: 'Example: 103',
                        icon: Icons.currency_rupee,
                        controller: _fuelPriceController,
                        allowZero: true,
                      ),
        
                      const SizedBox(height: 20),
        
                      _buildField(
                        label: 'Other Expenses (₹)',
                        hint: 'Example: 200',
                        icon: Icons.account_balance_wallet,
                        controller: _otherExpenseController,
                        allowZero: true,
                      ),
        
                      const SizedBox(height: 28),
        
                      // Calculate button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton.icon(
                          onPressed: _calculateTrip,
                          icon: const Icon(Icons.calculate),
                          label: const Text(
                            'Calculate Expenses',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 7, 7, 7),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
        
                      const SizedBox(height: 10),
        
                      // Reset button
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: OutlinedButton.icon(
                          onPressed: _resetForm,
                          icon: const Icon(Icons.refresh,color: Color.fromARGB(255, 82, 82, 82),),
                          label: const Text('Reset Details',style: TextStyle(color:Color.fromARGB(255, 80, 79, 79)),),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        
              const SizedBox(height: 24),
        
              // Previously saved trip
              const Text(
                'Last Saved Trip',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
        
              const SizedBox(height: 12),
        
              
FutureBuilder<TripModel?>(
  future: _lastTripFuture,
  builder: (context, snapshot) {

    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (snapshot.hasError) {
      return const Text('Unable to load saved trip.');
    }

    final trip = snapshot.data;

    if (trip == null) {
      return const Text(
        'No saved trips yet.',
        style: TextStyle(color: Colors.grey),
      );
    }

    return Card(
      child: ListTile(
        leading: const Icon(
          Icons.history,
          color: Color(0xFF176B58),
        ),
        title: Text(
          '${trip.distance.toStringAsFixed(1)} km journey',
        ),
        subtitle: Text(
          'Mileage: ${trip.mileage.toStringAsFixed(2)} km/L\n'
          'Total: ₹${trip.totalCost.toStringAsFixed(2)}',
        ),
        isThreeLine: true,
        trailing: const Icon(
          Icons.check_circle,
          color: Colors.green,
        ),
      ),
    );
  },
)

            ],
          ),
        ),
      ),
    );
  }
}
