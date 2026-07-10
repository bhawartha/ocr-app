import 'package:flutter/material.dart';

class FormScreen extends StatefulWidget {
  final String companyName;
  final String personName;
  final String designation;
  final String mobile;
  final String email;
  final String website;

  const FormScreen({
    super.key,
    required this.companyName,
    required this.personName,
    required this.designation,
    required this.mobile,
    required this.email,
    required this.website,
  });


  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  late TextEditingController companyController;
  late TextEditingController nameController;
  late TextEditingController designationController;
  late TextEditingController mobileController;
  late TextEditingController emailController;
  late TextEditingController websiteController;

  bool isSaved = false;

  @override
  void initState() {
    super.initState();

    companyController =
        TextEditingController(text: widget.companyName);

    nameController =
        TextEditingController(text: widget.personName);

    designationController =
        TextEditingController(text: widget.designation);

    mobileController =
        TextEditingController(text: widget.mobile);

    emailController =
        TextEditingController(text: widget.email);

    websiteController =
        TextEditingController(text: widget.website);
  }

  @override
  void dispose() {
    companyController.dispose();
    nameController.dispose();
    designationController.dispose();
    mobileController.dispose();
    emailController.dispose();
    websiteController.dispose();
    super.dispose();
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    IconData? icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: icon != null ? Icon(icon) : null,
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Account Setup"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [

            buildTextField(
              label: "Company Name",
              controller: companyController,
              icon: Icons.business,
            ),

            buildTextField(
              label: "Person Name",
              controller: nameController,
              icon: Icons.person,
            ),

            buildTextField(
              label: "Designation",
              controller: designationController,
              icon: Icons.work,
            ),

            buildTextField(
              label: "Mobile Number",
              controller: mobileController,
              icon: Icons.phone,
            ),

            buildTextField(
              label: "Email",
              controller: emailController,
              icon: Icons.email,
            ),

            buildTextField(
              label: "Website",
              controller: websiteController,
              icon: Icons.language,
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    isSaved = true;
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Account Saved Successfully"),
                    ),
                  );
                },
                child: const Text("Save Account"),

              )

            ),
            const SizedBox(height: 20),

            if (isSaved)
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "Saved Information",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(),

                      Text("Company: ${companyController.text}"),
                      Text("Name: ${nameController.text}"),
                      Text("Designation: ${designationController.text}"),
                      Text("Mobile: ${mobileController.text}"),
                      Text("Email: ${emailController.text}"),
                      Text("Website: ${websiteController.text}"),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}