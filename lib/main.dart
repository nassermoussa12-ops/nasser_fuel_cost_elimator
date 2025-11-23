import 'package:flutter/material.dart';

void main() {
  runApp(const FuelCostApp());
}

class FuelCostApp extends StatelessWidget {
  const FuelCostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fuel Cost Estimator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const FuelCostPage(),
    );
  }
}

class FuelCostPage extends StatefulWidget {
  const FuelCostPage({super.key});

  @override
  State<FuelCostPage> createState() => _FuelCostPageState();
}

class _FuelCostPageState extends State<FuelCostPage> {
  final TextEditingController _distanceController = TextEditingController();
  final TextEditingController _consumptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  double? result;

  void calculateCost() {
    final double? distance = double.tryParse(_distanceController.text);
    final double? consumption = double.tryParse(_consumptionController.text);
    final double? price = double.tryParse(_priceController.text);

    if (distance == null || consumption == null || price == null) {
      setState(() {
        result = null;
      });
      return;
    }

    final double litersUsed = distance / consumption;
    final double totalCost = litersUsed * price;

    setState(() {
      result = totalCost;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fuel Cost Estimator"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _distanceController,
              decoration: const InputDecoration(
                labelText: "Distance (km)",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _consumptionController,
              decoration: const InputDecoration(
                labelText: "Car consumption (km per liter)",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: "Fuel price per liter",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: calculateCost,
              child: const Text("Calculate"),
            ),
            const SizedBox(height: 20),
            if (result != null)
              Text(
                "Total Cost: ${result!.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}