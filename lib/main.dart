import 'package:currencyapp/currentrate.dart';
import 'package:currencyapp/firebase_options.dart';
import 'package:currencyapp/first.dart';
import 'package:currencyapp/home.dart';
import 'package:currencyapp/loading.dart';
import 'package:currencyapp/login.dart';
import 'package:currencyapp/signup.dart';
import 'package:firebase_core/firebase_core.dart';
// import 'package:currencyapp/First.dart';
import 'package:flutter/material.dart';

void main() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Firstpage(),
    );
  }
}
