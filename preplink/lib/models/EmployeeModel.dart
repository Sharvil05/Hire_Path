import 'package:cloud_firestore/cloud_firestore.dart';

class EmployeeModel {
  String uid;
  String profileImageUrl;
  String name;
  String email;
  String mobile;
  String company;
  String role;
  // String joiningLetterUrl;
  bool isVerified;

  EmployeeModel({
    required this.uid,
    required this.profileImageUrl,
    required this.name,
    required this.email,
    required this.mobile,
    required this.company,
    required this.role,
    // required this.joiningLetterUrl,
    required this.isVerified,
  });

  
  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "profileImageUrl": profileImageUrl,
      "name": name,
      "email": email,
      "mobile": mobile,
      "company": company,
      "role": role,
      // "joiningLetterUrl": joiningLetterUrl,
      "isVerified": isVerified,
      "createdAt": FieldValue.serverTimestamp(),
    };
  }
}
