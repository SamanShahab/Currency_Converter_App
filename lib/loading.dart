import 'package:currencyapp/first.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Firstpage extends StatefulWidget {
  const Firstpage({super.key});

  @override
  State<Firstpage> createState() => _FirstpageState();
}

class _FirstpageState extends State<Firstpage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    changepage();
  }

  void changepage() async {
    await Future.delayed(const Duration(seconds: 3));
    Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const First(),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 201, 222, 240),
      body: Center(
        child: SizedBox(
          height: 300,
          width: 400,
          child: LottieBuilder.asset(
            "gif/loading.json",
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
