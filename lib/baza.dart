import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'modeli/trening_dan.dart';

import 'pocetni_podaci.dart';
import 'modeli/plan.dart';
import 'modeli/vjezba.dart';

class Baza {
  Baza(this._db);

  final Database _db;

  static Future<Baza> otvori() async {
    final putanja = join(await getDatabasesPath(), 'fitness.db');
    final db = await openDatabase(
      putanja,
      version: 1,
      onConfigure: (db) => db.execute('PRAGMA foreign_keys = ON'),
      onCreate: (db, version) => _napraviTabele(db),
    );
    return Baza(db);
  }

  Future<void> zatvori() => _db.close();


  static Future<void> _napraviTabele(Database db) async {
    await db.execute('''
      CREATE TABLE vjezbe (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        naziv TEXT NOT NULL UNIQUE,
        opis TEXT NOT NULL,
        grupa_misica TEXT NOT NULL,
        nivo TEXT NOT NULL,
        na_vrijeme INTEGER NOT NULL DEFAULT 0
      )
    ''');
    await db.execute('''
      CREATE TABLE planovi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        naziv TEXT NOT NULL,
        cilj TEXT NOT NULL,
        nivo TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE trening_dani (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        plan_id INTEGER NOT NULL,
        naziv TEXT NOT NULL,
        redoslijed INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (plan_id) REFERENCES planovi (id) ON DELETE CASCADE
      )
    ''');
    await db.execute('''
      CREATE TABLE stavke (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        trening_dan_id INTEGER NOT NULL,
        vjezba_id INTEGER NOT NULL,
        serije INTEGER NOT NULL CHECK (serije > 0),
        ponavljanja INTEGER CHECK (ponavljanja > 0),
        trajanje_s INTEGER CHECK (trajanje_s > 0),
        pauza_s INTEGER NOT NULL CHECK (pauza_s >= 0),
        redoslijed INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (trening_dan_id) REFERENCES trening_dani (id) ON DELETE CASCADE,
        FOREIGN KEY (vjezba_id) REFERENCES vjezbe (id) ON DELETE RESTRICT
      )
    ''');
    await db.execute('''
      CREATE TABLE raspored (
        dan_u_sedmici INTEGER PRIMARY KEY CHECK (dan_u_sedmici BETWEEN 1 AND 7),
        trening_dan_id INTEGER NOT NULL,
        FOREIGN KEY (trening_dan_id) REFERENCES trening_dani (id) ON DELETE CASCADE
      )
    ''');
    await db.execute('''
      CREATE TABLE odradjeni_treninzi (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        trening_dan_id INTEGER,
        naziv TEXT NOT NULL,
        datum TEXT NOT NULL,
        trajanje_s INTEGER NOT NULL,
        FOREIGN KEY (trening_dan_id) REFERENCES trening_dani (id) ON DELETE SET NULL
      )
    ''');

    final batch = db.batch();
    for (final vjezba in pocetneVjezbe) {
      batch.insert('vjezbe', vjezba.uMapu());
    }
    await batch.commit(noResult: true);
  }
  // Vježbe

  Future<List<Vjezba>> dohvatiVjezbe([String? grupa]) async {
    final redovi = await _db.query(
      'vjezbe',
      where: grupa == null ? null : 'grupa_misica = ?',
      whereArgs: grupa == null ? null : [grupa],
      orderBy: 'naziv',
    );
    return redovi.map(Vjezba.izMape).toList();
  }

  // Planovi

  Future<int> dodajPlan(Plan plan) => _db.insert('planovi', plan.uMapu());

  Future<List<Plan>> dohvatiPlanove() async {
    final redovi = await _db.query('planovi', orderBy: 'id DESC');
    return redovi.map(Plan.izMape).toList();
  }

  Future<void> izmijeniPlan(int id, Plan plan) =>
      _db.update('planovi', plan.uMapu(), where: 'id = ?', whereArgs: [id]);

  Future<void> obrisiPlan(int id) => _db.delete('planovi', where: 'id = ?', whereArgs: [id]);

  // Trening dani

  Future<int> dodajTreningDan(TreningDan dan) async {
    final rezultat = await _db.rawQuery(
      'SELECT COALESCE(MAX(redoslijed), -1) + 1 AS sljedeci FROM trening_dani WHERE plan_id = ?',
      [dan.planId],
    );
    final sljedeci = rezultat.first['sljedeci'] as int;
    return _db.insert('trening_dani', {...dan.uMapu(), 'redoslijed': sljedeci});
  }

  Future<List<TreningDan>> dohvatiTreningDane(int planId) async {
    final redovi = await _db.rawQuery('''
      SELECT d.id, d.plan_id, d.naziv, d.redoslijed, COUNT(s.id) AS broj_vjezbi
      FROM trening_dani d
      LEFT JOIN stavke s ON s.trening_dan_id = d.id
      WHERE d.plan_id = ?
      GROUP BY d.id
      ORDER BY d.redoslijed
    ''', [planId]);
    return redovi.map(TreningDan.izMape).toList();
  }

  Future<void> preimenujTreningDan(int id, String naziv) =>
      _db.update('trening_dani', {'naziv': naziv}, where: 'id = ?', whereArgs: [id]);

  Future<void> obrisiTreningDan(int id) => _db.delete('trening_dani', where: 'id = ?', whereArgs: [id]);



}