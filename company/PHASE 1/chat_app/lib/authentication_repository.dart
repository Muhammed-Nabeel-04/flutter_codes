import 'dart:io';

import 'package:chat_app/data_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:path_provider/path_provider.dart';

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
    required String username,
    required String role,
    required File image,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailAddress,
            password: password,
          );
      final uid = credential.user!.uid;

      final dir = await getApplicationDocumentsDirectory();
      final saved = await image.copy('${dir.path}/profile_$uid.jpg');

      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .set(
            UserModel(
              id: uid,
              role: role,
              username: username,
              photoPath: saved.path,
            ).toMap(),
          );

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
}
