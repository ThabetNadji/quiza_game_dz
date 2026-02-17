import 'package:google_sign_in/google_sign_in.dart';

class GoogleSingInApi {
  static final _googleSignIn = GoogleSignIn(
    serverClientId:
        '207003889011-pe423vg05n02p93c9o4hmq53a5v4n20q.apps.googleusercontent.com',
  );
  static Future<GoogleSignInAccount?> login() => _googleSignIn.signIn();
  static Future logout() => _googleSignIn.disconnect();
}
