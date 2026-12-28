import 'package:flutter/material.dart';

class KatalogEkran extends StatelessWidget {
  const KatalogEkran({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vježbe')),
      body: const Center(child: Text('Katalog vježbi.')),
    );
  }
}