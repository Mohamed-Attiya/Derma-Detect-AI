import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/core/errors/exceptions.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  });
  Future<UserModel> getCurrentUser();
  Future<void> signOut();
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl(this.firebaseAuth, this.firestore);

  @override
  Future<UserModel> login(String email, String password) async {
    try {
      final credential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user == null) throw ServerException("User is null");
      return await _getUserData(credential.user!.uid);
    } on FirebaseAuthException catch (e) {
      throw ServerException(e.message ?? "Authentication failed");
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final credential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (credential.user == null) throw ServerException("Registration failed");
      
      final userModel = UserModel(
        id: credential.user!.uid,
        email: email,
        name: name,
        phone: phone,
      );
      
      await _saveUserToFirestore(userModel);
      return userModel;
    } on FirebaseAuthException catch (e) {
      throw ServerException(e.message ?? "Registration failed");
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> getCurrentUser() async {
    final user = firebaseAuth.currentUser;
    if (user == null) throw ServerException("No user logged in");
    return await _getUserData(user.uid);
  }

  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut();
  }

  Future<void> _saveUserToFirestore(UserModel user) async {
    await firestore.collection('users').doc(user.id).set(user.toMap());
  }

  Future<UserModel> _getUserData(String uid) async {
    final doc = await firestore.collection('users').doc(uid).get();
    if (!doc.exists) throw ServerException("User data not found");
    return UserModel.fromDocument(doc);
  }
}
