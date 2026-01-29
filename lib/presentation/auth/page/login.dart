import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Page'),
      ),
      body: Expanded(child: Column(
        children: [
Container( decoration: BoxDecoration(color: Color.fromARGB(255, 136, 164, 188),),width: double.infinity,height: 150, child: Center(child: Text("Login .....",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)),),

          const TextField(
            decoration: InputDecoration(
              labelText: 'Username',
            ),
          ),
          const TextField(
            decoration: InputDecoration(
              labelText: 'Password',
            ),
            obscureText: true,
          ),
          ElevatedButton(
            onPressed: () {
              // Handle login logic here
            },
            child: const Text('Login'),
          ),

        ],
      ))
    );
  }
}