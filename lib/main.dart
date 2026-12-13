import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/jadwal_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => JadwalProvider()..loadJadwal(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'BimbelKu',
        theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5A00D6))),
        home: const HomeScreen(),
      ),
    );
  }
}