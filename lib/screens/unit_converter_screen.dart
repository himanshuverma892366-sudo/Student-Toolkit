import 'package:flutter/material.dart';

class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen> {
  final TextEditingController inputController = TextEditingController();

  String selectedConversion = "Meter to Kilometer";
  String result = "";

  final List<String> conversions = [
    "Meter to Kilometer",
    "Kilometer to Meter",
    "Meter to Centimeter",
    "Centimeter to Meter",
    "Kilogram to Gram",
    "Gram to Kilogram",
  ];

  void convertUnit() {
    double value = double.tryParse(inputController.text) ?? 0;
    double answer = 0;

    switch (selectedConversion) {
      case "Meter to Kilometer":
        answer = value / 1000;
        break;

      case "Kilometer to Meter":
        answer = value * 1000;
        break;

      case "Meter to Centimeter":
        answer = value * 100;
        break;

      case "Centimeter to Meter":
        answer = value / 100;
        break;

      case "Kilogram to Gram":
        answer = value * 1000;
        break;

      case "Gram to Kilogram":
        answer = value / 1000;
        break;
    }

    setState(() {
      result = answer.toString();

      if (result.endsWith(".0")) {
        result = result.substring(0, result.length - 2);
      }
    });
  }

  void clearAll() {
    inputController.clear();

    setState(() {
      result = "";
      selectedConversion = "Meter to Kilometer";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("📏 Unit Converter"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: inputController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Value",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: selectedConversion,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: conversions.map((item) {
                return DropdownMenuItem(
                  value: item,
                  child: Text(item),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedConversion = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: convertUnit,
                child: const Text(
                  "Convert",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: clearAll,
                child: const Text(
                  "Clear",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Result: $result",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}