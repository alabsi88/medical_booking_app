// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   // تسجيل الدخول
//   Future<User?> signIn(
//       String email, String password, BuildContext context) async {
//     try {
//       // تسجيل الدخول باستخدام Firebase Authentication
//       UserCredential result = await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );

//       User? user = result.user;

//       if (user != null) {
//         // جلب بيانات المستخدم من Firestore
//         DocumentSnapshot userDoc = await FirebaseFirestore.instance
//             .collection('users')
//             .doc(user.uid)
//             .get();

//         if (userDoc.exists) {
//           // تحويل بيانات Firestore إلى Map<String, dynamic>
//           Map<String, dynamic> userData =
//               userDoc.data() as Map<String, dynamic>;

//           // طباعة البيانات أثناء التصحيح
//           debugPrint("User Data from Firestore: $userData");

//           // تأكد من أنك تستخدم نوع البيانات الصحيح عند إرجاعها
//           return user;
//         } else {
//           debugPrint("No user data found in Firestore!");
//         }
//       }

//       return user;
//     } on FirebaseAuthException catch (e) {
//       if (context.mounted) {
//         _showErrorSnackbar(context, _getErrorMessage(e.code));
//       }
//       return null;
//     } catch (e) {
//       debugPrint("Unknown error: $e");
//       return null;
//     }
//   }

//   // إنشاء حساب
//   Future<void> signUp({
//     required String name,
//     required String email,
//     required String password,
//   }) async {
//     try {
//       // إنشاء حساب في Firebase Authentication
//       final userCredential = await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       String userId = userCredential.user!.uid;

//       // البيانات التي سيتم تخزينها في Firestore
//       Map<String, dynamic> userData = {
//         'name': name,
//         'email': email,
//         'createdAt': FieldValue.serverTimestamp(),
//          };

//       // إضافة بيانات المستخدم إلى Firestore
//       await FirebaseFirestore.instance
//           .collection('users')
//           .doc(userId)
//           .set(userData);

//       debugPrint("User registered successfully: $userData");
//     } catch (e) {
//       debugPrint("Error in signUp: ${e.toString()}");
//       throw Exception('حدث خطأ أثناء التسجيل: ${e.toString()}');
//     }
//   }

//   // إرسال رابط استعادة كلمة المرور
//   Future<void> sendPasswordResetEmail(
//       String email, BuildContext context) async {
//     try {
//       await _auth.sendPasswordResetEmail(email: email);
//       _showSuccessSnackbar(context, 'تم إرسال الرابط إلى بريدك الإلكتروني');
//     } on FirebaseAuthException catch (e) {
//       if (context.mounted) {
//         _showErrorSnackbar(context, _getErrorMessage(e.code));
//       }
//     }
//   }

//   // معالجة الأخطاء
//   String _getErrorMessage(String code) {
//     switch (code) {
//       case 'user-not-found':
//         return 'الحساب غير موجود';
//       case 'wrong-password':
//         return 'كلمة المرور خاطئة';
//       case 'email-already-in-use':
//         return 'البريد مستخدم مسبقاً';
//       case 'weak-password':
//         return 'كلمة المرور ضعيفة';
//       default:
//         return 'حدث خطأ غير متوقع';
//     }
//   }

//   void _showErrorSnackbar(BuildContext context, String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message), backgroundColor: Colors.red),
//     );
//   }

//   void _showSuccessSnackbar(BuildContext context, String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message), backgroundColor: Colors.green),
//     );
//   }
// }
