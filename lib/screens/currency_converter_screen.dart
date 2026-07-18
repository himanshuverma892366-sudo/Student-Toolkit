import 'package:flutter/material.dart';

class CurrencyConverterScreen extends StatefulWidget {
  const CurrencyConverterScreen({super.key});

  @override
  State<CurrencyConverterScreen> createState() =>
      _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState
    extends State<CurrencyConverterScreen> {

  final TextEditingController amountController =
  TextEditingController();

  String fromCurrency = "INR";
  String toCurrency = "USD";

  String result = "";

  final List<String> currencies = [
    "INR",
    "USD",
    "EUR",
    "GBP",
    "JPY",
    "AED",
  ];

  final Map<String, double> rates = {
    "INR": 1,
    "USD": 83.5,
    "EUR": 91.0,
    "GBP": 106.0,
    "JPY": 0.56,
    "AED": 22.7,
  };

  void convertCurrency() {
    double amount =
        double.tryParse(amountController.text) ?? 0;

    double inr = amount * rates[fromCurrency]!;
    double answer = inr / rates[toCurrency]!;

    setState(() {
      result = answer.toStringAsFixed(2);
    });
  }

  void clearAll() {
    amountController.clear();

    setState(() {
      result = "";
      fromCurrency = "INR";
      toCurrency = "USD";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("💱 Currency Converter"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter Amount",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: fromCurrency,
              decoration: const InputDecoration(
                labelText: "From",
                border: OutlineInputBorder(),
              ),
              items: currencies.map((currency) {
                return DropdownMenuItem(
                  value: currency,
                  child: Text(currency),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  fromCurrency = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: toCurrency,
              decoration: const InputDecoration(
                labelText: "To",
                border: OutlineInputBorder(),
              ),
              items: currencies.map((currency) {
                return DropdownMenuItem(
                  value: currency,
                  child: Text(currency),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  toCurrency = value!;
                });
              },
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: convertCurrency,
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