import 'package:flutter/material.dart';
import 'basic_calculator_screen.dart';
import 'percentage_calculator_screen.dart';
import 'age_calculator_screen.dart';
import 'unit_converter_screen.dart';
import 'currency_converter_screen.dart';


class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  Widget toolCard(
      BuildContext context, IconData icon, String title, String subtitle) {
    return Card(
      elevation: 8,
      shadowColor: Colors.black12,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: Colors.blue.shade100,
          child: Icon(
            icon,
            color: Colors.blue,
            size: 28,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 18,
          color: Colors.grey,
        ),
        onTap: () {
          if (title == "Basic Calculator") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const BasicCalculatorScreen(),
              ),
            );
          } else if (title == "Percentage Calculator") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const PercentageCalculatorScreen(),
              ),
            );
          }else if (title == "Age Calculator") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AgeCalculatorScreen(),
              ),
            );
          }else if (title == "Unit Converter") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const UnitConverterScreen(),
              ),
            );
          }else if (title == "Currency Converter") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CurrencyConverterScreen(),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("$title Coming Soon 🚀"),
              ),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🧮 Calculator Tools"),
        centerTitle: true,
      ),
      body: ListView(
          padding: const EdgeInsets.all(15),
          children: [

          const SizedBox(height: 10),

      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "🧮 Calculator Tools",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Choose the calculator you need.",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),

          ],
        ),
      ),

            const SizedBox(height: 20),

            toolCard(
              context,
              Icons.calculate,
              "Basic Calculator",
              "Normal calculations",
            ),

            toolCard(
              context,
              Icons.percent,
              "Percentage Calculator",
              "Calculate percentage easily",
            ),

            toolCard(
              context,
              Icons.cake,
              "Age Calculator",
              "Find your exact age",
            ),

            toolCard(
              context,
              Icons.straighten,
              "Unit Converter",
              "Convert length, weight & more",
            ),

            toolCard(
              context,
              Icons.currency_exchange,
              "Currency Converter",
              "Coming Soon",
            ),

          ],
      ),
    );
  }
}