import 'package:flutter/material.dart';
import 'package:untcet/home.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
void main() async{

  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://ephtvvayqgsbqpzqhgbv.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVwaHR2dmF5cWdzYnFwenFoZ2J2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTkxNjA3MjEsImV4cCI6MjA3NDczNjcyMX0.b0dLqfv8aW46gyHtvzu81xmbp7mkXrQy9WFzJg7WDFY",
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: home(),
    );
  }
}
