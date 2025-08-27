import 'package:commerc/feautures/auth/domain/entities/user_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class UserModel extends UserEntity {
  UserModel({required super.name, required super.email, required super.uId});

  // ignore: non_constant_identifier_names
  factory UserModel.FromFirbaseUser(User user) {
    return UserModel(
      name: user.displayName ?? "",
      email: user.email ?? "",
      uId: user.uid,
    );
  }
}
