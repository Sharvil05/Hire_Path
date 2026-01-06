

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';

class EditProfilePagestud extends StatefulWidget {
  final Map<String, dynamic> studentData;

  const EditProfilePagestud({super.key, required this.studentData});

  @override
  State<EditProfilePagestud> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePagestud> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController mobileController;
  late TextEditingController collegeController;

  String? imagePath;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.studentData['name']);
    emailController = TextEditingController(text: widget.studentData['email']);
    mobileController = TextEditingController(text: widget.studentData['mobile']);
    collegeController = TextEditingController(text: widget.studentData['college']);
    imagePath = widget.studentData['profileImageUrl'];
  }

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        imagePath = image.path;
      });
    }
  }

  Future<void> saveProfile() async {
    try {
      await FirebaseFirestore.instance
          .collection('StudentInfo')
          .doc(widget.studentData['uid'])
          .update({
        'name': nameController.text,
        'email': emailController.text,
        'mobile': mobileController.text,
        'college': collegeController.text,
        'profileImageUrl': imagePath,
      });

      Navigator.pop(context, {
        'name': nameController.text,
        'email': emailController.text,
        'mobile': mobileController.text,
        'college': collegeController.text,
        'profileImageUrl': imagePath,
      });
    } catch (e) {
      print("Error saving profile: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: const Color(0xFF00695C),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: pickImage,
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.grey[300],
                backgroundImage: imagePath != null
                    ? (imagePath!.startsWith('http')
                        ? NetworkImage(imagePath!)
                        : FileImage(File(imagePath!)) as ImageProvider)
                    : const AssetImage("assets/profile.png"),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Full Name"),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: mobileController,
              decoration: const InputDecoration(labelText: "Mobile"),
            ),
            TextField(
              controller: collegeController,
              decoration: const InputDecoration(labelText: "College"),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: saveProfile,
              child: const Text("Save Changes"),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00695C)),
            ),
          ],
        ),
      ),
    );
  }
}
