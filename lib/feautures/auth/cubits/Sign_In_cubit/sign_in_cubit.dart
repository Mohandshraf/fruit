import 'package:bloc/bloc.dart';
import 'package:commerc/feautures/auth/domain/entities/user_entity.dart';
import 'package:commerc/feautures/auth/domain/repos/auth_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this.authRepo) : super(SignInInitial());
  final AuthRepo authRepo;

  Future<User?> SignIn(String email, String password) async {
    emit(SignInLoading());
    var result = await authRepo.SignWithEmailAndPassword(email, password);
    return result.fold(
      (failure) {
        emit(SignInFailure(erroMassage: failure.toString()));
      },
      (userEntity) {
        emit(SignInSuccess(userEntity: userEntity));
      },
    );
  }

  Future<void> SignInWithGoogle() async {
    emit(SignInLoading());
    var result = await authRepo.SignInWithGoogle();
    result.fold(
      (failure) {
        emit(SignInFailure(erroMassage: failure.toString()));
      },
      (userEntity) {
        emit(SignInSuccess(userEntity: userEntity));
      },
    );
  }

  Future<void> SignInWithFacebook() async {
    emit(SignInLoading());
    var result = await authRepo.SignInWithFacebook();
    return result.fold((failure) {
      emit(SignInFailure(erroMassage: failure.toString()));
    }, (userEntity) {
      emit(SignInSuccess(userEntity: userEntity));
    });
  }
}
