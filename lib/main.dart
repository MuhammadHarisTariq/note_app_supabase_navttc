import 'package:flutter/material.dart';
import 'package:notes_taking_app/screens/description.dart';
import 'package:notes_taking_app/screens/form.dart';
import 'package:notes_taking_app/screens/signin.dart';
import 'package:notes_taking_app/screens/signup.dart';
import 'package:notes_taking_app/screens/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  Supabase.initialize(
    url: "https://mgvembqabpowtwbjvjbe.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1ndmVtYnFhYnBvd3R3Ymp2amJlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzc2MjExOTAsImV4cCI6MjA5MzE5NzE5MH0.tYmyundeDJ0kLJMIIbanYS3uHWxjAmmES_SUaUQEvaU",
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: SplashScreen(),
      theme: ThemeData.dark(),
      initialRoute: "/",
      routes: {
        "/": (context) => SplashScreen(),
        "signup": (context) => SignUpScreen(),
        "signin": (context) => SignInScreen(),
        "form": (context) => NoteFormScreen(),
        "description": (context) => NoteDetailScreen(),
      },
    );
  }
}
