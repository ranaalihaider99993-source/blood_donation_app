import 'package:flutter/material.dart';
import 'find_donor_screen.dart';
import 'request_blood_screen.dart';
import 'become_donor_screen.dart';
import 'search_city_screen.dart';
import 'profile_screen.dart'; // ✅ Profile screen import

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 🎨 Define one dark red color for reuse
    const Color darkRed = Color(0xFF8B0000);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkRed,
        centerTitle: true,
        title: const Text(
          "BloodWave Home",
          style: TextStyle(
            color: Colors.white, // 👈 AppBar title white
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white, // background color white for contrast
        padding: const EdgeInsets.all(20.0),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Welcome to BloodWave App!",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF8B0000), // dark red text
              ),
            ),
            const SizedBox(height: 40),

            // 🩸 Find Donors Button
            ElevatedButton.icon(
              icon: const Icon(Icons.people),
              label: const Text("Find Donors"),
              style: ElevatedButton.styleFrom(
                backgroundColor: darkRed,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FindDonorScreen()),
                );
              },
            ),
            const SizedBox(height: 20),

            // ❤️ Request Blood Button
            ElevatedButton.icon(
              icon: const Icon(Icons.bloodtype),
              label: const Text("Request Blood"),
              style: ElevatedButton.styleFrom(
                backgroundColor: darkRed,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RequestBloodScreen()),
                );
              },
            ),
            const SizedBox(height: 20),

            // 👤 Become Donor Button
            ElevatedButton.icon(
              icon: const Icon(Icons.volunteer_activism),
              label: const Text("Become a Donor"),
              style: ElevatedButton.styleFrom(
                backgroundColor: darkRed,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BecomeDonorScreen()),
                );
              },
            ),
            const SizedBox(height: 20),

            // 📍 Search by City Button
            ElevatedButton.icon(
              icon: const Icon(Icons.location_city),
              label: const Text("Search by City"),
              style: ElevatedButton.styleFrom(
                backgroundColor: darkRed,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchCityScreen()),
                );
              },
            ),
            const SizedBox(height: 20),

            // 👩‍💻 My Profile Button
            ElevatedButton.icon(
              icon: const Icon(Icons.person),
              label: const Text("My Profile"),
              style: ElevatedButton.styleFrom(
                backgroundColor: darkRed,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}