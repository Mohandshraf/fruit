import 'package:commerc/core/services/database_service.dart';
import 'package:commerc/core/services/firebase_auth_services.dart';
import 'package:commerc/feautures/auth/data/repos/auth_repo_impl.dart';
import 'package:commerc/feautures/auth/domain/repos/auth_repo.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void setup() {
  getIt.registerSingleton<FirebaseAuthServices>(FirebaseAuthServices());
  getIt.registerSingleton<DatabaseService>(DatabaseService());
  getIt.registerSingleton<AuthRepo>(AuthRepoImpl(
    firebaseAuthServices: getIt<FirebaseAuthServices>(),
    databaseService: getIt<DatabaseService>(),
  ));
}
