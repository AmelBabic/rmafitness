String? obaveznoPolje(String? vrijednost) {
  if (vrijednost == null || vrijednost.trim().isEmpty) return 'Obavezno polje';
  if (vrijednost.trim().length > 50) return 'Najviše 50 znakova';
  return null;
}

String? cijeliBrojUOpsegu(String? vrijednost, {required int min, required int max}) {
  final broj = int.tryParse((vrijednost ?? '').trim());
  if (broj == null) return 'Unesite cijeli broj';
  if (broj < min || broj > max) return 'Dozvoljeno od $min do $max';
  return null;
}