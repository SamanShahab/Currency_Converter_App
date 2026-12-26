import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:currencyapp/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  void submit() async {
    try {
      setState(() {
        _loading = true;
      });
      if (_passwordController.text == _confirmPasswordController.text) {
        UserCredential authuser = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
                email: _emailController.text,
                password: _passwordController.text);
        Map<String, String> userdata = {
          'uid': authuser.user!.uid,
          'name': _nameController.text,
          'email': _emailController.text,
        };
        FirebaseFirestore.instance.collection('users').add(userdata);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            backgroundColor: Colors.green,
            content: Text("Register Successful")));
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const Login(),
            ));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            backgroundColor: Colors.red, content: Text("Password not Match")));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          backgroundColor: Colors.red, content: Text("Invalid Credentials")));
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

            SingleChildScrollView(
              child: Center(
                child: Form(
                  key: _formKey, // Form key for validation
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

                      // Name Field
                      SizedBox(
                        width: 350,
                        child: TextFormField(
                          controller: _nameController,
                          cursorColor: Colors.blue,
                          style:
                              const TextStyle(color: Colors.blue, fontSize: 18),
                          decoration: _inputDecoration(Icons.person, 'Name'),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Email Field
                      SizedBox(
                        width: 350,
                        child: TextFormField(
                          controller: _emailController,
                          cursorColor: Colors.blue,
                          style:
                              const TextStyle(color: Colors.blue, fontSize: 18),
                          decoration: _inputDecoration(Icons.email, 'Email'),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                                .hasMatch(value)) {
                              return 'Please enter a valid email';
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
                          style:
                              const TextStyle(color: Colors.blue, fontSize: 18),
                          decoration: _inputDecoration(Icons.lock, 'Password'),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your password';
                            }
                            if (value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Confirm Password Field
                      SizedBox(
                        width: 350,
                        child: TextFormField(
                          controller: _confirmPasswordController,
                          obscureText: true,
                          cursorColor: Colors.blue,
                          style:
                              const TextStyle(color: Colors.blue, fontSize: 18),
                          decoration:
                              _inputDecoration(Icons.lock, 'Confirm Password'),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password';
                            }
                            if (value != _passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Sign Up Button
                      Padding(
                        padding: const EdgeInsets.all(30),
                        child: SizedBox(
                          width: 350,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                submit();
                                // Signup logic here
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 22),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 5,
                            ),
                            child: const Text(
                              'Sign Up',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Login Link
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
                                    builder: (context) => const Login()),
                              );
                            },
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 25,
                                color: Color.fromARGB(255, 40, 65, 119),
                              ),
                            ),
                          ),
                        ],
                      ),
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

  // Input decoration helper
  InputDecoration _inputDecoration(IconData icon, String hint) {
    return InputDecoration(
      filled: true,
      fillColor: const Color(0xFFF1F1F1),
      contentPadding: const EdgeInsets.all(20),
      prefixIcon: Icon(icon, color: Colors.blue),
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.blue, fontSize: 20),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      errorStyle: const TextStyle(fontSize: 16, color: Colors.red),
    );
  }
}
