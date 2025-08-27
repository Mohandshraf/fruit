import 'package:commerc/core/services/custom_Bloc_observer.dart';
import 'package:commerc/core/services/get_it_services.dart';
import 'package:commerc/feautures/splash/presentation/views/splash_view.dart';
import 'package:commerc/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // ضروري علشان PointerDeviceKind

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  setup();

  runApp(
    DevicePreview(
      enabled: true, // خليه false في الإنتاج
      builder: (context) => const MyApp(),
    ),
  );
  Bloc.observer = CustomBlocObserver();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true, // مهم علشان device_preview يشتغل صح
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context), // مهم
      builder: DevicePreview.appBuilder, // مهم
      scrollBehavior: MyCustomScrollBehavior(), // أضفنا دي
      title: 'Flutter Demo',
      home: SplashView(),
    );
  }
}

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse, // دا هو المهم علشان يدعم السحب بالماوس
  };
}
