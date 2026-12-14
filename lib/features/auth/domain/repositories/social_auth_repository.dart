import 'package:dartz/dartz.dart';
import 'package:finora/core/error/failures.dart';
import 'package:finora/features/auth/domain/models/user_entity.dart';

abstract class SocialAuthRepository {
  Future<Either<Failure, UserEntity>> signInWithGoogle();
  Future<Either<Failure, void>> signInWithFacebook();
}