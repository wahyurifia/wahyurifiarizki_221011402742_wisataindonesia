import 'package:flutter/material.dart';
import 'package:wisata_indonesia/auth/login_page.dart';
import 'package:wisata_indonesia/services/wisata_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await WisataService.init();

  runApp(const WisataApp());
}

class WisataApp extends StatelessWidget {
  const WisataApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wisata Indonesia Baru',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B6CA8),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'sans-serif',
      ),
      home: const LoginPage(),
    );
  }
}
