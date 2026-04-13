import 'package:flutter/material.dart';
import 'package:rrt_sos/screens/home_screen.dart';
import 'package:rrt_sos/screens/profile_create_screen.dart';
import 'package:rrt_sos/screens/terms_and_conditions_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RrtApp());
}

class RrtApp extends StatelessWidget {
  const RrtApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RRT SOS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD32F2F),
          primary: const Color(0xFFD32F2F),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/home',
      routes: {
        '/home': (_) => const HomeScreen(),
        '/terms': (_) => const TermsAndConditionsScreen(),
        '/profile-create': (_) => const ProfileCreateScreen(),
      },
    );
  }
}
