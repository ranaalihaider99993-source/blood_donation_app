import 'package:flutter/material.dart';

class DonorDetailScreen extends StatelessWidget {
  final String name;
  final String blood;
  final String city;
  final String contact;

  const DonorDetailScreen({
    super.key,
    required this.name,
    required this.blood,
    required this.city,
    required this.contact,
  });

  @override
  Widget build(BuildContext context) {
    const Color darkRed = Color(0xFF8B0000);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: darkRed,
        title: const Text(
          "Donor Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),

            // 🩸 Blood Group in Center
            CircleAvatar(
              radius: 55,
              backgroundColor: darkRed,
              child: Text(
                blood,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
              ),
            ),

            const SizedBox(height: 40),

            // 👤 Short Details (Compact Info)
            _infoRow("Name", name),
            _dividerLine(),
            _infoRow("City", city),
            _dividerLine(),
            _infoRow("Contact", contact),
            const SizedBox(height: 50),

            // 📞 Contact Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: darkRed,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Calling donor..."),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              icon: const Icon(Icons.phone),
              label: const Text(
                "Contact Donor",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Compact info rows
  Widget _infoRow(String title, String value) {
    const Color darkRed = Color(0xFF8B0000);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "$title:",
          style: const TextStyle(
            fontSize: 18,
            color: darkRed,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  // 🔹 Yellow Divider Line
  Widget _dividerLine() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      height: 2,
      width: double.infinity,
      color: Colors.amber, // 👈 Yellow line
    );
  }
}