

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:preplink/models/postmodel.dart';

class View2 extends StatelessWidget {
  final PostModel post;

  const View2({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        title: Text(
          post.company,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black87, width: 1.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Company Name
              Text(
                "Company Name:",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(post.company, style: GoogleFonts.poppins(fontSize: 16)),
              const Divider(thickness: 1, height: 20),

              // Package
              Text(
                "Package:",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(post.package, style: GoogleFonts.poppins(fontSize: 16)),
              const Divider(thickness: 1, height: 20),

              // Description
              Text(
                "Description:",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(post.description, style: GoogleFonts.poppins(fontSize: 15)),
              const Divider(thickness: 1, height: 20),

            ],
          ),
        ),
      ),
    );
  }
}
