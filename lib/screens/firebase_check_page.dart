import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

class FirebaseCheckPage extends StatefulWidget {
  const FirebaseCheckPage({super.key});

  @override
  State<FirebaseCheckPage> createState() => _FirebaseCheckPageState();
}

class _FirebaseCheckPageState extends State<FirebaseCheckPage> {
  bool? isConnected;
  String? error;

  @override
  void initState() {
    super.initState();
    _checkFirebaseConnection();
  }

  Future<void> _checkFirebaseConnection() async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      setState(() {
        isConnected = true;
      });
    } catch (e) {
      setState(() {
        isConnected = false;
        error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Firebase Connection Test"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Center(
        child: isConnected == null
            ? const CircularProgressIndicator()
            : isConnected == true
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.cloud_done_rounded,
                color: Colors.green, size: 80),
            SizedBox(height: 20),
            Text(
              "✅ Firebase is Connected Successfully!",
              style: TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        )
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline,
                color: Colors.red, size: 80),
            const SizedBox(height: 20),
            const Text(
              "❌ Firebase Connection Failed!",
              style: TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(error ?? "Unknown error"),
          ],
        ),
      ),
    );
  }
}
