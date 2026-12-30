class TreningDan {
  const TreningDan({this.id, required this.planId, required this.naziv, this.redoslijed = 0});

  final int? id;
  final int planId;
  final String naziv;
  final int redoslijed;

  factory TreningDan.izMape(Map<String, Object?> mapa) => TreningDan(
    id: mapa['id'] as int,
    planId: mapa['plan_id'] as int,
    naziv: mapa['naziv'] as String,
    redoslijed: mapa['redoslijed'] as int,
  );

  Map<String, Object?> uMapu() => {'plan_id': planId, 'naziv': naziv, 'redoslijed': redoslijed};
}