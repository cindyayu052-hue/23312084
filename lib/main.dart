import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tugas_cindy/home/home_screen.dart'; 

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  await dotenv.load(fileName: ".env");
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FloraBot Cindy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Tema warna Hijau Alam yang cantik
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20), 
          primary: const Color(0xFF2E7D32),
        ),
      ),
      home: const HomeScreen(), 
    );
  }
}