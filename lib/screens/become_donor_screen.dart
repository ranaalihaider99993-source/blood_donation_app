import 'package:flutter/material.dart';

class BecomeDonorScreen extends StatefulWidget {
  const BecomeDonorScreen({super.key});

  @override
  State<BecomeDonorScreen> createState() => _BecomeDonorScreenState();
}

class _BecomeDonorScreenState extends State<BecomeDonorScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController lastDonationController = TextEditingController();
  String selectedBloodGroup = 'A+';
  static const Color darkRed = Color(0xFF8B0000);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: darkRed,
        centerTitle: true,
        title: const Text("Become a Donor",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Register as a Donor:",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkRed),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person, color: darkRed),
                  ),
                  validator: (v)=>v!.isEmpty?"Enter your name":null,
                ),
                const SizedBox(height: 15),

                DropdownButtonFormField<String>(
                  value: selectedBloodGroup,
                  decoration: const InputDecoration(
                    labelText: "Blood Group",
                    border: OutlineInputBorder(),
                  ),
                  items: ['A+','A-','B+','B-','O+','O-','AB+','AB-']
                      .map((g)=>DropdownMenuItem(value:g,child:Text(g))).toList(),
                  onChanged: (v)=>setState(()=>selectedBloodGroup=v!),
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: cityController,
                  decoration: const InputDecoration(
                    labelText: "City",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.location_city, color: darkRed),
                  ),
                  validator: (v)=>v!.isEmpty?"Enter city":null,
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    labelText: "Phone Number",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone, color: darkRed),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (v)=>v!.isEmpty?"Enter phone":null,
                ),
                const SizedBox(height: 15),

                TextFormField(
                  controller: lastDonationController,
                  decoration: const InputDecoration(
                    labelText: "Last Donation Date",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today, color: darkRed),
                  ),
                  validator: (v)=>v!.isEmpty?"Enter date":null,
                ),
                const SizedBox(height: 30),

                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: darkRed,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal:60,vertical:15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: (){
                      if(_formKey.currentState!.validate()){
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Donor Registered Successfully!"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    child: const Text("Register",style: TextStyle(fontSize:18,fontWeight:FontWeight.bold)),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}