
class Mahasiswa {
  final int? id;
  final String nama;
  final String nim;
  final String email;
  final int semester;
  final double ipk;

  Mahasiswa({
    this.id,
    required this.nama,
    required this.nim,
    required this.email,
    required this.semester,
    required this.ipk,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'nim': nim,
      'email': email,
      'semester': semester,
      'ipk': ipk,
    };
  }

  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      nim: map['nim'] as String,
      email: map['email'] as String,
      semester: map['semester'] as int,
      ipk: (map['ipk'] as num).toDouble(),
    );
  }
}
