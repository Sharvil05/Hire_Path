import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:preplink/screens/signup_screen.dart';
import 'package:preplink/student/BuyScreen.dart';
import 'package:preplink/student/studenthome.dart';
import 'package:preplink/screens/home_screen.dart';
import 'package:preplink/widgets/custom_snackbar.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  bool showPassword = false;
  String? selectedRole;

  // Future<void> _handleLogin() async {
  //   final email = emailController.text.trim();
  //   final password = passwordController.text.trim();

  //   if (email.isEmpty || password.isEmpty || selectedRole == null) {
  //     Customsnackbar().showCustomSnackbar(
  //       context,
  //       "Please fill all fields and select a role",
  //       bgColor: Colors.red,
  //     );
  //     return;
  //   }

  //   try {
  //     setState(() => isLoading = true);

  //     // 🔹 Sign in
  //     UserCredential userCredential = await _firebaseAuth
  //         .signInWithEmailAndPassword(email: email, password: password);
  //     User? user = userCredential.user;

  //     if (user == null) throw Exception("User not found");

  //     // 🔹 Fetch user data from Firestore
  //     final snapshot =
  //         await FirebaseFirestore.instance
  //             .collection(
  //               'StudentInfo',
  //             ) // change this to your actual collection name
  //             .doc(user.uid)
  //             .get();

  //     if (!snapshot.exists) {
  //       Customsnackbar().showCustomSnackbar(
  //         context,
  //         "User data not found in Firestore",
  //         bgColor: Colors.red,
  //       );
  //       return;
  //     }

  //     final userData = snapshot.data()!;

  //     Customsnackbar().showCustomSnackbar(
  //       context,
  //       "Login Successful",
  //       bgColor: Colors.green,
  //     );

  //     // 🔹 Navigate with data
  //     if (selectedRole == "Student") {
  //       Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(builder: (_) => BuyScreen(studentData: userData)),
  //       );
  //     } else if (selectedRole == "Placed Employee") {
  //       Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(builder: (_) => HomeScreen(employeeData: userData)),
  //       );
  //     }
  //   } on FirebaseAuthException catch (e) {
  //     Customsnackbar().showCustomSnackbar(
  //       context,
  //       e.message ?? "Login failed",
  //       bgColor: Colors.red,
  //     );
  //   } finally {
  //     setState(() => isLoading = false);
  //   }
  // }
  Future<void> _handleLogin() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty || selectedRole == null) {
      Customsnackbar().showCustomSnackbar(
        context,
        "Please fill all fields and select a role",
        bgColor: Colors.red,
      );
      return;
    }

    try {
      setState(() => isLoading = true);

      // Sign in with Firebase Auth
      UserCredential userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);
      User? user = userCredential.user;

      if (user == null) throw Exception("User not found");

      // 🔹 Select collection based on role
      String collectionName;
      if (selectedRole == "Student") {
        collectionName = "StudentInfo";
      } else {
        collectionName = "PlacedEmployees";
      }

      // Fetch data from Firestore
      final snapshot =
          await FirebaseFirestore.instance
              .collection(collectionName)
              .doc(user.uid)
              .get();

      if (!snapshot.exists) {
        Customsnackbar().showCustomSnackbar(
          context,
          "User data not found in Firestore",
          bgColor: Colors.red,
        );
        return;
      }

      final userData = snapshot.data()!;

      Customsnackbar().showCustomSnackbar(
        context,
        "Login Successful",
        bgColor: Colors.green,
      );

      // 🔹 Navigate according to role
      if (selectedRole == "Student") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => BuyScreen(studentData: userData)),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => HomeScreen(employeeData: userData)),
        );
      }
    } on FirebaseAuthException catch (e) {
      Customsnackbar().showCustomSnackbar(
        context,
        e.message ?? "Login failed",
        bgColor: Colors.red,
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    "assets/images/back.jpeg",
                  ), // background image
                  fit: BoxFit.cover,
                ),
              ),
              child: SizedBox(
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(
                            255,
                            28,
                            27,
                            26,
                          ).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: const Color.fromARGB(
                              255,
                              38,
                              199,
                              175,
                            ).withOpacity(0.3),
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                "LOGIN",
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              const SizedBox(height: 30),

                              _buildTextField(
                                "Email or username",
                                emailController,
                              ),
                              _buildTextField(
                                "Password",
                                passwordController,
                                obscure: !showPassword,
                              ),

                              Row(
                                children: [
                                  Checkbox(
                                    value: showPassword,
                                    onChanged:
                                        (value) => setState(
                                          () => showPassword = value!,
                                        ),
                                    activeColor: Colors.white,
                                    checkColor: Colors.black,
                                  ),
                                  const Text(
                                    "Show Password",
                                    style: TextStyle(color: Colors.white70),
                                  ),
                                  const Spacer(),
                                ],
                              ),
                              const SizedBox(height: 5),
                              TextButton(
                                onPressed: () {},
                                child: const Text(
                                  "Forgot password?",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),

                              DropdownButtonFormField<String>(
                                value: selectedRole,
                                dropdownColor: Colors.black.withOpacity(0.7),
                                decoration: InputDecoration(
                                  labelText: "Select Role",
                                  labelStyle: const TextStyle(
                                    color: Colors.white70,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: Colors.white.withOpacity(0.4),
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(
                                      color: Colors.white.withOpacity(0.7),
                                    ),
                                  ),
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: "Student",
                                    child: Text("Student"),
                                  ),
                                  DropdownMenuItem(
                                    value: "Placed Employee",
                                    child: Text("Placed Employee"),
                                  ),
                                ],
                                onChanged:
                                    (value) =>
                                        setState(() => selectedRole = value),
                                style: const TextStyle(color: Colors.white),
                              ),

                              const SizedBox(height: 25),

                              isLoading
                                  ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                  : ElevatedButton(
                                    onPressed: _handleLogin,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white.withOpacity(
                                        0.3,
                                      ),
                                      minimumSize: const Size(
                                        double.infinity,
                                        50,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                    ),
                                    child: const Text(
                                      "Login",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                              const SizedBox(height: 20),

                              const Text(
                                "OR",
                                style: TextStyle(color: Colors.white70),
                              ),
                              const SizedBox(height: 10),

                              TextButton(
                                onPressed: () {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const SignupScreen(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  "Don't have an account? Sign Up",
                                  style: TextStyle(
                                    color: Colors.white,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool obscure = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          filled: true,
          fillColor: Colors.white.withOpacity(0.15),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.6)),
          ),
        ),
      ),
    );
  }
}
