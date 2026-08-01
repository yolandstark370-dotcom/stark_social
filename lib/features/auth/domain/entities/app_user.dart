class AppUser {
  final String uid;
  final String email;
  final String username;
  final String fullName;
  final String? photoUrl;

  const AppUser({
    required this.uid,
    required this.email,
    required this.username,
    required this.fullName,
    this.photoUrl,
  });
}