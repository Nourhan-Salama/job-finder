// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:job_finder/Core/Errors/exceptions.dart';

// class GoogleAuthDataSource {
//   final GoogleSignIn _googleSignIn = GoogleSignIn(
//     scopes: ['email', 'profile'],
//   );
  
//   Future<GoogleSignInAccount?> signIn() async {
//     try {
//       // Show Google Sign-In popup
//       final GoogleSignInAccount? account = await _googleSignIn.signIn();
      
//       if (account == null) {
//         // User cancelled sign-in
//         throw CancelledException('Google Sign-In was cancelled');
//       }
      
//       return account;
      
//     } catch (e) {
//       if (e is CancelledException) {
//         rethrow;
//       }
//       throw NetworkException('Failed to sign in with Google');
//     }
//   }
  
//   Future<void> signOut() async {
//     try {
//       await _googleSignIn.signOut();
//     } catch (e) {
//       throw CacheException('Failed to sign out from Google');
//     }
//   }
  
//   Future<GoogleSignInAccount?> getCurrentUser() async {
//     return _googleSignIn.currentUser;
//   }
// }