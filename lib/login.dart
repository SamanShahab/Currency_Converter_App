import 'package:currencyapp/currentrate.dart';
import 'package:currencyapp/history.dart';
import 'package:currencyapp/home.dart';
import 'package:currencyapp/mainhome.dart';
import 'package:currencyapp/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  submit() async {
    try {
      setState(() {
        _loading = true;
      });
      UserCredential authuser = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
              email: _emailController.text, password: _passwordController.text);
      if (authuser.user != null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            backgroundColor: Colors.green,
            content: Text("Register Successful")));
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) =>const Mainhome (),
            ));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            backgroundColor: Colors.red, content: Text("Invalid Credentials")));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          backgroundColor: Colors.red, content: Text("Some Error")));
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Scaffold(
        body: Stack(
          children: [
            // Background decorative circles
            Positioned(
              top: -60,
              left: -60,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.blue.shade200,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              top: -40,
              right: -40,
              child: Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 40, 65, 119),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // Form content
            SingleChildScrollView(
              child: Center(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 80),
                      SizedBox(
                        height: 300,
                        width: 300,
                        child: Image.asset('gif/login.gif'),
                      ),
                      const SizedBox(height: 20),

                      // Email Field
                      SizedBox(
                        width: 350,
                        child: TextFormField(
                          controller: _emailController,
                          cursorColor: Colors.blue,
                          style: const TextStyle(
                            color: Colors.blue,
                            fontSize: 18,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFFF1F1F1),
                            contentPadding: const EdgeInsets.all(30),
                            prefixIcon:
                                const Icon(Icons.email, color: Colors.blue),
                            hintText: 'Email',
                            hintStyle: const TextStyle(
                                color: Colors.blue, fontSize: 25),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                            errorStyle: const TextStyle(
                                fontSize: 16, color: Colors.red),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Password Field
                      SizedBox(
                        width: 350,
                        child: TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          cursorColor: Colors.blue,
                          style: const TextStyle(
                            color: Colors.blue,
                            fontSize: 18,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFFF1F1F1),
                            contentPadding: const EdgeInsets.all(30),
                            prefixIcon:
                                const Icon(Icons.lock, color: Colors.blue),
                            hintText: 'Password',
                            hintStyle: const TextStyle(
                                color: Colors.blue, fontSize: 25),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                            errorStyle: const TextStyle(
                                fontSize: 16, color: Colors.red),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Login Button
                      Padding(
                        padding: const EdgeInsets.all(30),
                        child: SizedBox(
                          width: 350,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                submit();
                                // ScaffoldMessenger.of(context).showSnackBar(
                                //   const SnackBar(content: Text('Logging in...')),
                                // );
                                // Login logic here
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 30),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 5,
                            ),
                            child: const Text(
                              'Login',
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Sign Up Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Have an Account?",
                            style: TextStyle(fontSize: 22, color: Colors.blue),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const Signup()),
                              );
                            },
                            child: const Text(
                              "Sign Up",
                              style: TextStyle(
                                fontSize: 25,
                                color: Color.fromARGB(255, 40, 65, 119),
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      if (_loading)
        Positioned.fill(
            child: Container(
          color: Colors.grey.withOpacity(0.4),
          child: Image.asset('gif/loading-unscreen.gif'),
        ))
    ]);
  }
}
