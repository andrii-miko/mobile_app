import 'package:flutter/material.dart';
import 'Pages/start_page.dart'; 
import 'Pages/register_page.dart';
import 'Pages/login_page.dart';  
import 'Pages/my_tasks_page.dart'; 
import 'Pages/add_task_page.dart'; 
import 'Pages/about_page.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 4 App',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1996E4)), 
      ),
      
      initialRoute: '/',
      
      routes: {
        '/': (context) => const StartPage(),
        '/login': (context) => const SignInPage(),
        '/register': (context) => const SignUpPage(),
        '/tasks': (context) => const MyTasksPage(),
        '/add_task': (context) => const AddTaskPage(),
        '/about': (context) => const AboutApp(),
      },
    );
  }
}