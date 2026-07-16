import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://gefgobfmkpvmmlyuuogq.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdlZmdvYmZta3B2bW1seXV1b2dxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODQxODg2NDQsImV4cCI6MjA5OTc2NDY0NH0.faD92B4VTHD6SeZG9-kbGa6FFhLqOZYMAjzCs4ITzDg',
  );

  runApp(const MyApp());
}

// Handy shortcut used throughout the app
final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin Login',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF3457D5),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}