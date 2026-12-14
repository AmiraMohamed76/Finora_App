import 'package:dartz/dartz.dart';
import 'package:finora/core/error/exceptions.dart';
import 'package:finora/core/error/failures.dart';
import 'package:finora/features/auth/data/datasources/social_auth_datasource.dart';
import 'package:finora/features/auth/domain/models/user_entity.dart';
import 'package:finora/features/auth/domain/repositories/social_auth_repository.dart';

class SocialAuthRepositoryImpl  extends SocialAuthRepository{
  final SocialAuthDatasource _socialAuthDatasource;

   SocialAuthRepositoryImpl(this._socialAuthDatasource);

  @override
  Future<Either<Failure, void>> signInWithFacebook() async{
    try{
      await _socialAuthDatasource.signInWithFacebook();
      return Right(null);

    }on AuthException catch(e){
      return Left(AuthFailure(e.message));

    }on ServerException catch(e){
      return Left(ServerFailure(e.message));

    }catch (e){
      return Left(UnexpectedFailure('Unexpected error: ${e.toString()}'));
    }

  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async{
    try{
      final user = await _socialAuthDatasource.signInWithGoogle();
      return Right(user);

    }on AuthException catch(e){
      return Left(AuthFailure(e.message));

    }on ServerException catch(e){
      return Left(ServerFailure(e.message));

    }catch (e){
      return Left(UnexpectedFailure('Unexpected error: ${e.toString()}'));
    }
  }

}