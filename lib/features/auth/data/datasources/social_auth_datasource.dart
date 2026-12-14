import 'package:finora/features/auth/data/models/user_model.dart';

abstract class SocialAuthDatasource {

  Future<UserModel> signInWithGoogle();
  Future<void> signInWithFacebook();

}