import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:MyHomePage(title: 'Layout'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layout',style:TextStyle(color: Colors.white))
      ,backgroundColor: Colors.deepPurple,
      ),
      body: Center(
      child: Stack(
        alignment: AlignmentDirectional.center,
        children: [
          
          Container(
            alignment: Alignment.center,
            height: 300,width: 120,
            decoration: 
            
            BoxDecoration(shape: BoxShape.rectangle ,color: Colors.black,borderRadius: BorderRadius.circular(20))),
          Positioned(
            bottom: 15,
            child: Container(
            height: 80,
            width: 80,
            decoration: 
            BoxDecoration(shape: BoxShape.circle,color: Colors.green,))),
          Positioned(
            top: 15,
            child: Container(
            height: 80,
            width: 80,
            decoration: 
            BoxDecoration(shape: BoxShape.circle,color: Colors.red,))),
          Positioned(
            child: Container(
            height: 80,
            width: 80,
            decoration: 
            BoxDecoration(shape: BoxShape.circle,color: Colors.yellow,))),
        ],
      ),
      )
    );
  }
}