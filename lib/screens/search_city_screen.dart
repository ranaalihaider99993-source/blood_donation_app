import 'package:flutter/material.dart';
import 'donor_detail_screen.dart';

class SearchCityScreen extends StatefulWidget {
  const SearchCityScreen({super.key});

  @override
  State<SearchCityScreen> createState() => _SearchCityScreenState();
}

class _SearchCityScreenState extends State<SearchCityScreen> {
  final TextEditingController _controller = TextEditingController();
  final Color darkRed = const Color(0xFF8B0000);

  // 🩸 Dummy Donor Data (later we’ll fetch from Firebase)
  final List<Map<String, String>> allDonors = [
    {"name": "Ali Khan", "blood": "A+", "city": "Lahore", "contact": "0300-1234567"},
    {"name": "Iqra Ahmed", "blood": "B+", "city": "Karachi", "contact": "0312-7654321"},
    {"name": "Sara Malik", "blood": "O-", "city": "Islamabad", "contact": "0331-9876543"},
    {"name": "Bilal Raza", "blood": "AB+", "city": "Multan", "contact": "0345-6789123"},
    {"name": "Hina Ali", "blood": "A-", "city": "Lahore", "contact": "0321-6543210"},
    {"name": "Zeeshan Malik", "blood": "B-", "city": "Karachi", "contact": "0311-2223344"},
  ];

  List<Map<String, String>> filteredDonors = [];

  void _searchDonors(String query) {
    setState(() {
      filteredDonors = allDonors
          .where((donor) =>
      donor["city"]!.toLowerCase() == query.trim().toLowerCase())
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: darkRed,
        centerTitle: true,
        title: const Text(
          "Search by City",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // 🔍 Search Field
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: "Enter city name",
                labelStyle: TextStyle(color: darkRed),
                prefixIcon: Icon(Icons.location_city, color: darkRed),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: darkRed, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSubmitted: _searchDonors,
            ),
            const SizedBox(height: 20),

            // 🔘 Search Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: darkRed,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => _searchDonors(_controller.text),
              child: const Text(
                "Search",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 25),

            // 📋 Results List
            Expanded(
              child: filteredDonors.isEmpty
                  ? const Center(
                child: Text(
                  "No donors found",
                  style: TextStyle(
                      color: Colors.grey,
                      fontSize: 18,
                      fontWeight: FontWeight.w500),
                ),
              )
                  : ListView.builder(
                itemCount: filteredDonors.length,
                itemBuilder: (context, index) {
                  final donor = filteredDonors[index];
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(
                        horizontal: 4, vertical: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: darkRed,
                        child: Text(
                          donor["blood"]!,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      title: Text(
                        donor["name"]!,
                        style: const TextStyle(
                          color: Color(0xFF8B0000),
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Text(
                        donor["city"]!,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                        color: Colors.grey,
                      ),
                      onTap: () {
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
            ),
          ],
        ),
      ),
    );
  }
}