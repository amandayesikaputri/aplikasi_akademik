
class MataKuliah {
  final int? id;
  final String kode;
  final String nama;
  final int sks;
  final String dosen;

  MataKuliah({
    this.id,
    required this.kode,
    required this.nama,
    required this.sks,
    required this.dosen,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'kode': kode,
      'nama': nama,
      'sks': sks,
      'dosen': dosen,
    };
  }

  factory MataKuliah.fromMap(Map<String, dynamic> map) {
    return MataKuliah(
      id: map['id'] as int?,
      kode: map['kode'] as String,
      nama: map['nama'] as String,
      sks: map['sks'] as int,
      dosen: map['dosen'] as String,
    );
  }
}
