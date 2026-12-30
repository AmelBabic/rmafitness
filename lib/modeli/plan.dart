class Plan {
  const Plan({this.id, required this.naziv, required this.cilj, required this.nivo});

  final int? id;
  final String naziv;
  final String cilj;
  final String nivo;

  factory Plan.izMape(Map<String, Object?> mapa) => Plan(
    id: mapa['id'] as int,
    naziv: mapa['naziv'] as String,
    cilj: mapa['cilj'] as String,
    nivo: mapa['nivo'] as String,
  );

  Map<String, Object?> uMapu() => {'naziv': naziv, 'cilj': cilj, 'nivo': nivo};
}