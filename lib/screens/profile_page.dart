import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_screen.dart';

class ProfilePage extends StatelessWidget {
  final String email;
  const ProfilePage({super.key, required this.email});

  // 🔹 Firebase logout
  void logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Profile Picture
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage:
                const AssetImage("assets/images/logo.png"), // Replace with user pic if available
                backgroundColor: Colors.grey[300],
              ),
            ),
            const SizedBox(height: 15),
            Text(
              user?.displayName ?? "User", // Firebase display name
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(user?.email ?? email, style: const TextStyle(color: Colors.grey)),

            const SizedBox(height: 25),

            // 🔹 Profile Info Section
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 3,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.email, color: Colors.blueAccent),
                    title: const Text("Email"),
                    subtitle: Text(user?.email ?? email),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.phone, color: Colors.green),
                    title: const Text("Phone"),
                    subtitle: const Text("+91 9876543210"), // Can later fetch from DB
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.location_on, color: Colors.redAccent),
                    title: const Text("Address"),
                    subtitle: const Text("Haryana, India"), // Can later fetch from DB
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 🔹 Quick Actions
            Column(
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.shopping_bag),
                  label: const Text("My Orders"),
                ),
                const SizedBox(height: 15),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.favorite),
                  label: const Text("Wishlist"),
                ),
                const SizedBox(height: 15),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[800],
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.edit),
                  label: const Text("Edit Profile"),
                ),
                const SizedBox(height: 25),
                // 🔹 Logout button
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () => logout(context),
                  icon: const Icon(Icons.logout),
                  label: const Text("Logout"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
