
import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';
import 'database_helper.dart';

class AkademikService {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // MAHASISWA

  Future<List<Mahasiswa>> getMahasiswa() async {
    return await _db.getAllMahasiswa();
  }

  Future<int> tambahMahasiswa(Mahasiswa mahasiswa) async {
    return await _db.insertMahasiswa(mahasiswa);
  }

  Future<int> ubahMahasiswa(Mahasiswa mahasiswa) async {
    return await _db.updateMahasiswa(mahasiswa);
  }

  Future<int> hapusMahasiswa(int id) async {
    return await _db.deleteMahasiswa(id);
  }

  // MATA KULIAH

  Future<List<MataKuliah>> getMataKuliah() async {
    return await _db.getAllMataKuliah();
  }

  Future<int> tambahMataKuliah(MataKuliah mataKuliah) async {
    return await _db.insertMataKuliah(mataKuliah);
  }

  Future<int> ubahMataKuliah(MataKuliah mataKuliah) async {
    return await _db.updateMataKuliah(mataKuliah);
  }

  Future<int> hapusMataKuliah(int id) async {
    return await _db.deleteMataKuliah(id);
  }

  // DATA AWAL

  Future<void> isiDataAwalJikaKosong() async {
    final mahasiswa = await getMahasiswa();
    final mataKuliah = await getMataKuliah();

    if (mahasiswa.isEmpty && mataKuliah.isEmpty) {
      await tambahMahasiswa(
        Mahasiswa(
          nama: 'Rina Amelia',
          nim: '2023001',
          email: 'rina@email.com',
          semester: 5,
          ipk: 3.75,
        ),
      );

      await tambahMahasiswa(
        Mahasiswa(
          nama: 'Budi Santoso',
          nim: '2023002',
          email: 'budi@email.com',
          semester: 5,
          ipk: 3.60,
        ),
      );

      await tambahMataKuliah(
        MataKuliah(
          kode: 'SI101',
          nama: 'Pemrograman Mobile',
          sks: 3,
          dosen: 'Ahmad Nasukha',
        ),
      );
    }
  }
}
