import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:commerc/core/errors/failures.dart';
import 'package:commerc/core/services/database_service.dart';
import 'package:commerc/core/services/firebase_auth_services.dart';
import 'package:commerc/feautures/auth/data/models/user_model.dart';
import 'package:commerc/feautures/auth/domain/entities/user_entity.dart';
import 'package:commerc/feautures/auth/domain/repos/auth_repo.dart';
import 'package:dartz/dartz.dart';

class AuthRepoImpl extends AuthRepo {
  final FirebaseAuthServices firebaseAuthServices;
  final DatabaseService databaseService;
  AuthRepoImpl(
      {required this.databaseService, required this.firebaseAuthServices});
  @override
  Future<Either<Failures, UserEntity>> createUserWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    try {
      var user = await firebaseAuthServices.createUserWithEmailAndPassword(
        name: name,
        email: email,
        password: password,
      );
      var userEntity = UserModel.FromFirbaseUser(user!);
      await addUserData(user: userEntity);
      return right(userEntity);
    } on Exception catch (e) {
      return left(ServerFailure("There is An Error"));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> SignWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      var user = await firebaseAuthServices.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return right(UserModel.FromFirbaseUser(user!));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> SignInWithGoogle() async {
    try {
      var user = await firebaseAuthServices.signInWithGoogle();
      return right(UserModel.FromFirbaseUser(user!));
    } on Exception catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future addUserData({required UserEntity user}) async {
    await databaseService.addData(path: "users", data: user.toMap());
  }

  @override
  Future<Either<Failures, UserEntity>> SignInWithFacebook() {
    // TODO: implement SignInWithFacebook
    throw UnimplementedError();
  }
}
