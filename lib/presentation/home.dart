import 'package:flutter/material.dart';
import 'package:rell_news/presentation/news/page/cash-register.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body: Column(
        children: [
          const Center(
            child: Text('Welcome to the Home Page!'),

          ),
          ElevatedButton(
            onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CashRegister()),
            ); 
            },
            child: const Text('Go to Details'),
          ),
        ],
      ),
    );
  }
}