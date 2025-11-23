import 'package:flutter/material.dart';
import 'donor_detail_screen.dart'; // 👈 import the new screen

class FindDonorScreen extends StatelessWidget {
  const FindDonorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color darkRed = Color(0xFF8B0000);

    // Dummy Donor Data (later hum Firebase se laayenge)
    final List<Map<String, String>> donors = [
      {"name": "Ali Khan", "blood": "A+", "city": "Lahore", "contact": "0300-1234567"},
      {"name": "Iqra Ahmed", "blood": "B+", "city": "Karachi", "contact": "0312-7654321"},
      {"name": "Sara Malik", "blood": "O-", "city": "Islamabad", "contact": "0331-9876543"},
      {"name": "Bilal Raza", "blood": "AB+", "city": "Multan", "contact": "0345-6789123"},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: darkRed,
        centerTitle: true,
        title: const Text(
          "Available Donors",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        itemCount: donors.length,
        itemBuilder: (context, index) {
          final donor = donors[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: darkRed,
                child: Text(
                  donor["blood"]!,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                donor["name"]!,
                style: const TextStyle(
                  color: darkRed,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
              onTap: () {
                // 👇 When clicked, go to detail page
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DonorDetailScreen(
                      name: donor["name"]!,
                      blood: donor["blood"]!,
                      city: donor["city"]!,
                      contact: donor["contact"]!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}