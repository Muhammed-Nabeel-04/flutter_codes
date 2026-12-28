import 'dart:developer';

import 'package:campus/features/Auth/data/models/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthenticationRepository {
  Future<UserCredential> login({
    required String emailAddress,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailAddress,
        password: password,
      );

      return credential;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw ('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        throw ('Wrong password provided for that user.');
      } else if (e.code == 'invalid-credential') {
        throw 'Invalid email or Password';
      }

      throw e.message ?? 'Sign in failed';
    } catch (e) {
      throw e.toString();
    }
  }

  Future<UserCredential> signUp({
    required String emailAddress,
    required String password,
    required String role,
    required String? userName,
    required String name,
    required String? claas,
    required String? rollNum,
    required String? phone,
    required String? image,
    required String? studentId,
    required bool isProfileFilled,
    required String? subject
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailAddress,
            password: password,
          );

      // ------------------------------------------------------ creating collection users
      final uuid = credential.user!.uid;
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uuid)
          .set(
            UserModel(
              id: uuid,
              email: emailAddress,
              role: role,
              userName: userName,
              name: name,
              claas: claas,
              rollNum: rollNum,
              phone: phone,
              image: image,
              studentId : studentId,
              isProfileFilled: isProfileFilled,
              subject: subject,
            ).toMap(),
           
          );
      // ------------------------------------------------------

      return credential;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw ('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        throw ('The account already exists for that email.');
      }

      throw e.message ?? 'Sign up failed';
    } catch (e) {
      // print(e);
      throw e.toString();
    }
  }

  Future<UserCredential> signInWithGoogle(String? role) async {
    try {
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final googlecredential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(googlecredential);

      //------------------------------------------------ creating collection users
      final User? user = userCredential.user;

      if (user != null) {
        final uuid = user.uid;
        final userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(uuid)
            .get();
        // final docSnapshot = await userDoc.get();

        if (!userDoc.exists) {
          log('user exixst');
          final emailAddress = user.email ?? googleUser.email;

          await FirebaseFirestore.instance
              .collection('users')
              .doc(uuid)
              .set(
                UserModel(
                  id: uuid,
                  email: emailAddress,
                  role: role!,
                  userName: userCredential.user!.displayName!,
                  name: user.displayName!,
                  claas: null,
                  rollNum: null,
                  phone: null,
                  image: userCredential.user!.photoURL,
                  studentId: null,
                  isProfileFilled: false,
                  subject: null,
                ).toMap(),
              );
        }
        log('message');
      }
      //------------------------------------------------

      // Once signed in, return the UserCredential
      // return await FirebaseAuth.instance.signInWithCredential(googlecredential);
      return userCredential;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw 'Sign in cancelled';
      }
      throw 'Google sign in failed';
    } on FirebaseException catch (e) {
      throw e.message ?? 'Google sign in failed';
    }
  }

  Future<void> signOut() async {
    try {
      // await GoogleSignIn.instance.initialize();
      // await GoogleSignIn.instance.disconnect();
      await GoogleSignIn.instance.signOut();
      await FirebaseAuth.instance.signOut();
    } on GoogleSignInException catch (e) {
      throw 'Google signout failed ${e.description}';
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Firebase signout failed';
    } catch (e) {
      throw 'Sign out failed $e';
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      log(e.toString());
      rethrow;
    }
  }
}
