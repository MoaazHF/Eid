import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/spin_controller.dart';
import 'screens/result_screen.dart';
import 'screens/spin_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'عيدية RobinFood',
      theme: buildAppTheme(),
      locale: const Locale('ar'),
      initialRoute: '/welcome',
      initialBinding: BindingsBuilder(() {
        Get.put(SpinController());
      }),
      getPages: [
        GetPage(name: '/welcome', page: () => const WelcomeScreen()),
        GetPage(name: '/spin', page: () => const SpinScreen()),
        GetPage(name: '/result', page: () => const ResultScreen()),
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
