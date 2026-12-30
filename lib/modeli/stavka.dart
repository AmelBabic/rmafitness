class Stavka {
  const Stavka({
    this.id,
    required this.treningDanId,
    required this.vjezbaId,
    required this.serije,
    this.ponavljanja,
    this.trajanjeS,
    required this.pauzaS,
    this.redoslijed = 0,
    this.nazivVjezbe = '',
  });

  final int? id;
  final int treningDanId;
  final int vjezbaId;
  final int serije;
  final int? ponavljanja;
  final int? trajanjeS;
  final int pauzaS;
  final int redoslijed;
  final String nazivVjezbe;

  factory Stavka.izMape(Map<String, Object?> mapa) => Stavka(
    id: mapa['id'] as int,
    treningDanId: mapa['trening_dan_id'] as int,
    vjezbaId: mapa['vjezba_id'] as int,
    serije: mapa['serije'] as int,
    ponavljanja: mapa['ponavljanja'] as int?,
    trajanjeS: mapa['trajanje_s'] as int?,
    pauzaS: mapa['pauza_s'] as int,
    redoslijed: mapa['redoslijed'] as int,
    nazivVjezbe: mapa['naziv_vjezbe'] as String? ?? '',
  );

  Map<String, Object?> uMapu() => {
    'trening_dan_id': treningDanId,
    'vjezba_id': vjezbaId,
    'serije': serije,
    'ponavljanja': ponavljanja,
    'trajanje_s': trajanjeS,
    'pauza_s': pauzaS,
    'redoslijed': redoslijed,
  };
}