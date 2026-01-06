// // import 'package:cloud_firestore/cloud_firestore.dart';

// // class PostModel {
// //   final String company;
// //   final String package;
// //   final String description;
// //   final List<String> technical;
// //   final List<String> hr;
// //   final List<String> aptitude;
// //   final String? pdfPath;
// //   final List<String> images;

// //   PostModel({
// //     required this.company,
// //     required this.package,
// //     required this.description,
// //     required this.technical,
// //     required this.hr,
// //     required this.aptitude,
// //     this.pdfPath,
// //     required this.images,
// //   });

// //   // 👇 Add this method
// //   Map<String, dynamic> toMap() => {
// //         'company': company,
// //         'package': package,
// //         'description': description,
// //         'technical': technical,
// //         'hr': hr,
// //         'aptitude': aptitude,
// //         'pdfUrl': pdfPath,
// //         'images': images,
// //         'timestamp': FieldValue.serverTimestamp(),
// //       };
// // }
// import 'package:cloud_firestore/cloud_firestore.dart';

// class PostModel {

//   final String company;
//   final String package;
//   final String description;
//   final List<String> technical;
//   final List<String> hr;
//   final List<String> aptitude;
//   final String? pdfPath;
//   final List<String> images;
//   final int likes;
//   final int views;
//   final double rating;

//   PostModel({

//     required this.company,
//     required this.package,
//     required this.description,
//     required this.technical,
//     required this.hr,
//     required this.aptitude,
//     this.pdfPath,
//     required this.images,
//     this.likes = 0,
//     this.views = 0,
//     this.rating = 0.0,
//   });
//   Map<String, dynamic> toMap() {
//   return {
//     'company': company,
//     'package': package,
//     'description': description,
//     'technical': technical,
//     'hr': hr,
//     'aptitude': aptitude,
//     'pdfUrl': pdfPath,
//     'images': images,
//     'likes': likes,
//     'views': views,
//     'rating': rating,
//     'timestamp': FieldValue.serverTimestamp(),
//   };
// }

//   factory PostModel.fromDocument(DocumentSnapshot doc) {
//     final data = doc.data() as Map<String, dynamic>;
//     return PostModel(
  
//       company: data['company'] ?? '',
//       package: data['package'] ?? '',
//       description: data['description'] ?? '',
//       technical: List<String>.from(data['technical'] ?? []),
//       hr: List<String>.from(data['hr'] ?? []),
//       aptitude: List<String>.from(data['aptitude'] ?? []),
//       pdfPath: data['pdfUrl'],
//       images: List<String>.from(data['images'] ?? []),
//       likes: data['likes'] ?? 0,
//       views: data['views'] ?? 0,
//       rating: (data['rating'] ?? 0).toDouble(),
//     );
//   }
// // }
// import 'package:cloud_firestore/cloud_firestore.dart';

// class PostModel {
//   final String? uid; // 👈 optional now
//   final String company;
//   final String package;
//   final String description;
//   final List<String> technical;
//   final List<String> hr;
//   final List<String> aptitude;
//   final String? pdfPath;
//   final List<String> images;
//   final int likes;
//   final int views;
//   final double rating;
//   final Timestamp timestamp;

//   PostModel({
//     this.uid, // 👈 optional to keep old code valid
//     required this.company,
//     required this.package,
//     required this.description,
//     required this.technical,
//     required this.hr,
//     required this.aptitude,
//     this.pdfPath,
//     required this.images,
//     this.likes = 0,
//     this.views = 0,
//     this.rating = 0.0,
//   });

//   Map<String, dynamic> toMap() {
//     return {
//       if (uid != null) 'uid': uid, // 👈 only add if available
//       'company': company,
//       'package': package,
//       'description': description,
//       'technical': technical,
//       'hr': hr,
//       'aptitude': aptitude,
//       'pdfUrl': pdfPath,
//       'images': images,
//       'likes': likes,
//       'views': views,
//       'rating': rating,
//       'timestamp': FieldValue.serverTimestamp(),
//     };
//   }

//   factory PostModel.fromDocument(DocumentSnapshot doc) {
//     final data = doc.data() as Map<String, dynamic>;
//     return PostModel(
//       uid: data['uid'], // 👈 may be null for old posts
//       company: data['company'] ?? '',
//       package: data['package'] ?? '',
//       description: data['description'] ?? '',
//       technical: List<String>.from(data['technical'] ?? []),
//       hr: List<String>.from(data['hr'] ?? []),
//       aptitude: List<String>.from(data['aptitude'] ?? []),
//       pdfPath: data['pdfUrl'],
//       images: List<String>.from(data['images'] ?? []),
//       likes: data['likes'] ?? 0,
//       views: data['views'] ?? 0,
//       rating: (data['rating'] ?? 0).toDouble(),
//     );
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  final String? uid;
  final String company;
  final String package;
  final String description;
  final List<String> technical;
  final List<String> hr;
  final List<String> aptitude;
  final String? pdfPath;
  final List<String> images;
  final int likes;
  final int views;
  final double rating;
  final Timestamp timestamp;

  PostModel({
    this.uid,
    required this.company,
    required this.package,
    required this.description,
    required this.technical,
    required this.hr,
    required this.aptitude,
    this.pdfPath,
    required this.images,
    this.likes = 0,
    this.views = 0,
    this.rating = 0.0,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      if (uid != null) 'uid': uid,
      'company': company,
      'package': package,
      'description': description,
      'technical': technical,
      'hr': hr,
      'aptitude': aptitude,
      'pdfUrl': pdfPath,
      'images': images,
      'likes': likes,
      'views': views,
      'rating': rating,
      'timestamp': FieldValue.serverTimestamp(),
    };
  }

  factory PostModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PostModel(
      uid: data['uid'],
      company: data['company'] ?? '',
      package: data['package'] ?? '',
      description: data['description'] ?? '',
      technical: List<String>.from(data['technical'] ?? []),
      hr: List<String>.from(data['hr'] ?? []),
      aptitude: List<String>.from(data['aptitude'] ?? []),
      pdfPath: data['pdfUrl'],
      images: List<String>.from(data['images'] ?? []),
      likes: data['likes'] ?? 0,
      views: data['views'] ?? 0,
      rating: (data['rating'] ?? 0).toDouble(),
      timestamp: data['timestamp'] ?? Timestamp.now(),
    );
  }
}
