//import 'dart:io';

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

import '/models/auth/m_account_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ControllerAuth {
  ModelAccountUser dataUser = ModelAccountUser();

  //==========================
  setMessage(BuildContext context, String str) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(str)));
  }

  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
//================register
  //================ Login ================
  Future<bool> login(BuildContext context, ModelAccountUser d_user) async {
    try {
      if (d_user.email == null || d_user.pass == null) {
        setMessage(context, "البريد الإلكتروني وكلمة المرور مطلوبان");
        return false;
      }

     final UserCredential userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: d_user.email!,
        password: d_user.pass!,
      );

      if (userCredential.user != null) {

          Future.delayed(Duration.zero, () {
        Navigator.pushReplacementNamed(context, '/home');
      });
        return true; // Login successful
      } else {
        setMessage(context, "فشل تسجيل الدخول");
        return false; // Login failed
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage = "حدث خطأ أثناء تسجيل الدخول";
      if (e.code == 'user-not-found') {
        errorMessage = "البريد الإلكتروني غير مسجل";
      } else if (e.code == 'wrong-password') {
        errorMessage = "كلمة المرور غير صحيحة";
      } else if (e.code == 'invalid-email') {
        errorMessage = "البريد الإلكتروني غير صالح";
      }
      setMessage(context, errorMessage);
      return false;
    } catch (e) {
      setMessage(context, e.toString());
      return false;
    }
  }

  //================ Register ================
  Future<bool> register(BuildContext context, ModelAccountUser duser) async {
    try {
      if (duser.email == null || duser.pass == null || duser.userName == null) {
        setMessage(context, "جميع الحقول مطلوبة");
        return false;
      }

      // Step 1: Create user in Firebase Authentication
      final UserCredential userCredential =
          await _firebaseAuth.createUserWithEmailAndPassword(
        email: duser.email!,
        password: duser.pass!,
      );

      if (userCredential.user != null) {
        // Step 2: Update user's display name
        await userCredential.user?.updateDisplayName(duser.userName);

        // Step 3: Get the user's unique ID
       final String userId = userCredential.user!.uid;

        // Step 4: Save user data to Firestore
        await _firebaseFirestore.collection('users').doc(userId).set({
          'userId': userId,
          'userName': duser.userName,
          'email': duser.email,
          'createdAt': FieldValue.serverTimestamp(),
        });

        // Step 5: Navigate to the home page
        Navigator.of(context).pushReplacementNamed('/home');

        return true; // Registration successful
      } else {
        setMessage(context, "فشل إنشاء الحساب");
        return false; // Registration failed
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage = "حدث خطأ أثناء التسجيل";
      if (e.code == 'email-already-in-use') {
        errorMessage = "البريد الإلكتروني مستخدم مسبقًا";
      } else if (e.code == 'weak-password') {
        errorMessage = "كلمة المرور ضعيفة";
      } else if (e.code == 'invalid-email') {
        errorMessage = "البريد الإلكتروني غير صالح";
      }
      setMessage(context, errorMessage);
      return false;
    } catch (e) {
      setMessage(context, e.toString());
      return false;
    }
  }
}
  // Future<bool> login(BuildContext context, ModelAccountUser d_user) async {
  //   try {
  //     UserCredential userCredential =
  //         await _firebaseAuth.signInWithEmailAndPassword(
  //             email: d_user.email!, password: d_user.pass!);
   
  //     if (userCredential.user != null) {
  //       return true;
  //     } else {
  //       return false;
  //     }
  //   } catch (e) {
  //     setMessage(context, e.toString());
  //     return false;
  //   }
  // }

  // ///===============login
  // Future<bool> register(BuildContext context, ModelAccountUser duser) async {
  //   try {
  //     final UserCredential userCredential =
  //         await _firebaseAuth.createUserWithEmailAndPassword(
  //             email: duser.email!, password: duser.pass!);

  //     if (userCredential.user != null) {
  //       await userCredential.user?.updateDisplayName(duser.userName);

  //       // Step 4: Get the user's unique ID
  //       String userId = userCredential.user!.uid;

  //       await _firebaseFirestore.collection('users').doc(userCredential.user!.uid).set(duser.toMap());

          // 'userId': userId,
          // 'userName': duser.userName,
          // 'email': duser.email,
          // 'createdAt': FieldValue.serverTimestamp(),
        
        //    Map<String, dynamic> userData = {
        //   'name': duser.userName,
        //   'email': duser.email,
        //   'createdAt': FieldValue.serverTimestamp(),
        // };

        // // Step 6: Store the user data in Firestore
        // await FirebaseFirestore.instance
        //     .collection('users')
        //     .doc(userId)
        //     .set(userData);

  //       return true;
  //     } else {
  //       return false;
  //     }
  //   } catch (e) {
  //     setMessage(context, e.toString());
  //     return false;
  //   }
  // }

  ///
  ///

  // void restPass(BuildContext context, String email) {
  //   try {
  //     _firebaseAuth.sendPasswordResetEmail(email: email);
  //     //====
  //   } catch (error) {
  //     setMessage(context, error.toString());
  //   }
  // }

//===================login
//   Future<bool> login(BuildContext context, ModelAccountUser d_user) async {
//     try {
//       UserCredential userCredential =
//           await firebaseAuth.signInWithEmailAndPassword(
//               email: d_user.email!, password: d_user.pass!);

//       if (userCredential.user != null) {
//         return true;
//       } else {
//         return false;
//       }
//     } catch (e) {
//       setMessage(context, e.toString());
//       return false;
//     }
//   }

// //  reset password

//   void restPass(BuildContext context, String email) {
//     try {
//       firebaseAuth.sendPasswordResetEmail(email: email);
//       //====
//     } catch (error) {
//       setMessage(context, error.toString());
//     }
//   }

/*

// show message
  setMessage(BuildContext context, String str) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(str)));
  }

  //-----------------------firebase-------------
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  Future<bool> register(BuildContext context, ModelAccountUser d_user) async {
    try {
      UserCredential userCredential =
          await firebaseAuth.createUserWithEmailAndPassword(
              email: d_user.email!, password: d_user.pass!);

      if (userCredential.user != null) {
        userCredential.user?.updateDisplayName(d_user.userName);

        return true;
      } else {
        return false;
      }

      //==
    } on SocketException {
      setMessage(context, UtilsLangKey.noInternet.tr());
      return false;
      //
    } on FirebaseAuthException catch (error) {
      //
      setMessage(context, error.toString());
      return false;
    } catch (error) {
      setMessage(context, error.toString());
      return false;
    }
  } //end register

  //==========================login
  Future<bool> login(BuildContext context, ModelAccountUser d_user) async {
    try {
      UserCredential userCredential =
          await firebaseAuth.signInWithEmailAndPassword(
              email: d_user.email!, password: d_user.pass!);

      if (userCredential.user != null) {
        return true;
      } else {
        return false;
      }

      //==
    } on SocketException {
      setMessage(context, UtilsLangKey.noInternet.tr());
      return false;
      //
    } on FirebaseAuthException catch (error) {
      //
      setMessage(context, error.toString());
      return false;
    } catch (error) {
      setMessage(context, error.toString());
      return false;
    }
  } //end login

  ///=====================restPass

  void restPass(BuildContext context, String email) {
    try {
      firebaseAuth.sendPasswordResetEmail(email: email);
      //====
    } on SocketException {
      setMessage(context, UtilsLangKey.noInternet.tr());

      //
    } on FirebaseAuthException catch (error) {
      //
      setMessage(context, error.toString());
    } catch (error) {
      setMessage(context, error.toString());
    }
  }
*/
