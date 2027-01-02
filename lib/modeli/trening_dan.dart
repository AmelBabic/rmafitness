class TreningDan {
  const TreningDan({
    this.id,
    required this.planId,
    required this.naziv,
    this.redoslijed = 0,
    this.brojVjezbi = 0,
  });

  final int? id;
  final int planId;
  final String naziv;
  final int redoslijed;
  final int brojVjezbi;

  factory TreningDan.izMape(Map<String, Object?> mapa) => TreningDan(
    id: mapa['id'] as int,
    planId: mapa['plan_id'] as int,
    naziv: mapa['naziv'] as String,
    redoslijed: mapa['redoslijed'] as int,
    brojVjezbi: mapa['broj_vjezbi'] as int? ?? 0,
  );

  Map<String, Object?> uMapu() => {'plan_id': planId, 'naziv': naziv, 'redoslijed': redoslijed};
}