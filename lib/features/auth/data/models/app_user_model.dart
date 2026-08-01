import 'package:cloud_firestore/cloud_firestore.dart';

class AppUserModel {
  final String uid;
  final String email;
  final String username;
  final String fullName;
  final String bio;
  final bool verified;
  final int followers;
  final int following;
  final int posts;
  final DateTime createdAt;

  AppUserModel({
    required this.uid,
    required this.email,
    required this.username,
    required this.fullName,
    this.bio = '',
    this.verified = false,
    this.followers = 0,
    this.following = 0,
    this.posts = 0,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  /// Conversion de l'objet Dart vers une Map pour Firestore
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'username': username,
      'fullName': fullName,
      'bio': bio,
      'verified': verified,
      'followers': followers,
      'following': following,
      'posts': posts,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  /// Conversion d'une Map/DocumentSnapshot Firestore vers l'objet Dart
  factory AppUserModel.fromMap(Map<String, dynamic> map) {
    return AppUserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      username: map['username'] ?? '',
      fullName: map['fullName'] ?? '',
      bio: map['bio'] ?? '',
      verified: map['verified'] ?? false,
      followers: map['followers'] ?? 0,
      following: map['following'] ?? 0,
      posts: map['posts'] ?? 0,
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }
}