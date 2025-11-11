import 'package:flutter/material.dart';
import 'firebase_check_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkMode = false; // for theme toggle

  void _toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isDarkMode
              ? "Switched to Dark Mode 🌙"
              : "Switched to Light Mode ☀️",
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirm Logout"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          TextButton(
            child: const Text("Logout"),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Logged out successfully ✅")),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey[900] : Colors.white,
      appBar: AppBar(
        title: const Text("Settings ⚙️"),
        centerTitle: true,
        elevation: 4,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purpleAccent, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const SizedBox(height: 10),
          Center(
            child: Icon(
              Icons.settings,
              size: 90,
              color: isDarkMode ? Colors.white70 : Colors.orangeAccent,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              "Settings Page",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
          ),
          const SizedBox(height: 30),

          // 👤 Profile Information Card
          Card(
            color: isDarkMode ? Colors.grey[850] : Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: const Text("John Doe"),
              subtitle: const Text("john.doe@example.com"),
              trailing: const Icon(Icons.edit, color: Colors.grey),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Profile edit coming soon!")),
                );
              },
            ),
          ),
          const SizedBox(height: 10),

          // 🔹 Firebase Connection Check
          Card(
            color: isDarkMode ? Colors.grey[850] : Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: const Icon(Icons.security, color: Colors.blueAccent),
              title: const Text("Check Firebase Connection"),
              subtitle: const Text(
                  "Test if Firebase is properly connected to the app"),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const FirebaseCheckPage()),
                );
              },
            ),
          ),
          const SizedBox(height: 10),

          // 🌗 Theme Toggle
          Card(
            color: isDarkMode ? Colors.grey[850] : Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: SwitchListTile(
              secondary:
              const Icon(Icons.brightness_6, color: Colors.deepPurple),
              title: const Text("Dark Mode"),
              subtitle: Text(isDarkMode
                  ? "Dark theme enabled"
                  : "Light theme enabled"),
              value: isDarkMode,
              onChanged: (value) => _toggleTheme(),
            ),
          ),
          const SizedBox(height: 10),

          // 🔹 App Version Info
          Card(
            color: isDarkMode ? Colors.grey[850] : Colors.white,
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: const ListTile(
              leading: Icon(Icons.info_outline,
                  color: Colors.deepPurpleAccent),
              title: Text("App Version"),
              subtitle: Text("1.0.0"),
            ),
          ),
          const SizedBox(height: 20),

          // 🚪 Logout Button
          Center(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              ),
              onPressed: _logout,
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text(
                "Logout",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
