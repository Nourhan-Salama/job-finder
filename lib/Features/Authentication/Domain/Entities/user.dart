class User {
  final String id;
  final String name;
  final String email;
  final String token;
  final String? profileImage; 
  final AuthProvider provider;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
    this.profileImage,
    required this.provider,
  });
}
enum AuthProvider {
  email,    // Normal email/password login
  google,   // Google Sign-In
  
}
