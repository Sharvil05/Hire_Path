import 'dart:developer';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:preplink/Controller/StudentController.dart';
import 'package:preplink/models/EmployeeModel.dart';
import 'package:preplink/models/StudentModel.dart';
import 'package:preplink/screens/login_screen.dart';
import 'package:preplink/widgets/custom_snackbar.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final FirebaseAuth _firebaseAuthObj = FirebaseAuth.instance;

  // Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController collegeController = TextEditingController();
  final TextEditingController profileImageUrl = TextEditingController();
  final TextEditingController courseController = TextEditingController();
  final TextEditingController companyController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  // final TextEditingController joiningLetterUrl=TextEditingController();

  List<Studentmodel> studentList = [];
  // ImagePicker imagePicker=ImagePicker();
  StudentController studentController = StudentController();

  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;

  List<Studentmodel> studentpro = [];

  String selectedRole = "Student"; // default role
  File? _profileImage; // profile image

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedImage = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {
      setState(() {
        _profileImage = File(pickedImage.path);
      });
      setState(() {});
    }
  }

  Future<void> _handleSignup() async {
  final email = emailController.text.trim();
  final password = passwordController.text.trim();

  if (email.isEmpty || password.isEmpty || nameController.text.isEmpty) {
    Customsnackbar().showCustomSnackbar(
      context,
      "Please fill all required fields",
      bgColor: Colors.red,
    );
    return;
  }

  try {
    // Step 1: Create Firebase user
    UserCredential userCredential = await _firebaseAuthObj
        .createUserWithEmailAndPassword(email: email, password: password);
    final uid = userCredential.user!.uid;

    // Step 2: Upload profile image (if any)
    String imageUrl = "";
    if (_profileImage != null) {
      final fileName = "profile_images/$uid.jpg";
      await studentController.uploadImage(
        fileName: fileName,
        selectedFile: _profileImage!,
      );
      imageUrl = await studentController.downloadImage(fileName: fileName);
    }

    // Step 3: Save data according to role
    if (selectedRole == "Student") {
      Map<String, dynamic> studentData = {
        "uid": uid,
        "name": nameController.text,
        "email": email,
        "Mobile": mobileController.text,
        "College": collegeController.text,
        "course": courseController.text,
        "profileImageUrl": imageUrl,
        "role": selectedRole,
        "createdAt": FieldValue.serverTimestamp(),
      };

      await _firebaseFirestore.collection("StudentInfo").doc(uid).set(studentData);
    } else {
      // Placed Employee signup
      EmployeeModel employee = EmployeeModel(
        uid: uid,
        profileImageUrl: imageUrl,
        name: nameController.text,
        email: email,
        mobile: mobileController.text,
        company: companyController.text,
        role: selectedRole,
        // joiningLetterUrl: joiningLetterUrl.text,
        isVerified: false, // default: not verified yet
      );

      await _firebaseFirestore
          .collection("PlacedEmployees")
          .doc(uid)
          .set(employee.toMap());
    }

    // Step 4: Notify success
    Customsnackbar().showCustomSnackbar(
      context,
      "Registered Successfully!",
      bgColor: Colors.green,
    );

    // Step 5: Redirect to login
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  } on FirebaseAuthException catch (error) {
    Customsnackbar().showCustomSnackbar(
      context,
      error.message ?? "Error occurred",
      bgColor: Colors.red,
    );
  }
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00897B), Color(0xFF4DB6AC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // ✅ Welcome text at very top
            const SizedBox(height: 60),
            const Text(
              "Welcome Back!",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "Create your account",
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Profile Picture
                    Center(
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 55,
                            backgroundColor: Colors.green.shade200,
                            backgroundImage:
                                _profileImage != null
                                    ? FileImage(_profileImage!)
                                    : null,
                            child:
                                _profileImage == null
                                    ? const Icon(
                                      Icons.person,
                                      size: 55,
                                      color: Colors.white,
                                    )
                                    : null,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: InkWell(
                              onTap: _pickImage,
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  size: 20,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Role Dropdown
                    Align(
                      alignment: Alignment.centerLeft,
                      child: const Text(
                        "Select Role",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: selectedRole,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color.fromRGBO(200, 230, 201, 1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      items:
                          ["Student", "Placed Employee"]
                              .map(
                                (role) => DropdownMenuItem(
                                  value: role,
                                  child: Text(role),
                                ),
                              )
                              .toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedRole = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 20),

                    // Fields
                    _buildTextField("Full Name", nameController),
                    _buildTextField("Email", emailController),
                    _buildTextField(
                      "Password",
                      passwordController,
                      obscure: true,
                    ),
                    _buildTextField(
                      "Mobile Number",
                      mobileController,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 10),

                    if (selectedRole == "Student") ...[
                      _buildTextField("College Name", collegeController),
                      _buildTextField("Course Name", courseController),
                    ] else ...[
                      _buildTextField("Company Name", companyController),
                      _buildTextField(
                        "Experience (in years)",
                        experienceController,
                      ),
                      // _buildTextField("JoiningLetter URL", joiningLetterUrl),
                    ],

                    const SizedBox(height: 20),

                    // Signup Button
                    ElevatedButton(
                      onPressed: _handleSignup,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Login Redirect
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Already have an account? Login",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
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
    TextEditingController controller, {
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.green.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
