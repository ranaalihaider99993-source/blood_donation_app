import 'package:flutter/material.dart';

class RequestBloodScreen extends StatefulWidget {
  const RequestBloodScreen({super.key});

  @override
  State<RequestBloodScreen> createState() => _RequestBloodScreenState();
}

class _RequestBloodScreenState extends State<RequestBloodScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  String selectedBloodGroup = 'A+';
  static const Color darkRed = Color(0xFF8B0000);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Request Blood",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: darkRed,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Fill in the details:",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkRed),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Patient Name",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person, color: darkRed),
                  ),
                  validator: (v) => v!.isEmpty ? "Please enter name" : null,
                ),
                const SizedBox(height: 15),

                DropdownButtonFormField<String>(
                  value: selectedBloodGroup,
                  decoration: const InputDecoration(
                    labelText: "Select Blood Group",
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
                  validator: (v)=>v!.isEmpty?"Please enter city":null,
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
                  validator: (v)=>v!.isEmpty?"Please enter phone":null,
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
                            content: Text("Blood Request Submitted!"),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    },
                    child: const Text("Submit Request",style: TextStyle(fontSize:18,fontWeight:FontWeight.bold)),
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