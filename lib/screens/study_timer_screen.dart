import 'dart:async';
import 'package:flutter/material.dart';

class StudyTimerScreen extends StatefulWidget {
  const StudyTimerScreen({super.key});

  @override
  State<StudyTimerScreen> createState() => _StudyTimerScreenState();
}

class _StudyTimerScreenState extends State<StudyTimerScreen> {
int seconds = 1500;

Timer? timer;

bool isRunning = false;

void setTimerMinutes(int minutes) {
timer?.cancel();

setState(() {
seconds = minutes * 60;
isRunning = false;
});
}

void startTimer() {
if (isRunning) return;

setState(() {
isRunning = true;
});

timer = Timer.periodic(const Duration(seconds: 1), (timer) {
if (seconds > 0) {
setState(() {
seconds--;
});
} else {
timer.cancel();

setState(() {
isRunning = false;
});

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text("🎉 Time's Up!"),
),
);
}
});
}

void pauseTimer() {
timer?.cancel();

setState(() {
isRunning = false;
});
}

void resetTimer() {
timer?.cancel();

setState(() {
seconds = 1500;
isRunning = false;
});
}

String get timeText {
int minutes = seconds ~/ 60;
int sec = seconds % 60;

return "${minutes.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}";
}

@override
void dispose() {
timer?.cancel();
super.dispose();
}
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text("⏱ Study Timer"),
      centerTitle: true,
    ),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [

          // Beautiful Stopwatch Logo
          Container(
            height: 130,
            width: 130,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.deepPurple.shade50,
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withOpacity(0.2),
                  blurRadius: 20,
                  spreadRadius: 3,
                ),
              ],
            ),
            child: const Icon(
              Icons.timer_rounded,
              size: 70,
              color: Colors.deepPurple,
            ),
          ),

          const SizedBox(height: 35),

          // Timer Display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 25),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade50,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              children: [
                Text(
                  timeText,
                  style: const TextStyle(
                    fontSize: 55,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 55),

          // Start Pause Reset
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              FloatingActionButton(
                heroTag: "start",
                backgroundColor: Colors.green,
                onPressed: startTimer,
                child: const Icon(Icons.play_arrow),
              ),

              FloatingActionButton(
                heroTag: "pause",
                backgroundColor: Colors.orange,
                onPressed: pauseTimer,
                child: const Icon(Icons.pause),
              ),

              FloatingActionButton(
                heroTag: "reset",
                backgroundColor: Colors.red,
                onPressed: resetTimer,
                child: const Icon(Icons.refresh),
              ),

            ],
          ),

          const SizedBox(height: 60),

          const Text(
            "Quick Time",
            style: TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              ElevatedButton(
                onPressed: () => setTimerMinutes(25),
                child: const Text("25"),
              ),

              ElevatedButton(
                onPressed: () => setTimerMinutes(30),
                child: const Text("30"),
              ),

              ElevatedButton(
                onPressed: () => setTimerMinutes(45),
                child: const Text("45"),
              ),

              ElevatedButton(
                onPressed: () => setTimerMinutes(60),
                child: const Text("60"),
              ),

            ],
          ),

        ],
      ),
    ),
  );
}
}