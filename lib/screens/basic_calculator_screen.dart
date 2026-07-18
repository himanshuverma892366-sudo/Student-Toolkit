import 'package:flutter/material.dart';

class BasicCalculatorScreen extends StatefulWidget {
  const BasicCalculatorScreen({super.key});

  @override
  State<BasicCalculatorScreen> createState() =>
      _BasicCalculatorScreenState();
}

class _BasicCalculatorScreenState extends State<BasicCalculatorScreen> {
  String display = "";
  String currentNumber = "";
  double firstNumber = 0;
  String operation = "";
  bool isNewNumber = false;
  void buttonPressed(String value) {
    setState(() {
      if (value == "AC") {
        display = "";
        currentNumber = "";
        firstNumber = 0;
        operation = "";
        isNewNumber = false;
      }

      else if (value == "+" ||
          value == "-" ||
          value == "×" ||
          value == "÷") {

        if (currentNumber.isNotEmpty) {
          firstNumber = double.parse(currentNumber);
          operation = value;
          display += value;
          currentNumber = "";
        }

      }

      else if (value == ".") {

        if (!currentNumber.contains(".")) {
          if (currentNumber.isEmpty) {
            currentNumber = "0.";
            display += "0.";
          } else {
            currentNumber += ".";
            display += ".";
          }
        }

      }

      else if (value == "⌫") {

        if (display.isNotEmpty) {
          display = display.substring(0, display.length - 1);

          if (currentNumber.isNotEmpty) {
            currentNumber =
                currentNumber.substring(0, currentNumber.length - 1);
          }
        }

      }

      else if (value == "=") {

        if (operation.isNotEmpty && currentNumber.isNotEmpty) {

          double secondNumber = double.parse(currentNumber);
          double result = 0;

          switch (operation) {
            case "+":
              result = firstNumber + secondNumber;
              break;

            case "-":
              result = firstNumber - secondNumber;
              break;

            case "×":
              result = firstNumber * secondNumber;
              break;

            case "÷":
              if (secondNumber != 0) {
                result = firstNumber / secondNumber;
              } else {
                display = "Error";
                return;
              }
              break;
          }

          display = result.toString();

          if (display.endsWith(".0")) {
            display = display.substring(0, display.length - 2);
          }

          currentNumber = display;
          operation = "";
        }

      }

      else {

        currentNumber += value;
        display += value;

      }
    });
  }
  Widget calcButton(String text) {
    Color buttonColor = Colors.white;
    Color textColor = Colors.black;

    if (text == "AC" || text == "⌫") {
      buttonColor = Colors.red;
      textColor = Colors.white;
    } else if (text == "+" ||
        text == "-" ||
        text == "×" ||
        text == "÷" ||
        text == "%") {
      buttonColor = Colors.orange;
      textColor = Colors.white;
    } else if (text == "=") {
      buttonColor = Colors.green;
      textColor = Colors.white;
    }
    return ElevatedButton(
      onPressed: () {
        buttonPressed(text);
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        padding: const EdgeInsets.all(22),
        shape: const CircleBorder(),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🧮 Basic Calculator"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 300,
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Text(
                display.isEmpty ? "0" : display,
                style: const TextStyle(
                  fontSize: 46,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: GridView.count(
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
                children: [
                  calcButton("AC"),
                  calcButton("⌫"),
                  calcButton("%"),
                  calcButton("÷"),

                  calcButton("7"),
                  calcButton("8"),
                  calcButton("9"),
                  calcButton("×"),

                  calcButton("4"),
                  calcButton("5"),
                  calcButton("6"),
                  calcButton("-"),

                  calcButton("1"),
                  calcButton("2"),
                  calcButton("3"),
                  calcButton("+"),

                  calcButton("0"),
                  calcButton("."),
                  calcButton("="),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}