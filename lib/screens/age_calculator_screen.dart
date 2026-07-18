import 'package:flutter/material.dart';

class AgeCalculatorScreen extends StatefulWidget {
  const AgeCalculatorScreen({super.key});

  @override
  State<AgeCalculatorScreen> createState() => _AgeCalculatorScreenState();
}

class _AgeCalculatorScreenState extends State<AgeCalculatorScreen> {
  DateTime? selectedDate;
  String result = "";

  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;

        DateTime today = DateTime.now();

        int years = today.year - picked.year;
        int months = today.month - picked.month;
        int days = today.day - picked.day;

        if (days < 0) {
          months--;
          days += 30;
        }

        if (months < 0) {
          years--;
          months += 12;
        }

        result = "$years Years  $months Months  $days Days";
      });
    }
  }

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("🎂 Age Calculator"),
centerTitle: true,
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Column(
children: [

Container(
width: double.infinity,
padding: const EdgeInsets.all(20),
decoration: BoxDecoration(
color: Colors.deepPurple,
borderRadius: BorderRadius.circular(20),
),
child: const Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [

Text(
"🎂 Age Calculator",
style: TextStyle(
color: Colors.white,
fontSize: 24,
fontWeight: FontWeight.bold,
),
),

SizedBox(height: 8),

Text(
"Find your exact age instantly.",
style: TextStyle(
color: Colors.white70,
fontSize: 16,
),
),

],
),
),

const SizedBox(height: 30),

SizedBox(
width: double.infinity,
height: 55,
child: ElevatedButton.icon(
onPressed: pickDate,
icon: const Icon(Icons.cake),
label: const Text(
"Select Date of Birth",
style: TextStyle(fontSize: 18),
),
),
),

const SizedBox(height: 25),

if (selectedDate != null)
Card(
elevation: 5,
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(18),
),
child: Padding(
padding: const EdgeInsets.all(20),
child: Column(
children: [

const Icon(
Icons.calendar_month,
size: 45,
color: Colors.deepPurple,
),

const SizedBox(height: 15),

Text(
"DOB: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
style: const TextStyle(
fontSize: 20,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 20),

Text(
result,
textAlign: TextAlign.center,
style: const TextStyle(
fontSize: 28,
fontWeight: FontWeight.bold,
color: Colors.green,
),
),

],
),
),
),
],
),
),
);
}
}