// import 'dart:io';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:preplink/screens/editprofilepage.dart';
// import 'package:preplink/screens/login_screen.dart';

// class SProfilePage extends StatefulWidget {
//   final String name;
//   final String college;
//   final String? photoPath;
//   final List<Map<String, dynamic>> boughtExperiences;
//   final List<Map<String, dynamic>> boughtSessions;

//   const SProfilePage({
//     super.key,
//     required this.name,
//     required this.college,
//     this.photoPath,
//     this.boughtExperiences = const [],
//     this.boughtSessions = const [],
//   });

//   @override
//   State<SProfilePage> createState() => _SProfilePageState();
// }

// class _SProfilePageState extends State<SProfilePage> {
//   late String currentName;
//   late String currentCollege;
//   String? currentPhotoPath;
//   String? firebasePhotoUrl;
//   bool isLoading = true;

//   Future<void> fetchProfileData() async {
//     try {
//       final uid = FirebaseAuth.instance.currentUser?.uid;
//       if (uid == null) return;

//       final doc =
//           await FirebaseFirestore.instance
//               .collection('StudentInfo')
//               .doc(uid)
//               .get();

//       if (doc.exists) {
//         setState(() {
//           firebasePhotoUrl = doc['profileImageUrl'];
//           isLoading = false;
//         });
//       } else {
//         setState(() => isLoading = false);
//       }
//     } catch (e) {
//       print("Error fetching profile data: $e");
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     fetchProfileData();
//     currentName = widget.name;
//     currentCollege = widget.college;
//     currentPhotoPath = widget.photoPath;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F8FA),
//       appBar: AppBar(
//         title: Text(
//           "Profile",
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 22),
//         ),
//         centerTitle: true,
//         backgroundColor: const Color(0xFF00695C),
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // PROFILE INFO
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.05),
//                     blurRadius: 10,
//                     offset: const Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   // Profile Avatar
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [Color(0xFF00695C), Color(0xFF26A69A)],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       shape: BoxShape.circle,
//                     ),
//                     child: CircleAvatar(
//                       radius: 50,
//                       backgroundColor: Colors.transparent,

//                       backgroundImage:
//                           currentPhotoPath != null &&
//                                   currentPhotoPath!.isNotEmpty
//                               ? (currentPhotoPath!.startsWith('http')
//                                   ? NetworkImage(
//                                     currentPhotoPath!,
//                                   ) // 🌐 Firebase Storage URL
//                                   : FileImage(File(currentPhotoPath!))
//                                       as ImageProvider) // 💾 Local file
//                               : const AssetImage("assets/profile.png"),
//                     ),
//                   ),
//                   const SizedBox(width: 20),
//                   // Name & College
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           currentName,
//                           style: GoogleFonts.poppins(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                         const SizedBox(height: 6),
//                         Text(
//                           currentCollege,
//                           style: GoogleFonts.poppins(
//                             fontSize: 15,
//                             color: const Color.fromARGB(255, 16, 14, 14),
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         // Buttons Wrap
//                         Wrap(
//                           spacing: 10,
//                           runSpacing: 10,
//                           alignment: WrapAlignment.start,
//                           children: [
//                             ElevatedButton.icon(
//                               icon: const Icon(
//                                 Icons.edit,
//                                 size: 18,
//                                 color: Colors.white,
//                               ),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xFF00695C),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                               ),
//                               onPressed: () async {
//                                 final result = await Navigator.of(context).push(
//                                   MaterialPageRoute(
//                                     builder:
//                                         (context) => EditProfilePage(
//                                           currentName: currentName,
//                                           currentCollege: currentCollege,
//                                           currentPhotoPath: currentPhotoPath,
//                                         ),
//                                   ),
//                                 );
//                                 if (result != null &&
//                                     result is Map<String, dynamic>) {
//                                   setState(() {
//                                     currentName = result['name'] ?? currentName;
//                                     currentCollege =
//                                         result['college'] ?? currentCollege;
//                                     currentPhotoPath =
//                                         result['photo'] ?? currentPhotoPath;
//                                   });
//                                 }
//                               },
//                               label: const Text(
//                                 "Edit Profile",
//                                 style: TextStyle(color: Colors.white),
//                               ),
//                             ),
//                             ElevatedButton.icon(
//                               icon: const Icon(
//                                 Icons.logout,
//                                 size: 18,
//                                 color: Colors.white,
//                               ),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.redAccent,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                               ),
//                               onPressed: () {
//                                 showDialog(
//                                   context: context,
//                                   builder:
//                                       (context) => AlertDialog(
//                                         title: const Text(
//                                           "Logout",
//                                           style: TextStyle(color: Colors.white),
//                                         ),
//                                         content: const Text(
//                                           "Are you sure you want to logout?",
//                                         ),
//                                         actions: [
//                                           TextButton(
//                                             onPressed:
//                                                 () => Navigator.pop(context),
//                                             child: const Text("Cancel"),
//                                           ),
//                                           TextButton(
//                                             onPressed: () {
//                                               Navigator.pop(context);
//                                               Navigator.of(
//                                                 context,
//                                               ).pushAndRemoveUntil(
//                                                 MaterialPageRoute(
//                                                   builder:
//                                                       (context) =>
//                                                           LoginScreen(),
//                                                 ),
//                                                 (route) => false,
//                                               );
//                                             },
//                                             child: const Text(
//                                               "Logout",
//                                               style: TextStyle(
//                                                 color: Color.fromARGB(
//                                                   255,
//                                                   22,
//                                                   16,
//                                                   16,
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                 );
//                               },
//                               label: const Text(
//                                 "Logout",
//                                 style: TextStyle(
//                                   color: Color.fromARGB(255, 16, 12, 12),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 30),

//             // BOUGHT EXPERIENCES
//             // Text(
//             //   "Experiences",
//             //   style: GoogleFonts.poppins(
//             //     fontSize: 18,
//             //     fontWeight: FontWeight.w600,
//             //   ),
//             // ),
//             // const SizedBox(height: 10),
//             // widget.boughtExperiences.isEmpty
//             //     ? const Text("No experiences purchased yet")
//             //     : ListView.builder(
//             //       shrinkWrap: true,
//             //       physics: const NeverScrollableScrollPhysics(),
//             //       itemCount: widget.boughtExperiences.length,
//             //       itemBuilder: (context, index) {
//             //         final exp = widget.boughtExperiences[index];
//             //         return Card(
//             //           margin: const EdgeInsets.symmetric(vertical: 8),
//             //           shape: RoundedRectangleBorder(
//             //             borderRadius: BorderRadius.circular(15),
//             //           ),
//             //           elevation: 4,
//             //           child: ListTile(
//             //             leading: const Icon(
//             //               Icons.school,
//             //               color: Color(0xFF00695C),
//             //             ),
//             //             title: Text(
//             //               exp['company'] ?? '',
//             //               style: GoogleFonts.poppins(
//             //                 fontWeight: FontWeight.w500,
//             //               ),
//             //             ),
//             //             subtitle: Text(
//             //               exp['package'] != null
//             //                   ? "Package: ${exp['package']}"
//             //                   : '',
//             //               style: GoogleFonts.poppins(fontSize: 14),
//             //             ),
//             //           ),
//             //         );
//             //       },
//             //     ),

//             // const SizedBox(height: 30),

//             // // BOUGHT SESSIONS
//             // Text(
//             //   "Sessions",
//             //   style: GoogleFonts.poppins(
//             //     fontSize: 18,
//             //     fontWeight: FontWeight.w600,
//             //   ),
//             // ),
//             // const SizedBox(height: 10),
//             // widget.boughtSessions.isEmpty
//             //     ? const Text("No sessions purchased yet")
//             //     : ListView.builder(
//             //       shrinkWrap: true,
//             //       physics: const NeverScrollableScrollPhysics(),
//             //       itemCount: widget.boughtSessions.length,
//             //       itemBuilder: (context, index) {
//             //         final session = widget.boughtSessions[index];
//             //         return Card(
//             //           margin: const EdgeInsets.symmetric(vertical: 8),
//             //           shape: RoundedRectangleBorder(
//             //             borderRadius: BorderRadius.circular(15),
//             //           ),
//             //           elevation: 4,
//             //           child: ListTile(
//             //             leading: const Icon(
//             //               Icons.event_note,
//             //               color: Color(0xFF00695C),
//             //             ),
//             //             title: Text(
//             //               session['title'] ?? '',
//             //               style: GoogleFonts.poppins(
//             //                 fontWeight: FontWeight.w500,
//             //               ),
//             //             ),
//             //             subtitle: Text(
//             //               session['date'] != null
//             //                   ? "Date: ${session['date']}"
//             //                   : '',
//             //               style: GoogleFonts.poppins(fontSize: 14),
//             //             ),
//             //           ),
//             //         );
//             //       },
//             //     ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:preplink/screens/editprofilepage.dart';
import 'package:preplink/screens/login_screen.dart';

class SProfilePage extends StatefulWidget {
  final String name;
  final String college;
  final String? photoPath;
  final List<Map<String, dynamic>> boughtExperiences;
  final List<Map<String, dynamic>> boughtSessions;

  const SProfilePage({
    super.key,
    required this.name,
    required this.college,
    this.photoPath,
    this.boughtExperiences = const [],
    this.boughtSessions = const [],
  });

  @override
  State<SProfilePage> createState() => _SProfilePageState();
}

class _SProfilePageState extends State<SProfilePage> {
  late String currentName;
  late String currentCollege;
  String? currentPhotoPath;
  String? firebasePhotoUrl;
  bool isLoading = true;

  Future<void> fetchProfileData() async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) return;

      final doc =
          await FirebaseFirestore.instance.collection('StudentInfo').doc(uid).get();

      if (doc.exists) {
        setState(() {
          firebasePhotoUrl = doc['profileImageUrl'];
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      print("Error fetching profile data: $e");
      setState(() => isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    fetchProfileData();
    currentName = widget.name;
    currentCollege = widget.college;
    currentPhotoPath = widget.photoPath;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      appBar: AppBar(
        title: Text(
          "Profile",
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF00695C),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PROFILE CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Profile Avatar
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00695C), Color(0xFF26A69A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.transparent,
                      backgroundImage: currentPhotoPath != null && currentPhotoPath!.isNotEmpty
                          ? (currentPhotoPath!.startsWith('http')
                              ? NetworkImage(currentPhotoPath!)
                              : FileImage(File(currentPhotoPath!)) as ImageProvider)
                          : const AssetImage("assets/profile.png"),
                    ),
                  ),
                  const SizedBox(width: 20),
                  // Name & College
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currentName,
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          currentCollege,
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            color: const Color.fromARGB(255, 16, 14, 14),
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Action Buttons
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                icon: const Icon(Icons.edit, size: 18),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF00695C),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () async {
                                  final result = await Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => EditProfilePage(
                                        currentName: currentName,
                                        currentCollege: currentCollege,
                                        currentPhotoPath: currentPhotoPath,
                                      ),
                                    ),
                                  );
                                  if (result != null && result is Map<String, dynamic>) {
                                    setState(() {
                                      currentName = result['name'] ?? currentName;
                                      currentCollege =
                                          result['college'] ?? currentCollege;
                                      currentPhotoPath =
                                          result['photo'] ?? currentPhotoPath;
                                    });
                                  }
                                },
                                label: const Text("Edit Profile"),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton.icon(
                                icon: const Icon(Icons.logout, size: 18),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.redAccent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      backgroundColor: Colors.white,
                                      title: const Text("Logout"),
                                      content: const Text(
                                        "Are you sure you want to logout?",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context),
                                          child: const Text("Cancel"),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                            Navigator.of(context).pushAndRemoveUntil(
                                              MaterialPageRoute(
                                                  builder: (context) => LoginScreen()),
                                              (route) => false,
                                            );
                                          },
                                          child: const Text(
                                            "Logout",
                                            style: TextStyle(color: Colors.redAccent),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                label: const Text("Logout"),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // EXPERIENCES SECTION
            Text(
              "Purchased Experiences",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            widget.boughtExperiences.isEmpty
                ? const Text("No experiences purchased yet")
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.boughtExperiences.length,
                    itemBuilder: (context, index) {
                      final exp = widget.boughtExperiences[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 4,
                        child: ListTile(
                          leading: const Icon(Icons.school, color: Color(0xFF00695C)),
                          title: Text(
                            exp['company'] ?? '',
                            style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text(
                            exp['package'] != null ? "Package: ${exp['package']}" : '',
                            style: GoogleFonts.poppins(fontSize: 14),
                          ),
                        ),
                      );
                    },
                  ),

            const SizedBox(height: 30),

            // SESSIONS SECTION
            Text(
              "Purchased Sessions",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            widget.boughtSessions.isEmpty
                ? const Text("No sessions purchased yet")
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.boughtSessions.length,
                    itemBuilder: (context, index) {
                      final session = widget.boughtSessions[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 4,
                        child: ListTile(
                          leading: const Icon(Icons.event_note, color: Color(0xFF00695C)),
                          title: Text(
                            session['title'] ?? '',
                            style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text(
                            session['date'] != null ? "Date: ${session['date']}" : '',
                            style: GoogleFonts.poppins(fontSize: 14),
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
