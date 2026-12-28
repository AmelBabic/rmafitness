import 'package:flutter/material.dart';

class HistorijaEkran extends StatelessWidget {
  const HistorijaEkran({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historija')),
      body: const Center(child: Text('Odrađeni treninzi.')),
    );
  }
}