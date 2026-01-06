import 'package:cloud_firestore/cloud_firestore.dart';

class Studentmodel {
  String uid;
  String profileImageUrl;
  String name;
  String email;
  String Mobile;
  String College;
  String course;

  Studentmodel({
    required this.uid,
    required this.profileImageUrl,
    required this.name,
    required this.email,
    required this.Mobile,
    required this.College,
    required this.course,
  });
  
    factory Studentmodel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Studentmodel(
      uid: data['uid'] ?? '',
      profileImageUrl: data['profileImageUrl'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      Mobile: data['mobile'] ?? '',
      College: data['college'] ?? '',
      course: data['course'] ?? '',
    );
  }

}
