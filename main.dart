import 'package:flutter/material.dart';
import 'package:quran_library/quran_library.dart';
import 'pages/splash_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/home_page.dart';

void main() async {
  // Memastikan binding sudah terinisialisasi
  WidgetsFlutterBinding.ensureInitialized();

  /// Inisialisasi Quran Library
  await QuranLibrary.init();

  // Menjalankan aplikasi
  runApp(const QuranApp());
}

class QuranApp extends StatelessWidget {
  const QuranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "QuranMate",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xff0D1B2A),
        useMaterial3: true,
      ),

      // Definisi rute aplikasi
      routes: {
        '/': (context) => const SplashPage(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
