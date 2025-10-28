import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newquizapp/routes.dart';


class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool dark = false;
  bool notifications = true;
  String language = 'English';

  @override
  Widget build(BuildContext context) {
    final gradient = LinearGradient(
      colors: [Colors.indigo.shade700, Colors.blueAccent],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: SafeArea(
          child: Column(
            children: [
              // 🔹 Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "Settings ⚙️",
                      style: GoogleFonts.poppins(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              // 🔹 Settings Content
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _buildSettingCard(
                        icon: Icons.dark_mode_rounded,
                        title: "Dark Mode",
                        subtitle: "Switch between light and dark theme",
                        trailing: Switch(
                          value: dark,
                          activeColor: Colors.indigo,
                          onChanged: (v) => setState(() => dark = v),
                        ),
                      ),
                      _buildSettingCard(
                        icon: Icons.notifications_active_rounded,
                        title: "Notifications",
                        subtitle: "Get reminders and updates",
                        trailing: Switch(
                          value: notifications,
                          activeColor: Colors.indigo,
                          onChanged: (v) => setState(() => notifications = v),
                        ),
                      ),
                      _buildSettingCard(
                        icon: Icons.language_rounded,
                        title: "Language",
                        subtitle: language,
                        onTap: _showLanguageDialog,
                      ),
                      const SizedBox(height: 10),
                      const Divider(thickness: 1.2),
                      const SizedBox(height: 10),
                      _buildSettingCard(
                        icon: Icons.logout_rounded,
                        title: "Logout",
                        subtitle: "Sign out from your account",
                        onTap: () {
                          Navigator.pushReplacementNamed(context, Routes.auth);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Custom Reusable Setting Card Widget
  Widget _buildSettingCard({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: Colors.indigo.shade100,
              child: Icon(icon, color: Colors.indigo, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                ],
              ),
            ),
            if (trailing != null)
              trailing
            else
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.grey,
                size: 18,
              ),
          ],
        ),
      ),
    );
  }

  // 🔹 Language Selection Dialog
  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Select Language"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: ["English", "Hindi", "Telugu", "Tamil"]
                .map(
                  (lang) => RadioListTile(
                    value: lang,
                    groupValue: language,
                    onChanged: (v) {
                      setState(() => language = v.toString());
                      Navigator.pop(context);
                    },
                    title: Text(lang),
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}
