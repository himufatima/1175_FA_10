import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:untitled15/pages/welcome_page.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://efvhgnpahorpqtrotquj.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVmdmhnbnBhaG9ycHF0cm90cXVqIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTYzNzAzNzYsImV4cCI6MjA3MTk0NjM3Nn0.PP2Zcr5UATUGeLLg2R41OqgKcc8-MLfDg7S2w_ROKnM", // ✅ Anon Key
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomePage(),
    );
  }
}