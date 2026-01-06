import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:preplink/models/StudentModel.dart';

class EditProfilePage extends StatefulWidget {
  final String currentName;
  final String currentCollege;
  final String? currentPhotoPath;

  EditProfilePage({
    required this.currentName,
    required this.currentCollege,
    this.currentPhotoPath,
  });

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  Studentmodel? student;
  bool isLoading = true;
  String? firebasePhotoUrl;

  Future<void> fetchStudentData() async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return;

      final doc =
          await FirebaseFirestore.instance
              .collection('StudentInfo')
              .doc(uid)
              .get();

      if (doc.exists) {
        setState(() {
          student = Studentmodel.fromDocument(doc);
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      print("Error fetching student data: $e");
      setState(() => isLoading = false);
    }
  }

  late TextEditingController _nameController;
  late TextEditingController _collegeController;
  File? _profilePhoto;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentName);
    _collegeController = TextEditingController(text: widget.currentCollege);

    if (widget.currentPhotoPath != null) {
      _profilePhoto = File(widget.currentPhotoPath!);
    }

    fetchStudentData(); // fetch from Firebase
  }

  Future<void> _pickPhoto() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _profilePhoto = File(image.path);
      });
    }
  }

  void _saveProfile() {
    Navigator.pop(context, {
      'name': _nameController.text,
      'college': _collegeController.text,
      'photo': _profilePhoto?.path, // return new photo path
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F2F1), // light green background
      appBar: AppBar(
        title: const Text(
          "Edit Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF00897B),
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Photo with Shadow
            GestureDetector(
              onTap: _pickPhoto,
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    // child: ClipRRect(
                    //   borderRadius: BorderRadius.circular(55),
                    //   child:
                    //       _profilePhoto != null
                    //           ? Image.file(
                    //             _profilePhoto!,
                    //             width: 110,
                    //             height: 110,
                    //             fit: BoxFit.cover,
                    //           )
                    //           : firebasePhotoUrl != null &&
                    //               firebasePhotoUrl!.isNotEmpty
                    //           ? Image.network(
                    //             firebasePhotoUrl!,
                    //             width: 110,
                    //             height: 110,
                    //             fit: BoxFit.cover,
                    //           )
                    //           : Image.asset(
                    //             "assets/profile.png",
                    //             width: 110,
                    //             height: 110,
                    //             fit: BoxFit.cover,
                    //           ),
                    // ),
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.transparent,
                      backgroundImage:
                          student!.profileImageUrl != null &&
                                  student!.profileImageUrl!.isNotEmpty
                              ? (student!.profileImageUrl!.startsWith('http')
                                  ? NetworkImage(student!.profileImageUrl!)
                                  : FileImage(File(student!.profileImageUrl!))
                                      as ImageProvider)
                              : const AssetImage("assets/profile.png"),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF00897B),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 20,
                        ),
                        onPressed: _pickPhoto,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Name Field
            _buildTextField("Full Name", _nameController, Icons.person),
            const SizedBox(height: 20),

            // College / Company Field
            _buildTextField(
              "College / Company",
              _collegeController,
              Icons.school,
            ),
            const SizedBox(height: 30),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _saveProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00897B),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "Save Changes",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFF00897B)),
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 20,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
