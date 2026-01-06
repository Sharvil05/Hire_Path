
import 'package:flutter/material.dart';
import 'package:preplink/models/postmodel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ViewPlacedExperiencePageEmp extends StatelessWidget {
  final PostModel post;

  const ViewPlacedExperiencePageEmp({super.key, required this.post});

  Future<Map<String, dynamic>> fetchEmployeeDetails() async {
    // Fetch employee details using UID
    if (post.uid == null) return {};
    final doc = await FirebaseFirestore.instance
        .collection('PlacedEmployees')
        .doc(post.uid)
        .get();
    if (!doc.exists) return {};
    return doc.data()!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        title: const Text("Interview Experience",style: TextStyle(fontWeight: FontWeight.bold),),
        backgroundColor: Colors.teal,
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: fetchEmployeeDetails(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final employeeData = snapshot.data ?? {};
          final employeeName = employeeData['name'] ?? 'Unknown';
          final employeeEmail = employeeData['email'] ?? 'No Email';

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Post Details Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      Row(
                        children: [
                          const Icon(Icons.person, color: Colors.teal),
                          const SizedBox(width: 8),
                          Text(
                            employeeName,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Email
                      Row(
                        children: [
                          const Icon(Icons.email, color: Colors.teal),
                          const SizedBox(width: 8),
                          Text(
                            employeeEmail,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Company
                      Row(
                        children: [
                          const Icon(Icons.business, color: Colors.teal),
                          const SizedBox(width: 8),
                          Text(
                            post.company,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Package
                      Row(
                        children: [
                          const Icon(Icons.attach_money, color: Colors.teal),
                          const SizedBox(width: 8),
                          Text(
                            post.package,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Description
                      const Text(
                        "Description",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        post.description,
                        style: const TextStyle(
                            fontSize: 14, height: 1.5, color: Colors.black87),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Certificate / Images
                if (post.images.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Certificates / Images",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 200,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: post.images.length,
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.only(right: 12.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                post.images[index],
                                width: 300,
                                height: 200,
                                fit: BoxFit.cover,
                                loadingBuilder: (context, child, progress) {
                                  if (progress == null) return child;
                                  return const Center(
                                      child: CircularProgressIndicator());
                                },
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 300,
                                    height: 200,
                                    color: Colors.grey[300],
                                    child: const Icon(Icons.broken_image,
                                        size: 50, color: Colors.grey),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
