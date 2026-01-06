

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:preplink/models/postmodel.dart';
import 'package:preplink/student/AnimatedAssistant.dart';
import 'package:preplink/student/ViewExperiencePage.dart';

class ExperiencesPage extends StatefulWidget {
  const ExperiencesPage({super.key});

  @override
  State<ExperiencesPage> createState() => _ExperiencesPageState();
}

class _ExperiencesPageState extends State<ExperiencesPage> {
  final FlutterTts flutterTts = FlutterTts();
  String selectedCompany = "All";
  List<String> companies = ["All"]; // Dynamic company list

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await flutterTts.setLanguage("en-US");
      await flutterTts.setSpeechRate(0.5);
      await flutterTts.setPitch(1.0);
      await flutterTts.setVolume(1.0);
      await flutterTts.speak("Let's See Experiences");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        centerTitle: true,
        elevation: 0,
        title: Text(
          "Experiences 💼",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card with Gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFF00695C), Color(0xFF26A69A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Experiences",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const AnimatedAssistant(),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Company Filter Dropdown
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('posts')
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  // Generate dynamic company list
                  final allCompanies = snapshot.data!.docs
                      .map((doc) => doc['company'] as String? ?? "")
                      .toSet()
                      .toList();
                  companies = ["All", ...allCompanies];
                }

                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Filter by Company:",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                      DropdownButton<String>(
                        value: selectedCompany,
                        underline: const SizedBox(),
                        onChanged: (value) {
                          setState(() => selectedCompany = value!);
                        },
                        items: companies.map((company) {
                          return DropdownMenuItem(
                            value: company,
                            child: Text(company, style: GoogleFonts.poppins()),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // Experiences List (StreamBuilder)
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('posts')
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No experiences yet!"));
                }

                final posts = snapshot.data!.docs
                    .map((doc) => PostModel.fromDocument(doc))
                    .where((post) =>
                        selectedCompany == "All" ||
                        post.company == selectedCompany)
                    .toList();

                if (posts.isEmpty) {
                  return const Center(child: Text("No experiences found!"));
                }

                return Column(
                  children: posts.map((post) {
                    return FutureBuilder<DocumentSnapshot>(
                      future: FirebaseFirestore.instance
                          .collection('PlacedEmployees')
                          .doc(post.uid)
                          .get(),
                      builder: (context, employeeSnapshot) {
                        if (employeeSnapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const SizedBox(); // Avoid multiple loaders
                        }

                        if (!employeeSnapshot.hasData ||
                            !employeeSnapshot.data!.exists) {
                          return const SizedBox(); // Skip if employee not found
                        }

                        final employeeData =
                            employeeSnapshot.data!.data() as Map<String, dynamic>;

                        final employeeName =
                            employeeData['name'] ?? 'Unknown';
                        final employeeEmail =
                            employeeData['email'] ?? 'No Email';
                        final employeePhoto =
                            (employeeData['profileImageUrl'] ?? '').isNotEmpty
                                ? employeeData['profileImageUrl']
                                : null;

                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFB2DFDB), Color(0xFFE0F2F1)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Employee Info Row
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 28,
                                    backgroundImage: employeePhoto != null
                                        ? NetworkImage(employeePhoto)
                                        : null,
                                    child: employeePhoto == null
                                        ? const Icon(Icons.person,
                                            size: 30, color: Colors.white)
                                        : null,
                                    backgroundColor:
                                        employeePhoto == null ? Colors.grey : null,
                                  ),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        employeeName,
                                        style: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16),
                                      ),
                                      Text(
                                        employeeEmail,
                                        style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            color: Colors.black54),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "Company: ${post.company}",
                                        style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            color: Colors.black87),
                                      ),
                                      Text(
                                        "Package: ${post.package}",
                                        style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            color: Colors.black54),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              const SizedBox(height: 10),

                              // View Button
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF00695C),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            ViewExperiencePage(post: post),
                                      ),
                                    );
                                  },
                                  icon: const Icon(
                                    Icons.visibility,
                                    color: Colors.white,
                                  ),
                                  label: const Text(
                                    "View",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
