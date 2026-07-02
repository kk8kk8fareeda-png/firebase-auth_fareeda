import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import 'home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthService authService = AuthService();

  bool isLoading = false;

  Future<void> login() async {

    if(emailController.text.isEmpty ||
        passwordController.text.isEmpty){

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    try{

      await authService.login(

        email: emailController.text.trim(),
        password: passwordController.text.trim(),

      );

      if(!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Login Successfully"),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );

    }catch(e){

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );

    }

    setState(() {
      isLoading = false;
    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF3F5F7),

      body: SafeArea(

        child: Center(

          child: SingleChildScrollView(

            padding: const EdgeInsets.all(20),

            child: Card(

              elevation: 8,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(

                padding: const EdgeInsets.all(25),

                child: Column(

                  children: [

                    const Icon(
                      Icons.lock,
                      size: 90,
                      color: Colors.deepPurple,
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Welcome Back",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Login to continue",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(height: 35),

                    CustomTextField(
                      controller: emailController,
                      hint: "Email",
                    ),

                    const SizedBox(height: 20),

                    CustomTextField(
                      controller: passwordController,
                      hint: "Password",
                      isPassword: true,
                    ),

                    const SizedBox(height: 30),

                    isLoading
                        ? const CircularProgressIndicator()
                        : CustomButton(
                      text: "Login",
                      onPressed: login,
                    ),

                    const SizedBox(height: 15),

                    Row(

                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        const Text(
                          "Don't have an account?",
                        ),

                        TextButton(

                          onPressed: (){

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_)=> const SignupScreen(),
                              ),
                            );

                          },

                          child: const Text("Sign Up"),

                        )

                      ],
                    )

                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}