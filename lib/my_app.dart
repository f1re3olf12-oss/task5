import 'package:flutter/material.dart';
import 'package:task5/welcome.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner:false, home:WelcomePage());
  }
}