import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSign{
 static final auth = FirebaseAuth.instance ;

  static Future<UserCredential?>loginWithGoolge()async{
    try{
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if(googleUser == null)return null ;
      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      final userCredential = await auth.signInWithCredential(credential);
      return userCredential;
    }catch(e){
      print("no data in $e");
      return null ;
    }
  }
 static Future<void> signOut() async {
   await GoogleSignIn().signOut();
   await auth.signOut();
 }
}