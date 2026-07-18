import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
final TextEditingController subjectController = TextEditingController();
final TextEditingController timeController = TextEditingController();

List<Map<String, String>> timetable = [];

@override
void initState() {
super.initState();
loadTimetable();
}

Future<void> saveTimetable() async {
final prefs = await SharedPreferences.getInstance();
await prefs.setString("timetable", jsonEncode(timetable));
}

Future<void> loadTimetable() async {
final prefs = await SharedPreferences.getInstance();

String? data = prefs.getString("timetable");

if (data != null) {
final List decoded = jsonDecode(data);

setState(() {
timetable = decoded
.map((item) => Map<String, String>.from(item))
.toList();
});
}
}

void addSubject() async {
if (subjectController.text.trim().isEmpty ||
timeController.text.trim().isEmpty) {
return;
}

setState(() {
timetable.add({
"subject": subjectController.text.trim(),
"time": timeController.text.trim(),
});

subjectController.clear();
timeController.clear();
});

await saveTimetable();
}

void deleteSubject(int index) async {
setState(() {
timetable.removeAt(index);
});

await saveTimetable();
}

void clearAll() async {
setState(() {
timetable.clear();
});

await saveTimetable();
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("📅 Time Table"),
centerTitle: true,
actions: [
IconButton(
icon: const Icon(Icons.delete_forever),
onPressed: clearAll,
)
],
),
body: Padding(
padding: const EdgeInsets.all(15),
child: Column(
children: [
TextField(
controller: subjectController,
decoration: InputDecoration(
labelText: "Subject",
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(12),
),
),
),

const SizedBox(height: 10),

TextField(
controller: timeController,
decoration: InputDecoration(
labelText: "Time (Example: 9:00 AM)",
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(12),
),
),
),

const SizedBox(height: 15),

SizedBox(
width: double.infinity,
child: ElevatedButton(
onPressed: addSubject,
child: const Text(
"Add Subject",
style: TextStyle(fontSize: 18),
),
),
),

const SizedBox(height: 20),

Expanded(
child: ListView.builder(
itemCount: timetable.length,
itemBuilder: (context, index) {
return Card(
child: ListTile(
leading: const Icon(Icons.book, color: Colors.blue),
title: Text(timetable[index]["subject"]!),
subtitle: Text(timetable[index]["time"]!),
trailing: IconButton(
icon: const Icon(Icons.delete, color: Colors.red),
onPressed: () {
deleteSubject(index);
},
),
),
);
},
),
),
],
),
),
);
}
}
