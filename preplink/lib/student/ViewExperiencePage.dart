
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:preplink/models/postmodel.dart';
import 'package:preplink/screens/pdf_viewer.dart';

class ViewExperiencePage extends StatelessWidget {
  final PostModel post;

  const ViewExperiencePage({super.key, required this.post});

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

              Text("Company Name:",
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(post.company, style: GoogleFonts.poppins(fontSize: 16)),
              const Divider(thickness: 1, height: 20),

              Text("Package:",
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(post.package, style: GoogleFonts.poppins(fontSize: 16)),
              const Divider(thickness: 1, height: 20),

              Text("Description:",
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(post.description, style: GoogleFonts.poppins(fontSize: 15)),
              const Divider(thickness: 1, height: 20),

              if (post.technical.isNotEmpty) ...[
                Text("Technical Round:",
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                ...post.technical.map(
                  (t) => Text("• $t", style: GoogleFonts.poppins(fontSize: 15)),
                ),
                const Divider(thickness: 1, height: 20),
              ],

              if (post.hr.isNotEmpty) ...[
                Text("HR Round:",
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                ...post.hr.map(
                  (h) => Text("• $h", style: GoogleFonts.poppins(fontSize: 15)),
                ),
                const Divider(thickness: 1, height: 20),
              ],

              if (post.aptitude.isNotEmpty) ...[
                Text("Aptitude Round:",
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                ...post.aptitude.map(
                  (a) => Text("• $a", style: GoogleFonts.poppins(fontSize: 15)),
                ),
                const Divider(thickness: 1, height: 20),
              ],

              // ✅ Image Section with Fullscreen on Tap
              if (post.images.isNotEmpty) ...[
                Text("Images:",
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: post.images.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: GestureDetector(
                          onTap: () {
                            // Fullscreen image
                            showDialog(
                              context: context,
                              builder: (_) => Dialog(
                                backgroundColor: Colors.transparent,
                                child: Stack(
                                  children: [
                                    InteractiveViewer(
                                      child: Image.network(
                                        post.images[index],
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                    Positioned(
                                      top: 10,
                                      right: 10,
                                      child: IconButton(
                                        icon: const Icon(Icons.close, color: Colors.white, size: 30),
                                        onPressed: () => Navigator.pop(context),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              post.images[index],
                              width: 200,
                              fit: BoxFit.cover,
                              loadingBuilder: (c, child, l) => l == null
                                  ? child
                                  : Container(
                                      width: 200,
                                      color: Colors.grey[300],
                                      child: const Center(child: CircularProgressIndicator()),
                                    ),
                              errorBuilder: (c, e, s) => Container(
                                width: 200,
                                color: Colors.grey[300],
                                child: const Icon(Icons.broken_image, color: Colors.grey),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const Divider(thickness: 1, height: 20),
              ],

              // ✅ PDF Section
              if (post.pdfPath != null && post.pdfPath!.isNotEmpty) ...[
                Text("Notes",
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 34, 94, 36),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PdfViewerPage(url: post.pdfPath!),
                        ),
                      );
                    },
                    child: const Text(
                      "Open (Notes) PDF",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
