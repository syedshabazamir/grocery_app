import 'package:expense_app/screens/wrapper.dart';
import 'package:expense_app/utils/colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  bool isPasswordVisible = false;
  bool emailError = false;
  bool passwordError = false;
  String signupErrorMessage = "";

  // Universal email validation regex
  bool isValidEmail(String email) {
    String pattern =
        r'^[a-zA-Z0-9]+([._%+-]?[a-zA-Z0-9]+)*@[a-zA-Z0-9-]+(\.[a-zA-Z]{2,})+$';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(email.trim());
  }

  // Common email domains
  List<String> commonDomains = [
    "gmail.com",
    "yahoo.com",
    "hotmail.com",
    "icloud.com",
    "outlook.com"
  ];

  signup() async {
    String emailInput = email.text.trim();
    String passwordInput = password.text;

    // Validate email
    if (emailInput.isEmpty || !isValidEmail(emailInput)) {
      setState(() {
        emailError = true;
        signupErrorMessage =
            "Enter a valid email address (e.g., example@gmail.com)";
      });
      return; // STOP here
    }

    // Check for common domain typos
    String domain = emailInput.split('@').last.toLowerCase();
    if (commonDomains.any((d) => d.startsWith(domain[0])) &&
        !commonDomains.contains(domain)) {
      setState(() {
        emailError = true;
        signupErrorMessage = "Unknown or invalid email domain";
      });
      return; // STOP here
    }

    setState(() {
      emailError = false;
      signupErrorMessage = "";
    });

    // Validate password
    if (passwordInput.isEmpty) {
      setState(() {
        passwordError = true;
        signupErrorMessage = "Enter your password";
      });
      return; // STOP here
    } else {
      setState(() {
        passwordError = false;
      });
    }

    // Firebase signup
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailInput,
        password: passwordInput,
      );
      Get.offAll(Wrapper());
    } on FirebaseAuthException catch (e) {
      setState(() {
        if (e.code == 'email-already-in-use') {
          signupErrorMessage = "Email is already in use";
        } else if (e.code == 'weak-password') {
          signupErrorMessage = "Password is too weak";
        } else {
          signupErrorMessage = "Signup failed. Please try again.";
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Top Image & Gradient
          Container(
            height: 110,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFF8EFE6),
                  Color(0xFFEAF6EF),
                ],
              ),
            ),
            child: Center(
              child: Image.asset(
                "assets/images/loginscreenpicture.png",
                height: 90,
              ),
            ),
          ),

          // White content area
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 30),

                  const Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Enter your credentials to continue",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 30),

                  // Email
                  const Text("Email"),
                  const SizedBox(height: 8),
                  TextField(
                    controller: email,
                    decoration: InputDecoration(
                      hintText: "example@gmail.com",
                      hintStyle: TextStyle(color: Colors.grey.shade400),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: emailError ? Colors.red : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: emailError ? Colors.red : Colors.green,
                          width: 2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Password
                  const Text("Password"),
                  const SizedBox(height: 8),
                  TextField(
                    controller: password,
                    obscureText: !isPasswordVisible,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        icon: Icon(isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() {
                            isPasswordVisible = !isPasswordVisible;
                          });
                        },
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color:
                              passwordError ? Colors.red : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: passwordError ? Colors.red : Colors.green,
                          width: 2,
                        ),
                      ),
                    ),
                  ),

                  // Signup error message
                  if (signupErrorMessage.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        signupErrorMessage,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // Terms and Privacy
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: "By continuing you agree to our ",
                      style: TextStyle(color: Colors.grey[600]),
                      children: [
                        TextSpan(
                          text: "Terms of Service",
                          style: const TextStyle(
                            color: AppColors.splash,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        const TextSpan(text: " and "),
                        TextSpan(
                          text: "Privacy Policy.",
                          style: const TextStyle(
                            color: AppColors.splash,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Signup button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: signup,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF53B175),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}




