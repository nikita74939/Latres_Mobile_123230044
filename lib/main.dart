import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'model/show_model.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'bindings/auth_binding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init Hive
  await Hive.initFlutter();
  Hive.registerAdapter(ShowModelAdapter());
  await Hive.openBox<ShowModel>('favorites');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'NontonSkuy!',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE50914),
          surface: Color(0xFF141414),
        ),
        scaffoldBackgroundColor: const Color(0xFF141414),
        fontFamily: 'Roboto',
      ),
      initialRoute: AppRoutes.login,
      getPages: AppPages.routes,
      initialBinding: AuthBinding(),
    );
  }
}
