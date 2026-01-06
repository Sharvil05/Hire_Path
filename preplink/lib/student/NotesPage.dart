

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:preplink/screens/pdf_viewer.dart';
import 'package:preplink/student/AnimatedAssistant.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  String selectedCompany = "All";
  List<String> companies = ["All"];
  final FlutterTts flutterTts = FlutterTts();

  @override
  void initState() {
    super.initState();
    _fetchCompanies();
    _speakIntro();
  }

  Future<void> _fetchCompanies() async {
    final snapshot = await FirebaseFirestore.instance.collection('posts').get();
    final companySet = <String>{};
    for (var doc in snapshot.docs) {
      final data = doc.data();
      if (data.containsKey('pdfPath') && (data['pdfPath'] ?? '').toString().isNotEmpty) {
        companySet.add(data['company'] ?? 'Unknown');
      }
    }
    setState(() {
      companies = ["All", ...companySet.toList()..sort()];
    });
  }

  Future<void> _speakIntro() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setPitch(1.0);
    await flutterTts.setVolume(1.0);
    await flutterTts.speak("Let's read placement notes.");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: Text(
          "Placement Notes 📘",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        backgroundColor: const Color(0xFF00695C),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header with Animation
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
                    "View Notes",
                    style: GoogleFonts.poppins(
                        fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const AnimatedAssistant(),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Company Filter Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 16),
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
            ),

            const SizedBox(height: 20),

            // Notes List from Firestore
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('posts')
                    .orderBy('timestamp', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(
                      child: Text(
                        "No notes uploaded yet.",
                        style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
                      ),
                    );
                  }

                  final notes = snapshot.data!.docs.where((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    final hasPdf = data.containsKey('pdfPath') && (data['pdfPath'] ?? '').toString().isNotEmpty;
                    final companyMatches = selectedCompany == "All" || (data['company'] ?? '') == selectedCompany;
                    return hasPdf && companyMatches;
                  }).toList();

                  if (notes.isEmpty) {
                    return Center(
                      child: Text(
                        "No notes available for this company.",
                        style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: notes.length,
                    itemBuilder: (context, index) {
                      final data = notes[index].data() as Map<String, dynamic>;
                      final date = data['timestamp'] != null
                          ? (data['timestamp'] as Timestamp).toDate()
                          : DateTime.now();

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFB2DFDB), Color(0xFFE0F2F1)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Company + Notes
                            Row(
                              children: [
                                const CircleAvatar(
                                  radius: 20,
                                  backgroundColor: Color(0xFF00796B),
                                  child: Icon(Icons.note, color: Colors.white),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "${data['company'] ?? 'Unknown'} Notes",
                                  style: GoogleFonts.poppins(
                                      fontSize: 18, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Date: ${date.day}-${date.month}-${date.year}",
                              style: GoogleFonts.poppins(fontSize: 14),
                            ),
                            const SizedBox(height: 10),
                            // View PDF Button
                            Center(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF00796B),
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () {
                                  if (data.containsKey('pdfPath') &&
                                      (data['pdfPath'] ?? '').toString().isNotEmpty) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => PdfViewerPage(url: data['pdfPath']),
                                      ),
                                    );
                                  }
                                },
                                child: Text(
                                  "View PDF",
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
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
