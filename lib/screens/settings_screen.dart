import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget buildTile(
      IconData icon,
      String title,
      Color color,
      VoidCallback onTap,
      ) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(
            icon,
            color: color,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            buildTile(
              Icons.dark_mode,
              "Dark Mode",
              Colors.indigo,
                  () {},
            ),

            buildTile(
              Icons.share,
              "Share App",
              Colors.green,
                  () {
                Share.share(
                  "📚 Student Toolkit\n\nA simple and useful app for students.\nDownload it soon from the Play Store!",
                );
              },
            ),

            buildTile(
              Icons.star_rate_rounded,
              "Rate App",
              Colors.orange,
                  () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "⭐ Rate App will be available after Play Store release.",
                    ),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),

            buildTile(
              Icons.info_outline,
              "About App",
              Colors.blue,
                  () {
                showAboutDialog(
                  context: context,
                  applicationName: "Student Toolkit",
                  applicationVersion: "1.0.0",
                  applicationLegalese: "© 2026 Himanshu Verma",
                );
              },
            ),

            buildTile(
              Icons.privacy_tip_outlined,
              "Privacy Policy",
              Colors.red,
                  () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Privacy Policy"),
                    content: const SingleChildScrollView(
                      child: Text(
                        "Student Toolkit does not collect or share your personal data.\n\n"
                            "All your calculations, tasks and study information remain on your device.\n\n"
                            "We respect your privacy.",
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      ),
                    ],
                  ),
                );
              },
            ),
            const Spacer(),

            const Text(
              "Student Toolkit",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Version 1.0.0",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}