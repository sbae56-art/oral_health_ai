import 'package:flutter/material.dart';
import 'screens/result_detail_screen.dart';

class OraQApp extends StatelessWidget {
  const OraQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'OraQ',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Arial',
      ),
      home: const ResultDetailScreen(),
    );
  }
}