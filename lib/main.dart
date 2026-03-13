import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'store_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GrabMart - MUJI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00B14F)),
        fontFamily: GoogleFonts.kanit().fontFamily,
        useMaterial3: true,
      ),
      home: const StoreDetailScreen(),
    );
  }
}