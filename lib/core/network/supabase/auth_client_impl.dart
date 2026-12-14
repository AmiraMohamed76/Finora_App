import 'package:finora/core/network/supabase/auth_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthClientImpl extends AuthClient {
  final GoTrueClient _client;

  AuthClientImpl(this._client);

  @override
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    return await _client.signUp(
      email: email,
      password: password,
      data: {'name': name},
    );
  }

  @override
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await _client.signInWithPassword(email: email, password: password);
  }

  @override
  Future<void> resetPasswordForEmail({required String email}) async {
    await _client.resetPasswordForEmail(email);
  }

  @override
  Future<AuthResponse> verifyPasswordResetOtp({
    required String email,
    required String otp,
  }) async {
    return await _client.verifyOTP(
      email: email,
      token: otp,
      type: OtpType.recovery,
    );
  }

  @override
  Future<UserResponse> updatePassword({required String password}) async {
    return await _client.updateUser(UserAttributes(password: password));
  }

  @override
  Future<AuthResponse> signInWithIdToken({
    required String idToken,
    required OAuthProvider provider,
  }) async {
    return await _client.signInWithIdToken(
      provider: provider,
      idToken: idToken,
    );
  }

  @override
  Future<bool> signInWithOAuth(
    OAuthProvider provider,
    String callbackUrl,
  ) async {
    return await _client.signInWithOAuth(
      provider,
      redirectTo: callbackUrl,
      authScreenLaunchMode: LaunchMode.externalApplication,
    );
  }
}
