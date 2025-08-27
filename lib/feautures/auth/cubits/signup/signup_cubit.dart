import 'package:bloc/bloc.dart';
import 'package:commerc/feautures/auth/domain/entities/user_entity.dart';
import 'package:commerc/feautures/auth/domain/repos/auth_repo.dart';
import 'package:meta/meta.dart';

part 'signup_state.dart';

class SignupCubit extends Cubit<SignupState> {
  SignupCubit(this.authRepo) : super(SignupInitial());
  final AuthRepo authRepo;
  Future<void> createUserWithEmailAndPassword(
    String name,
    String email,
    String password,
  ) async {
    emit(SignupLoading());
    var result =  await authRepo.createUserWithEmailAndPassword(
      email,
      password,
      name,
    );

    result.fold(
      (failure) => emit(SignupFailure(erroMassage: failure.toString())),
      (userEntity) => emit(SignupSuccess(userEntity: userEntity)),
    );
  }
}
