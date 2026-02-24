import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Body Weight on Planets',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: const WeightCalculator(),
    );
  }
}

class WeightCalculator extends StatefulWidget {
  const WeightCalculator({super.key});

  @override
  State<WeightCalculator> createState() => _WeightCalculatorState();
}

class _WeightCalculatorState extends State<WeightCalculator> {
  final TextEditingController weightController = TextEditingController();
  String selectedPlanet = 'Earth';
  double result = 0;

  final Map<String, double> gravity = {
    'Mercury': 0.38,
    'Venus': 0.91,
    'Earth': 1.0,
    'Mars': 0.38,
    'Jupiter': 2.34,
    'Saturn': 1.06,
    'Uranus': 0.92,
    'Neptune': 1.19,
  };

  void calculateWeight() {
    double earthWeight = double.tryParse(weightController.text) ?? 0;
    setState(() {
      result = earthWeight * gravity[selectedPlanet]!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weight on Planets 🌍🪐'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter your weight on Earth (kg)',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'e.g. 60',
              ),
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: selectedPlanet,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Select Planet',
              ),
              items: gravity.keys.map((planet) {
                return DropdownMenuItem(
                  value: planet,
                  child: Text(planet),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedPlanet = value!;
                });
              },
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: calculateWeight,
                child: const Text('Calculate'),
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                'Your weight on $selectedPlanet is\n${result.toStringAsFixed(2)} kg',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}