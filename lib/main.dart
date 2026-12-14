import 'package:flutter/material.dart';

import 'pages/home_page.dart';

void main() {
  // Wajib sebelum memakai plugin (sqflite) sebelum runApp
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Mahasiswa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1565C0), // sama dengan warna ikon
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
