import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // To open PDF links

class AdminVerificationPage extends StatelessWidget {
  const AdminVerificationPage({super.key});

  // Function to update verification status
  Future<void> verifyEmployee(String docId, bool status) async {
    await FirebaseFirestore.instance
        .collection('PlacedEmployees')
        .doc(docId)
        .update({'isVerified': status});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Placed Employee Verification",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('PlacedEmployees')
            .where('isVerified', isEqualTo: false)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No verification requests found.",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          final employees = snapshot.data!.docs;

          return ListView.builder(
            itemCount: employees.length,
            itemBuilder: (context, index) {
              final emp = employees[index];
              final name = emp['name'] ?? 'Unknown';
              final email = emp['email'] ?? '';
              final company = emp['company'] ?? '';
              final pdfUrl = emp['joiningLetterUrl'] ?? '';

              return Card(
                margin: const EdgeInsets.all(10),
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("👤 $name", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text("📧 $email"),
                      Text("🏢 $company"),
                      const SizedBox(height: 10),
                      if (pdfUrl.isNotEmpty)
                        TextButton.icon(
                          icon: const Icon(Icons.picture_as_pdf, color: Colors.red),
                          label: const Text("View Offer Letter"),
                          onPressed: () async {
                            if (await canLaunchUrl(Uri.parse(pdfUrl))) {
                              await launchUrl(Uri.parse(pdfUrl), mode: LaunchMode.externalApplication);
                            }
                          },
                        ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => verifyEmployee(emp.id, true),
                            icon: const Icon(Icons.check),
                            label: const Text("Verify"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: () => verifyEmployee(emp.id, false),
                            icon: const Icon(Icons.close),
                            label: const Text("Reject"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
