import 'dart:io';
// import 'dart:nativewrappers/_internal/vm/lib/developer.dart';
import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:preplink/models/StudentModel.dart';

class StudentController {
  FirebaseStorage firebaseStorage = FirebaseStorage.instance;
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  Future<void> uploadImage({
    required String fileName,
    required File selectedFile,
  }) async {
    log("Upload Image to Firebase");
    await firebaseStorage.ref().child(fileName).putFile(selectedFile);
  }

  Future<String> downloadImage({required String fileName}) async {
    log("DOWNLOAD IMAGE");
    String url = await firebaseStorage.ref().child(fileName).getDownloadURL();
    return url;
  }

  Future<void> addData({required Map<String, dynamic> data}) async {
    log("ADD DATA TO STORE");
    await firebaseFirestore
        .collection("StudentInfo")
        .doc(data['uid'])
        .set(data);
  }

  Future<List<Studentmodel>> getData() async {
    log("GET DATA FROM FIRESOTRE");
    List<Studentmodel> tempList = [];

    QuerySnapshot querySnapshot =
        await firebaseFirestore.collection("StudentInfo").get();

    log("FIREBASE DATBASE LIST: ${querySnapshot.docs.length}");

    for (int i = 0; i < querySnapshot.docs.length; i++) {
      Studentmodel studentmodel = Studentmodel(
        uid: querySnapshot.docs[i]['uid'],
        profileImageUrl: querySnapshot.docs[i]['profileImageUrl'],
        name: querySnapshot.docs[i]['name'],
        email: querySnapshot.docs[i]['email'],
        Mobile: querySnapshot.docs[i]['Mobile'],
        College: querySnapshot.docs[i]['College'],
        course: querySnapshot.docs[i]['course'],
      );
      tempList.add(studentmodel);
    }
    return tempList;
  }
}
