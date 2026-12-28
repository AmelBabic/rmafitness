import 'package:flutter/material.dart';

class PlanoviEkran extends StatelessWidget {
  const PlanoviEkran({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Planovi treninga')),
      body: const Center(child: Text('Vaši planovi treninga.')),
    );
  }
}