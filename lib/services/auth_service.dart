import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth auth = FirebaseAuth.instance;
  Future<UserCredential>signup(String email ,String password)async{
    final UserCredential signupCredential = await auth.createUserWithEmailAndPassword(email: email, password: password);
    return signupCredential;
  }

  Future<UserCredential>login(String email,String password) async{
    final UserCredential logincredential = await auth.signInWithEmailAndPassword(email: email, password: password);
    return logincredential;
  }

  Future<void>logout()async{
    await auth.signOut();
  }
}