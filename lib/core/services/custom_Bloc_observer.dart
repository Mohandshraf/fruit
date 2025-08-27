import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

class CustomBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase bloc, Change change) {
    // استدعاء الدالة الأصلية
    super.onChange(bloc, change);

    // طباعة اسم الـ Cubit أو Bloc
    log('Bloc: ${bloc.runtimeType}');

    // طباعة التغيير اللي حصل (من الحالة القديمة للجديدة)
    log('Change: $change');
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    log('Bloc: ${bloc.runtimeType}, Error: $error');
  }
}
