import 'package:flutter/material.dart';

import 'plan_detalji_ekran.dart';

import '../baza.dart';
import '../modeli/plan.dart';
import 'plan_forma.dart';

class PlanoviEkran extends StatefulWidget {
  const PlanoviEkran({super.key, required this.baza});

  final Baza baza;

  @override
  State<PlanoviEkran> createState() => _PlanoviEkranState();
}

class _PlanoviEkranState extends State<PlanoviEkran> {
  List<Plan>? _planovi;

  @override
  void initState() {
    super.initState();
    _ucitaj();
  }

  Future<void> _ucitaj() async {
    final planovi = await widget.baza.dohvatiPlanove();
    if (mounted) setState(() => _planovi = planovi);
  }

  Future<Plan?> _otvoriFormu([Plan? plan]) =>
      Navigator.of(context).push<Plan>(MaterialPageRoute(builder: (_) => PlanForma(plan: plan)));

  Future<void> _dodaj() async {
    final novi = await _otvoriFormu();
    if (novi == null) return;
    final id = await widget.baza.dodajPlan(novi);
    await _ucitaj();
    if (!mounted) return;
    await _otvori(Plan(id: id, naziv: novi.naziv, cilj: novi.cilj, nivo: novi.nivo));
  }

  Future<void> _otvori(Plan plan) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => PlanDetaljiEkran(baza: widget.baza, plan: plan)),
    );
    await _ucitaj();
  }

  Future<void> _uredi(Plan plan) async {
    final izmijenjen = await _otvoriFormu(plan);
    if (izmijenjen == null) return;
    await widget.baza.izmijeniPlan(plan.id!, izmijenjen);
    await _ucitaj();
  }

  Future<void> _obrisi(Plan plan) async {
    final potvrda = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Obrisati plan?'),
        content: Text('Plan "${plan.naziv}" će biti obrisan zajedno sa svim trening danima i rasporedom.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Odustani')),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Obriši')),
        ],
      ),
    );
    if (potvrda != true) return;
    await widget.baza.obrisiPlan(plan.id!);
    await _ucitaj();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Planovi treninga')),
      floatingActionButton: FloatingActionButton(
        onPressed: _dodaj,
        tooltip: 'Novi plan',
        child: const Icon(Icons.add),
      ),
      body: _tijelo(),
    );
  }

  Widget _tijelo() {
    final planovi = _planovi;
    if (planovi == null) return const Center(child: CircularProgressIndicator());
    if (planovi.isEmpty) {
      return const Center(child: Text('Nemate planova. Dodajte prvi dugmetom +.'));
    }
    return ListView(
      padding: const EdgeInsets.only(bottom: 88),
      children: [
        for (final plan in planovi)
          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.fitness_center)),
            title: Text(plan.naziv),
            subtitle: Text('${plan.cilj} · ${plan.nivo}'),
            onTap: () => _otvori(plan),
            trailing: PopupMenuButton<String>(
              onSelected: (izbor) => izbor == 'uredi' ? _uredi(plan) : _obrisi(plan),
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'uredi', child: Text('Uredi')),
                PopupMenuItem(value: 'obrisi', child: Text('Obriši')),
              ],
            ),
          ),
      ],
    );
  }
}