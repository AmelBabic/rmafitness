import 'package:flutter/material.dart';

class DanasEkran extends StatelessWidget {
  const DanasEkran({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danas')),
      body: const Center(child: Text('Današnji trening prema rasporedu.')),
    );
  }
}