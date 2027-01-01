import 'package:flutter/material.dart';

import '../baza.dart';
import '../modeli/vjezba.dart';

const grupeMisica = ['Noge', 'Grudi', 'Leđa', 'Ramena', 'Ruke', 'Trbuh', 'Cijelo tijelo'];

class KatalogEkran extends StatefulWidget {
  const KatalogEkran({super.key, required this.baza, this.odabir = false});

  final Baza baza;

  /// U načinu odabira dodir na vježbu vraća je prethodnom ekranu.
  final bool odabir;

  @override
  State<KatalogEkran> createState() => _KatalogEkranState();
}

class _KatalogEkranState extends State<KatalogEkran> {
  String? _grupa;
  late Future<List<Vjezba>> _vjezbe;

  @override
  void initState() {
    super.initState();
    _vjezbe = widget.baza.dohvatiVjezbe();
  }

  void _odaberiGrupu(String? grupa) {
    setState(() {
      _grupa = grupa;
      _vjezbe = widget.baza.dohvatiVjezbe(grupa);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.odabir ? 'Odaberi vježbu' : 'Vježbe')),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              spacing: 8,
              children: [
                for (final grupa in [null, ...grupeMisica])
                  FilterChip(
                    label: Text(grupa ?? 'Sve'),
                    selected: _grupa == grupa,
                    onSelected: (_) => _odaberiGrupu(grupa),
                  ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Vjezba>>(
              future: _vjezbe,
              builder: (context, snimak) {
                if (snimak.hasError) {
                  return const Center(child: Text('Vježbe se nisu mogle učitati.'));
                }
                if (snimak.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                final vjezbe = snimak.data!;
                if (vjezbe.isEmpty) {
                  return const Center(child: Text('Nema vježbi u ovoj grupi.'));
                }
                return ListView.builder(
                  key: ValueKey(_grupa),
                  itemCount: vjezbe.length,
                  itemBuilder: (context, i) {
                    final vjezba = vjezbe[i];
                    return ListTile(
                      title: Text(vjezba.naziv),
                      subtitle: Text('${vjezba.grupaMisica}, ${vjezba.nivo.toLowerCase()} nivo'),
                      onTap: widget.odabir ? () => Navigator.pop(context, vjezba) : null,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
