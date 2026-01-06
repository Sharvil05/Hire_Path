
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:preplink/student/AnimatedAssistant.dart';

class SessionPage extends StatefulWidget {
  const SessionPage({super.key});

  @override
  State<SessionPage> createState() => _SessionPageState();
}

class _SessionPageState extends State<SessionPage> {
  final FlutterTts flutterTts = FlutterTts();
  String selectedCompany = "All";

  final List<String> companies = ["All", "TCS", "Infosys", "Google", "Amazon"];

  final List<Map<String, dynamic>> sessions = [
    {
      "company": "TCS",
      "title": "TCS Mock Interview Session",
      "date": "2025-10-10",
      "price": 299,
    },
    {
      "company": "Infosys",
      "title": "Infosys Coding Preparation",
      "date": "2025-10-12",
      "price": 399,
    },
    {
      "company": "Google",
      "title": "Google Placement Guidance",
      "date": "2025-10-15",
      "price": 499,
    },
    {
      "company": "TCS",
      "title": "TCS Aptitude & Logical Reasoning",
      "date": "2025-10-18",
      "price": 349,
    },
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await flutterTts.setLanguage("en-US");
      await flutterTts.setSpeechRate(0.5);
      await flutterTts.setPitch(1.0);
      await flutterTts.setVolume(1.0);
      await flutterTts.speak("Let's Attend Sessions");
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredSessions =
        selectedCompany == "All"
            ? sessions
            : sessions.where((s) => s["company"] == selectedCompany).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: Text(
          "Available Sessions 💼",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 20),
        ),
        backgroundColor: const Color(0xFF00796B),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header Card with Gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFF00796B), Color(0xFFF4DB6AC)],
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
                    "Sessions",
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
                    items:
                        companies.map((company) {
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

            // Session Cards
            Expanded(
              child:
                  filteredSessions.isEmpty
                      ? Center(
                        child: Text(
                          "No sessions available for this company.",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      )
                      : ListView.builder(
                        itemCount: filteredSessions.length,
                        itemBuilder: (context, index) {
                          final session = filteredSessions[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 16),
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
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              leading: CircleAvatar(
                                radius: 24,
                                backgroundColor: const Color(0xFF00796B),
                                child: const Icon(
                                  Icons.work,
                                  color: Colors.white,
                                ),
                              ),
                              title: Text(
                                session["title"],
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.black87,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 4),
                                  Text(
                                    "Company: ${session["company"]}",
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  Text(
                                    "Date: ${session["date"]}",
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  Text(
                                    "Price: ₹${session["price"]}",
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),

                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBuyDialog(Map<String, dynamic> session) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text(
              "Buy Session",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
            content: Text(
              "Do you want to buy '${session["title"]}' for ₹${session["price"]}?",
              style: GoogleFonts.poppins(),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancel", style: GoogleFonts.poppins()),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Session '${session["title"]}' purchased successfully ✅",
                        style: GoogleFonts.poppins(),
                      ),
                      backgroundColor: const Color(0xFF00796B), 
                    ),
                  );
                },
                child: Text("Confirm", style: GoogleFonts.poppins()),
              ),
            ],
          ),
    );
  }
}
