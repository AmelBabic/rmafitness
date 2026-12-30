class Vjezba {
  const Vjezba({
    this.id,
    required this.naziv,
    required this.opis,
    required this.grupaMisica,
    required this.nivo,
    required this.naVrijeme,
  });

  final int? id;
  final String naziv;
  final String opis;
  final String grupaMisica;
  final String nivo;
  final bool naVrijeme;

  factory Vjezba.izMape(Map<String, Object?> mapa) => Vjezba(
    id: mapa['id'] as int,
    naziv: mapa['naziv'] as String,
    opis: mapa['opis'] as String,
    grupaMisica: mapa['grupa_misica'] as String,
    nivo: mapa['nivo'] as String,
    naVrijeme: (mapa['na_vrijeme'] as int) == 1,
  );

  Map<String, Object?> uMapu() => {
    'naziv': naziv,
    'opis': opis,
    'grupa_misica': grupaMisica,
    'nivo': nivo,
    'na_vrijeme': naVrijeme ? 1 : 0,
  };
}