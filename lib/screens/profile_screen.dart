import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = "";
  String email = "";
  String phone = "";
  String city = "";
  String gender = "";

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('name') ?? '';
      email = prefs.getString('email') ?? '';
      phone = prefs.getString('phone') ?? '';
      city = prefs.getString('city') ?? '';
      gender = prefs.getString('gender') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color darkRed = Color(0xFF8B0000);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkRed,
        title: const Text(
          "My Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,

      // 👇 Wrap entire content inside SingleChildScrollView
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // 👤 Profile Icon
              const CircleAvatar(
                radius: 45,
                backgroundColor: darkRed,
                child: Icon(Icons.person, color: Colors.white, size: 60),
              ),
              const SizedBox(height: 20),

              // 🩸 User Info Cards
              infoCard("Full Name", name, darkRed),
              infoCard("Email", email, darkRed),
              infoCard("Phone", phone, darkRed),
              infoCard("City", city, darkRed),
              infoCard("Gender", gender, darkRed),

              const SizedBox(height: 30),

              // 🚪 Logout Button
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkRed,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 30, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.logout),
                label: const Text(
                  "Logout",
                  style:
                  TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                onPressed: () async {
                  SharedPreferences prefs =
                  await SharedPreferences.getInstance();
                  await prefs.clear();

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const LoginScreen()),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // 🧾 Small Widget for displaying user info cards
  Widget infoCard(String title, String value, Color color) {
    return Card(
      elevation: 3,
      shadowColor: color.withOpacity(0.4),
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape:
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: const Color(0xFFFCEFF0), // Light soft pinkish-white background
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          value.isNotEmpty ? value : "Not Available",
          style: const TextStyle(fontSize: 16, color: Colors.black87),
        ),
        leading: const Icon(Icons.circle, color: Colors.red, size: 10),
      ),
    );
  }
}