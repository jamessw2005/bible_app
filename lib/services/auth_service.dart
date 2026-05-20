import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {

  static final _supabase =
      Supabase.instance.client;

  static Future signInWithGoogle() async {

    await _supabase.auth.signInWithOAuth(
      OAuthProvider.google,
      // redirectTo: 'com.example.bible_app://login-callback',
    );

  }

  static Future signOut() async {

    await _supabase.auth.signOut();

  }

  static User? get currentUser =>
      _supabase.auth.currentUser;

}