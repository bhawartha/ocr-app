import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

import '../Form/form_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String result = '';
  File? image;
  ImagePicker imagePicker = ImagePicker();
  String companyName = '';
  String leaderName = '';
  String designation = '';

  String mobile = '';
  String email = '';
  String website = '';
  String address = '';




  Future<void> pickImageFromGallery() async {
    final XFile? pickedFile = await imagePicker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        image = File(pickedFile.path);
      });
    }
  }

  Future<void> pickImageFromCamera() async {
    final XFile? pickedFile = await imagePicker.pickImage(
      source: ImageSource.camera,
    );

    if (pickedFile != null) {
      setState(() {
        image = File(pickedFile.path);
      });
    }
  }

  Future<void> scanText() async {
    if (image == null) return;

    final inputImage = InputImage.fromFile(image!);

    final textRecognizer = TextRecognizer();

    final RecognizedText recognizedText =
    await textRecognizer.processImage(inputImage);

    setState(() {
      result = recognizedText.text;
    });

    extractBusinessCardData(result);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FormScreen(
          companyName: companyName,
          personName: leaderName,
          designation: designation,
          mobile: mobile,
          email: email,
          website: website,
        ),
      ),
    );

  }


  void extractBusinessCardData(String text) {

    String cleanedText = text.replaceAll(' ', '');

    final emailRegex =
    RegExp(r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}');

    final phoneRegex = RegExp(
      r'(\+91[\s-]?)?[6-9]\d{4}[\s-]?\d{5}',
    );

    final websiteRegex =
    RegExp(r'(www\.[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})');

    email = emailRegex.firstMatch(cleanedText)?.group(0) ?? '';

    mobile = phoneRegex.firstMatch(cleanedText)?.group(0) ?? '';

    print("Mobile: $mobile");
    print("OCR Text: $text");

    website = websiteRegex.firstMatch(cleanedText)?.group(0) ?? '';

    List<String> lines = text.split('\n');

    companyName = '';

    for (String line in lines) {

      String upper = line.toUpperCase();

      if (upper.contains('PVT') ||
          upper.contains('LTD') ||
          upper.contains('LLP') ||
          upper.contains('SERVICES') ||
          upper.contains('TECHNOLOGIES') ||
          upper.contains('SOFTWARE') ||
          upper.contains('SOLUTIONS')) {

        companyName = line.trim();
        break;
      }
    }
    if (companyName.isEmpty) {

      for (String line in lines) {

        if (!line.contains('@') &&
            !line.contains('www') &&
            !RegExp(r'\d').hasMatch(line) &&
            line.length > 10) {

          companyName = line.trim();
          break;
        }
      }
    }

    for (String line in lines) {

      if (line.toLowerCase().contains("director") ||
          line.toLowerCase().contains("manager") ||
          line.toLowerCase().contains("business head") ||
          line.toLowerCase().contains("ceo")) {
        designation = line;
      }
    }
    address = '';

    for (String line in lines) {

      if (line.contains("Road") ||
          line.contains("Street") ||
          line.contains("Thane") ||
          line.contains("Mumbai") ||
          line.contains("400")) {

        address += "$line\n";
      }
    }
    leaderName = '';

    for (String line in lines) {

      String lower = line.toLowerCase();

      if (!lower.contains('@') &&
          !lower.contains('www') &&
          !lower.contains('director') &&
          !lower.contains('manager') &&
          !lower.contains('business head') &&
          !RegExp(r'\d').hasMatch(line) &&
          line != companyName &&
          line.length > 5 &&
          line.length < 30) {

        leaderName = line.trim();
        break;
      }
    }

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('OCR App'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
    child: Column(
    children: [

    if (image != null)
    Image.file(
      image!,
      height: 250,
    ),

      const SizedBox(height: 20),

      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [

          CircleAvatar(
            radius: 30,
            child: IconButton(
              icon: const Icon(Icons.photo_library),
              onPressed: pickImageFromGallery,
            ),
          ),

          CircleAvatar(
            radius: 30,
            child: IconButton(
              icon: const Icon(Icons.camera_alt),
              onPressed: pickImageFromCamera,
            ),
          ),

          CircleAvatar(
            radius: 30,
            child: IconButton(
              icon: const Icon(Icons.document_scanner),
              onPressed: scanText,
            ),
          ),
          const SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FormScreen(
                    companyName: companyName,
                    personName: leaderName,
                    designation: designation,
                    mobile: mobile,
                    email: email,
                    website: website,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.person_add),
            label: const Text("Open Account Form"),
          ),

        ],
      ),

      const SizedBox(height: 20),

    Padding(
    padding: const EdgeInsets.all(16),
    child:Column(
      children: [

        // Image

        // Buttons

        Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  companyName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "$leaderName • $designation",
                ),

                const Divider(),

                Text("📞 Mobile : $mobile"),
                Text("📧 Email : $email"),
                Text("🌐 Website : $website"),
                const SizedBox(height: 10),



                const SizedBox(height: 10),



              ],
            ),
          ),
        ),

        // 👇 PASTE HERE
        ExpansionTile(
          title: const Text("View Full OCR Text"),
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(result),
            ),
          ],
        ),

      ],
    )
    ),
    ],
    ),
    ),

    );
  }
}
