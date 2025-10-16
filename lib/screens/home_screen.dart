import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {


  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();


  Future<String?> signIn({
    required String email,
    required String password,

  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return null;
    } on FirebaseAuthException catch (e){
      return _handleAuthExecption(e);
    }
  }

  String _handleAuthExecption (FirebaseAuthException e){
    switch (e.code){
      case 'user-not-found':
        return 'No user found with this email';
      case 'wrong password provided':
      case 'email already im-use':
        return 'An account already exists with this email';
      case 'invalid email':
        return 'The email address is invalid';
      case 'weak password':
        return 'the password is too weak';
      case 'Operation is not allowed':
        return 'Operation is not allowed. please Contact chat-gpt';
      case 'user-disabled':
        return 'this user account has been disabled';
      default:
        return 'An error occured.Please try again!';

    }
  }


}

