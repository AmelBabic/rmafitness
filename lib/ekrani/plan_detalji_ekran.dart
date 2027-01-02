import 'package:flutter/material.dart';

import '../baza.dart';
import '../modeli/plan.dart';
import '../modeli/trening_dan.dart';
import '../validacija.dart';

class PlanDetaljiEkran extends StatefulWidget {
  const PlanDetaljiEkran({super.key, required this.baza, required this.plan});

  final Baza baza;
  final Plan plan;

  @override
  State<PlanDetaljiEkran> createState() => _PlanDetaljiEkranState();
}

class _PlanDetaljiEkranState extends State<PlanDetaljiEkran> {
  List<TreningDan>? _dani;

  @override
  void initState() {
    super.initState();
    _ucitaj();
  }

  Future<void> _ucitaj() async {
    final dani = await widget.baza.dohvatiTreningDane(widget.plan.id!);
    if (mounted) setState(() => _dani = dani);
  }

  Future<String?> _unesiNaziv([String naziv = '']) => showDialog<String>(
    context: context,
    builder: (_) => _NazivDijalog(pocetniNaziv: naziv),
  );

  Future<void> _dodaj() async {
    final naziv = await _unesiNaziv();
    if (naziv == null) return;
    await widget.baza.dodajTreningDan(TreningDan(planId: widget.plan.id!, naziv: naziv));
    await _ucitaj();
  }

  Future<void> _preimenuj(TreningDan dan) async {
    final naziv = await _unesiNaziv(dan.naziv);
    if (naziv == null) return;
    await widget.baza.preimenujTreningDan(dan.id!, naziv);
    await _ucitaj();
  }

  Future<void> _obrisi(TreningDan dan) async {
    final potvrda = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Obrisati trening dan?'),
        content: Text('"${dan.naziv}" će biti obrisan zajedno sa svojim vježbama i mjestom u rasporedu.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Odustani')),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Obriši')),
        ],
      ),
    );
    if (potvrda != true) return;
    await widget.baza.obrisiTreningDan(dan.id!);
    await _ucitaj();
  }

  String _brojVjezbi(int n) {
    if (n % 10 == 1 && n % 100 != 11) return '$n vježba';
    if ([2, 3, 4].contains(n % 10) && ![12, 13, 14].contains(n % 100)) return '$n vježbe';
    return '$n vježbi';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.plan.naziv)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _dodaj,
        icon: const Icon(Icons.add),
        label: const Text('Trening dan'),
      ),
      body: _tijelo(),
    );
  }

  Widget _tijelo() {
    final dani = _dani;
    if (dani == null) return const Center(child: CircularProgressIndicator());
    return ListView(
      padding: const EdgeInsets.only(bottom: 88),
      children: [
        ListTile(
          title: Text('${widget.plan.cilj} · ${widget.plan.nivo}'),
          subtitle: const Text('Cilj i nivo plana'),
        ),
        const Divider(),
        if (dani.isEmpty)
          const Padding(
            padding: EdgeInsets.all(32),
            child: Text('Plan još nema trening dana. Dodajte prvi dugmetom ispod.', textAlign: TextAlign.center),
          ),
        for (final dan in dani)
          ListTile(
            leading: CircleAvatar(child: Text('${dan.redoslijed + 1}')),
            title: Text(dan.naziv),
            subtitle: Text(_brojVjezbi(dan.brojVjezbi)),
            trailing: PopupMenuButton<String>(
              onSelected: (izbor) => izbor == 'preimenuj' ? _preimenuj(dan) : _obrisi(dan),
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'preimenuj', child: Text('Preimenuj')),
                PopupMenuItem(value: 'obrisi', child: Text('Obriši')),
              ],
            ),
          ),
      ],
    );
  }
}

class _NazivDijalog extends StatefulWidget {
  const _NazivDijalog({required this.pocetniNaziv});

  final String pocetniNaziv;

  @override
  State<_NazivDijalog> createState() => _NazivDijalogState();
}

class _NazivDijalogState extends State<_NazivDijalog> {
  final _formKey = GlobalKey<FormState>();
  late final _naziv = TextEditingController(text: widget.pocetniNaziv);

  @override
  void dispose() {
    _naziv.dispose();
    super.dispose();
  }

  void _potvrdi() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(_naziv.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.pocetniNaziv.isEmpty ? 'Novi trening dan' : 'Preimenuj trening dan'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _naziv,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Naziv', hintText: 'npr. Dan 1: noge'),
          validator: obaveznoPolje,
          textCapitalization: TextCapitalization.sentences,
          onFieldSubmitted: (_) => _potvrdi(),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Odustani')),
        FilledButton(onPressed: _potvrdi, child: const Text('Sačuvaj')),
      ],
    );
  }
}