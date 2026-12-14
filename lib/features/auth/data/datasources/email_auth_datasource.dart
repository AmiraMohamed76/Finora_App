import 'package:finora/features/auth/data/models/user_model.dart';

abstract class EmailAuthDatasource {
  Future<UserModel> signUpWithEmail({required String email, required String password, required String name});
  Future<UserModel> signInWithEmail({required String email, required String password});
  Future<void> updatePassword({required String password});
  Future<void> resetPassword({required String email});
  Future<UserModel> verifyPasswordResetOtp({required String email, required String otp});

}