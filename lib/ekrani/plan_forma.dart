import 'package:flutter/material.dart';

import '../modeli/plan.dart';
import '../validacija.dart';

const ciljevi = ['Snaga', 'Izdržljivost', 'Mršavljenje', 'Opšta kondicija'];
const nivoi = ['Početni', 'Srednji', 'Napredni'];

class PlanForma extends StatefulWidget {
  const PlanForma({super.key, this.plan});

  final Plan? plan;

  @override
  State<PlanForma> createState() => _PlanFormaState();
}

class _PlanFormaState extends State<PlanForma> {
  final _formKey = GlobalKey<FormState>();
  late final _naziv = TextEditingController(text: widget.plan?.naziv);
  late String? _cilj = widget.plan?.cilj;
  late String _nivo = widget.plan?.nivo ?? nivoi.first;

  @override
  void dispose() {
    _naziv.dispose();
    super.dispose();
  }

  void _sacuvaj() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(Plan(naziv: _naziv.text.trim(), cilj: _cilj!, nivo: _nivo));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.plan == null ? 'Novi plan' : 'Uredi plan')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextFormField(
              controller: _naziv,
              decoration: const InputDecoration(labelText: 'Naziv plana', border: OutlineInputBorder()),
              validator: obaveznoPolje,
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _cilj,
              decoration: const InputDecoration(labelText: 'Cilj', border: OutlineInputBorder()),
              items: [for (final c in ciljevi) DropdownMenuItem(value: c, child: Text(c))],
              validator: (v) => v == null ? 'Odaberite cilj' : null,
              onChanged: (v) => setState(() => _cilj = v),
            ),
            const SizedBox(height: 16),
            Text('Nivo', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: [for (final n in nivoi) ButtonSegment(value: n, label: Text(n))],
              selected: {_nivo},
              onSelectionChanged: (s) => setState(() => _nivo = s.first),
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: _sacuvaj,
              icon: const Icon(Icons.save),
              label: const Text('Sačuvaj'),
            ),
          ],
        ),
      ),
    );
  }
}