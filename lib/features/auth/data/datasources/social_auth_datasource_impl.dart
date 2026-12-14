import 'package:finora/core/error/exceptions.dart' hide AuthException;
import 'package:finora/core/network/supabase/auth_client_impl.dart';
import 'package:finora/features/auth/data/datasources/social_auth_datasource.dart';
import 'package:finora/features/auth/data/models/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/network/supabase/auth_client.dart';

class SocialAuthDatasourceImpl extends SocialAuthDatasource {
  final AuthClient _authClient;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  bool _isInitialized = false;


  SocialAuthDatasourceImpl(this._authClient);

  Future<void> _ensureInitialized() async {
    if (_isInitialized) return;

    await _googleSignIn.initialize(
        serverClientId: '' //TODO: add server client id,
    );
    _isInitialized = true;
  }


  @override
  Future<void> signInWithFacebook() async {
    try {
      await _authClient.signInWithOAuth(
        OAuthProvider.facebook,
        '', //TODO: add callback url,
      );
    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to sign in with Facebook: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      await _ensureInitialized();
      final googleUser = await _googleSignIn.authenticate();
      final idToken = googleUser.authentication.idToken;

      if (idToken == null) {
        throw ServerException('Failed to get Google ID token');
      }

      final response = await _authClient.signInWithIdToken(
          idToken: idToken, provider: OAuthProvider.google);

      if (response.user == null) {
        throw AuthException('Google sign-in failed: no user returned');
      }
      return UserModel.fromSupabaseUser(response.user!);

    } on AuthException {
      rethrow;
    } catch (e) {
      throw ServerException('Failed to sign in with Facebook: ${e.toString()}');
    }
  }
}
