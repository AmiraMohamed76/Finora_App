import 'package:dartz/dartz.dart';
import 'package:finora/core/error/failures.dart';
import 'package:finora/features/auth/domain/models/user_entity.dart';

abstract class EmailAuthRepository {
  Future<Either<Failure, UserEntity>> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  });

  Future<Either<Failure, UserEntity>> signInWithEmail({
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> resetPassword({
    required String email,
  });

  Future<Either<Failure, void>> verifyPasswordResetOtp({
    required String email,
    required String otp,
  });

  Future<Either<Failure, void>> updatePassword({
    required String password,
  });
}
