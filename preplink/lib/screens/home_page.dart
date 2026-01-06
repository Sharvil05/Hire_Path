

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:preplink/models/postmodel.dart';
import 'package:preplink/screens/ViewExpPlacedEmp.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Posts",style: TextStyle(fontWeight: FontWeight.w400),),
        backgroundColor: Colors.teal,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('posts')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No posts available"));
          }

          final posts = snapshot.data!.docs
              .map((doc) => PostModel.fromDocument(doc))
              .toList();

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];

              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance
                    .collection('PlacedEmployees')
                    .doc(post.uid)
                    .get(),
                builder: (context, employeeSnapshot) {
                  if (!employeeSnapshot.hasData ||
                      !employeeSnapshot.data!.exists) {
                    return const SizedBox();
                  }

                  final employeeData =
                      employeeSnapshot.data!.data() as Map<String, dynamic>;
                  final profileImage = employeeData['profileImageUrl'] ?? '';
                  final employeeName = employeeData['name'] ?? 'Unknown';
                  final employeeEmail = employeeData['email'] ?? 'No Email';

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [

                          // ✅ Updated Avatar (Default icon if no image)
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.teal.shade100,
                            child: profileImage != ""
                                ? ClipOval(
                                    child: Image.network(
                                      profileImage,
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : const Icon(
                                    Icons.person,
                                    size: 35,
                                    color: Colors.teal,
                                  ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  employeeName,
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 2),
                                Text(employeeEmail,
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.grey)),
                                const SizedBox(height: 8),
                                Text("Company: ${post.company}",
                                    style: const TextStyle(fontSize: 14)),
                                Text("Package: ${post.package}",
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.black54)),
                                const SizedBox(height: 8),

                                Align(
                                  alignment: Alignment.centerRight,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.teal),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              ViewPlacedExperiencePageEmp(
                                                  post: post),
                                        ),
                                      );
                                    },
                                    child: const Text("View",style: TextStyle(color: Colors.white),),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
