import 'package:flutter/material.dart';
import 'screens/calculator_screen.dart';
import 'screens/cgpa_calculator_screen.dart';
import 'screens/todo_screen.dart';
import 'screens/study_timer_screen.dart';
import 'screens/timetable_screen.dart';
import 'screens/exam_countdown_screen.dart';
import 'widgets/animated_tool_card.dart';
import 'screens/settings_screen.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();

  runApp(const StudentToolkitApp());
}

class StudentToolkitApp extends StatelessWidget {
  const StudentToolkitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Toolkit',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  BannerAd? _bannerAd;
  bool _isBannerAdReady = false;

  @override
  void initState() {
    super.initState();

    _bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-2068032497687190/7910918218',
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          setState(() {
            _isBannerAdReady = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
        },
      ),
    );

    _bannerAd!.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  Widget buildButton(
      BuildContext context,
      String title,
      IconData icon,
      Color color,
      String subtitle,
      ) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),

      splashColor: Colors.white.withOpacity(0.3),
      highlightColor: Colors.white.withOpacity(0.1),
      hoverColor: Colors.white.withOpacity(0.05),

      onTap: () {
        if (title == "Calculator") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CalculatorScreen(),
            ),
          );
        } else if (title == "CGPA Calculator") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CgpaCalculatorScreen(),
            ),
          );
        } else if (title == "To-Do List") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TodoScreen(),
            ),
          );
        } else if (title == "Study Timer") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const StudyTimerScreen(),
            ),
          );
        } else if (title == "Time Table") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TimetableScreen(),
            ),
          );
        } else if (title == "Exam Countdown") {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ExamCountdownScreen(),
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: Colors.white,
                size: 45,
              ),
              const SizedBox(height: 15),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blue,
        title: const Text(
          "📚 Student Toolkit",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(
              Icons.settings,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [

          Column(
            children: [

              if (_isBannerAdReady)
                SizedBox(
                  width: _bannerAd!.size.width.toDouble(),
                  height: _bannerAd!.size.height.toDouble(),
                  child: AdWidget(ad: _bannerAd!),
                ),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Welcome Back 👋",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Everything you need for study.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

            ],
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1,

                children: [

                  buildButton(
                    context,
                    "Time Table",
                    Icons.calendar_today,
                    Colors.orange,
                    "Manage Classes",
                  ),

                  buildButton(
                    context,
                    "To-Do List",
                    Icons.check_circle,
                    Colors.green,
                    "Daily Tasks",
                  ),

                  buildButton(
                    context,
                    "CGPA Calculator",
                    Icons.school,
                    Colors.deepPurple,
                    "Calculate CGPA",
                  ),

                  buildButton(
                    context,
                    "Study Timer",
                    Icons.timer,
                    Colors.red,
                    "Stay Focused",
                  ),

                  buildButton(
                    context,
                    "Calculator",
                    Icons.calculate,
                    Colors.blue,
                    "All Calculators",
                  ),

                  buildButton(
                    context,
                    "Exam Countdown",
                    Icons.event,
                    Colors.teal,
                    "Exam Days Left",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
