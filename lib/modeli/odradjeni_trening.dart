class OdradjeniTrening {
  const OdradjeniTrening({
    this.id,
    this.treningDanId,
    required this.naziv,
    required this.datum,
    required this.trajanjeS,
  });

  final int? id;
  final int? treningDanId;
  final String naziv;
  final DateTime datum;
  final int trajanjeS;

  factory OdradjeniTrening.izMape(Map<String, Object?> mapa) => OdradjeniTrening(
    id: mapa['id'] as int,
    treningDanId: mapa['trening_dan_id'] as int?,
    naziv: mapa['naziv'] as String,
    datum: DateTime.parse(mapa['datum'] as String),
    trajanjeS: mapa['trajanje_s'] as int,
  );

  Map<String, Object?> uMapu() => {
    'trening_dan_id': treningDanId,
    'naziv': naziv,
    'datum': datum.toIso8601String(),
    'trajanje_s': trajanjeS,
  };
}