import 'package:commerc/core/errors/failures.dart';
import 'package:commerc/feautures/auth/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepo {
  Future<Either<Failures, UserEntity>> createUserWithEmailAndPassword(
    String email,
    String password,
    String name,
  );
  Future<Either<Failures, UserEntity>> SignWithEmailAndPassword(
    String email,
    String password,
  );
  Future addUserData({required UserEntity user}); 
  Future<Either<Failures, UserEntity>> SignInWithGoogle();
  Future<Either<Failures, UserEntity>> SignInWithFacebook();
}
