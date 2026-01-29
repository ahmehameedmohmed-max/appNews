import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rell_news/presentation/auth/page/login.dart';
import 'package:rell_news/presentation/news/cubit/load_data_cubit.dart';
import 'package:rell_news/presentation/news/page/cash-register.dart';
import 'package:rell_news/presentation/home.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return   MaterialApp(
      title: 'News App',
      home: LoginPage(),
     
    
    );
    
   
  }
}

  
