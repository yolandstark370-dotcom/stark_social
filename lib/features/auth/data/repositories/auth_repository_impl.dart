import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/app_user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Future<AppUser?> signIn(
    String email,
    String password,
  ) async {
    final credential = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;
    if (user == null) return null;

    return AppUser(
      uid: user.uid,
      email: user.email ?? '',
    );
  }

  @override
  Future<AppUser?> register(
    String email,
    String password, {
    required String username,
    required String fullName,
  }) async {
    // 1. Création du compte dans Firebase Auth
    final credential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;
    if (user == null) return null;

    // 2. Préparation du modèle Firestore
    final userModel = AppUserModel(
      uid: user.uid,
      email: user.email ?? email,
      username: username,
      fullName: fullName,
    );

    // 3. Enregistrement des informations du profil dans Firestore
    await firestore
        .collection("users")
        .doc(user.uid)
        .set(userModel.toMap());

    // 4. Retour de l'utilisateur créé
    return AppUser(
      uid: user.uid,
      email: user.email ?? '',
    );
  }

  @override
  Future<void> signOut() async {
    await auth.signOut();
  }
}