import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(const StudentApp());
}

class StudentApp extends StatelessWidget {
  const StudentApp({super.key});

  static const Color primaryDarkBlue = Color(0xFF002A96);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Data Diri Siswa',
      theme: ThemeData(
        primaryColor: primaryDarkBlue,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: primaryDarkBlue,
          secondary: Colors.blueGrey,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
