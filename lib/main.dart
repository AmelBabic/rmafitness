import 'package:flutter/material.dart';

import 'baza.dart';
import 'ekrani/danas_ekran.dart';
import 'ekrani/historija_ekran.dart';
import 'ekrani/katalog_ekran.dart';
import 'ekrani/planovi_ekran.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final baza = await Baza.otvori();
  runApp(FitnessApp(baza: baza));
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key, required this.baza});

  final Baza baza;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness vodič',
      debugShowCheckedModeBanner: false,
      theme: tema(Brightness.light),
      darkTheme: tema(Brightness.dark),
      themeMode: ThemeMode.light,
      home: PocetniOkvir(baza: baza),
    );
  }
}

ThemeData tema(Brightness brightness) {
  final boje = ColorScheme.fromSeed(seedColor: Colors.deepOrange, brightness: brightness);
  return ThemeData(
    colorScheme: boje,
    appBarTheme: AppBarThemeData(backgroundColor: boje.surface, scrolledUnderElevation: 0),
  );
}

class PocetniOkvir extends StatefulWidget {
  const PocetniOkvir({super.key, required this.baza});

  final Baza baza;

  @override
  State<PocetniOkvir> createState() => _PocetniOkvirState();
}

class _PocetniOkvirState extends State<PocetniOkvir> {
  int _odabrani = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _odabrani,
        children: [
          const DanasEkran(),
          PlanoviEkran(baza: widget.baza),
          KatalogEkran(baza: widget.baza),
          const HistorijaEkran(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _odabrani,
        onDestinationSelected: (i) => setState(() => _odabrani = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.today_outlined), selectedIcon: Icon(Icons.today), label: 'Danas'),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt),
            label: 'Planovi',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center_outlined),
            selectedIcon: Icon(Icons.fitness_center),
            label: 'Vježbe',
          ),
          NavigationDestination(icon: Icon(Icons.history), label: 'Historija'),
        ],
      ),
    );
  }
}