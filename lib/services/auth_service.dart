// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   // تسجيل الدخول
//   Future<User?> signIn(
//       String email, String password, BuildContext context) async {
//     try {
//       UserCredential result = await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return result.user;
//     } on FirebaseAuthException catch (e) {
//       if (context.mounted) {
//         _showErrorSnackbar(context, _getErrorMessage(e.code));
//       }
//       return null;
//     }
//   }

//   // إنشاء حساب
//   Future<User?> signUp(
//       String email, String password, String name , BuildContext context) async {
//     try {
//       UserCredential result = await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return result.user;
//     } on FirebaseAuthException catch (e) {
//       if (context.mounted) {
//         _showErrorSnackbar(context, _getErrorMessage(e.code));
//       }
//       return null;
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
