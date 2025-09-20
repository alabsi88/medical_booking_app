// 
import 'package:cloud_firestore/cloud_firestore.dart';

class ModelAccountUser {
   String? userId;
  String? email;
  String? pass;
  String? userName;

  ModelAccountUser({this.userId ,this.email, this.pass, this.userName});

  // Convert Firestore document to ModelAccountUser
  factory ModelAccountUser.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ModelAccountUser(
      userId : doc.id ,
      email: data['email'],
      userName: data['userName'],
    );
  }

  // Convert model to map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'userName': userName,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  void setEmail(String? value) => email = value;
  void setPass(String? value) => pass = value;
  void setUserName(String? value) => userName = value;

  @override
  String toString() =>
      'ModelAccountUser(email: $email, pass: $pass, userName: $userName)';
}