class AppUser {
  final String id;
  final String email;
  final String displayName;
  final String role;
  final String? photoURL;


  AppUser({required this.id, required this.email, required this.displayName, required this.role, this.photoURL});
}