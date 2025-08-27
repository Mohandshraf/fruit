import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthServices {
  Future<User?> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      if (credential.user == null) {
        throw Exception("User creation failed");
      }
      return credential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw Exception("Weak Password");
      } else if (e.code == 'email-already-in-use') {
        throw Exception("The account already exists for that email");
      } else {
        throw Exception("Error: ${e.message}");
      }
    }
  }

  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user == null) {
        throw Exception("User not found after sign-in");
      }

      return credential.user;
    } on FirebaseAuthException catch (e) {
      log("FirebaseAuthException: ${e.code}");
      if (e.code == "user-not-found") {
        throw Exception("البريد الالكتروني غير صحيح");
      } else if (e.code == "wrong-password") {
        throw Exception("الرقم السري غير صحيح");
      } else if (e.code == "network-request-failed") {
        throw Exception("تأكد من اتصالك بالانترنت");
      } else {
        throw Exception("Error: ${e.message}");
      }
    }
  }

 

Future<User?> signInWithGoogle() async {
  try {
    // ✅ 1. تسجيل الدخول بحساب جوجل
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) {
      print("User canceled sign-in.");
      return null; // ✅ رجع null عشان مايحصلش خطأ
    }

    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    // ✅ 2. تسجيل الدخول في Firebase
    UserCredential userCredential =
        await FirebaseAuth.instance.signInWithCredential(credential);

    User? user = userCredential.user;

    // ✅ 3. لو المستخدم موجود خزّن بياناته في Firestore
    if (user != null) {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'name': user.displayName,
        'email': user.email,
        'photoUrl': user.photoURL,
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)); // ✅ merge = لو موجود يحدث فقط

      print("✅ User data saved to Firestore: ${user.email}");
    }

    return user; // ✅ رجّع المستخدم
  } catch (e) {
    print("🔥 Error during sign-in or saving data: $e");
    return null; // ✅ لو حصل خطأ رجع null
  }
}

  Future<User?> signInWithFacebook() async {
    try {
      final loginResult = await FacebookAuth.instance.login();
      if (loginResult.accessToken == null) {
        throw Exception("Facebook login failed");
      }

      final facebookAuthCredential =
          FacebookAuthProvider.credential(loginResult.accessToken!.tokenString);

      final userCredential = await FirebaseAuth.instance
          .signInWithCredential(facebookAuthCredential);

      if (userCredential.user == null) {
        throw Exception("Facebook Sign-In failed: No user returned");
      }

      return userCredential.user;
    } catch (e) {
      throw Exception("Facebook Sign-In error: $e");
    }
  }
}
