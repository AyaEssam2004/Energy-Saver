import 'package:energy_saver/main_navigation.dart';
import 'package:flutter/material.dart';
import 'package:energy_saver/login_screen.dart';
import 'package:energy_saver/signup_screen.dart';
import 'package:energy_saver/home_screen.dart';
import 'package:energy_saver/setup_info_screen.dart';
import 'user_prefs.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // check if setup was done before
  bool isSetupDone = await UserPrefs.isSetupDone();

  runApp(EnergySaverApp(isSetupDone: isSetupDone));
}

class EnergySaverApp extends StatelessWidget {
  final bool isSetupDone;

  const EnergySaverApp({super.key, required this.isSetupDone});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Energy Saver',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      initialRoute: isSetupDone ? '/home' : '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/setup': (context) => const SetupScreen(),
        '/home': (context) => const MainNavigation(),
      },
    );
  }
}
