

import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Appiadas",
      debugShowCheckedModeBanner: false,
      home: AppiadasScreen(),
    );
  }
}

class AppiadasScreen extends StatefulWidget {
  const AppiadasScreen({super.key});

  @override
  State<AppiadasScreen> createState() => _AppiadasScreenState();
}

class _AppiadasScreenState extends State<AppiadasScreen> {

  final List<String> _jokers = [
    "Por que o Napoleão é chamado para as festas?\nPorque ele era BOM NA PARTY",
    "Qual o rei dos quejios?\nÉ o REIqueijão",
  ];

  var _jokerSelected = "Aqui será exibida uma piada";

  void _tellJoker(){
    var numberSelected = Random().nextInt(_jokers.length);
    setState(() {
    _jokerSelected = _jokers[numberSelected];  
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/background_joker.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              _jokerSelected,
              style: TextStyle(
                fontSize: 24,
                color: Colors.orangeAccent,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                letterSpacing: 0,
                wordSpacing: 10,
                decoration: TextDecoration.none,
                decorationStyle: TextDecorationStyle.dashed,
                decorationColor: Colors.orangeAccent,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                ),
                onPressed: _tellJoker,
                child: Text("Nova piada"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
