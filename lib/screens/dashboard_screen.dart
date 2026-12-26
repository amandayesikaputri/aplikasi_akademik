
import 'package:flutter/material.dart';

import '../models/mahasiswa.dart';
import '../models/mata_kuliah.dart';
import '../services/akademik_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final AkademikService _service = AkademikService();

  List<Mahasiswa> daftarMahasiswa = [];
  List<MataKuliah> daftarMataKuliah = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => isLoading = true);

    try {
      await _service.isiDataAwalJikaKosong();

      final mahasiswa = await _service.getMahasiswa();
      final mataKuliah = await _service.getMataKuliah();

      if (!mounted) return;

      setState(() {
        daftarMahasiswa = mahasiswa;
        daftarMataKuliah = mataKuliah;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => isLoading = false);
      _showMessage('Gagal memuat data: $e');
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // FORM MAHASISWA

  Future<void> _formMahasiswa({Mahasiswa? mahasiswa}) async {
    final formKey = GlobalKey<FormState>();

    final namaController =
        TextEditingController(text: mahasiswa?.nama ?? '');
    final nimController =
        TextEditingController(text: mahasiswa?.nim ?? '');
    final emailController =
        TextEditingController(text: mahasiswa?.email ?? '');
    final semesterController =
        TextEditingController(text: mahasiswa?.semester.toString() ?? '');
    final ipkController =
        TextEditingController(text: mahasiswa?.ipk.toString() ?? '');

    try {
      final simpan = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(
            mahasiswa == null ? 'Tambah Mahasiswa' : 'Edit Mahasiswa',
          ),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _field(namaController, 'Nama Lengkap'),
                  _field(nimController, 'NIM'),
                  _field(emailController, 'Email'),
                  _field(
                    semesterController,
                    'Semester',
                    keyboard: TextInputType.number,
                  ),
                  _field(
                    ipkController,
                    'IPK',
                    keyboard: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, true);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      );

      if (simpan != true) return;

      final data = Mahasiswa(
        id: mahasiswa?.id,
        nama: namaController.text.trim(),
        nim: nimController.text.trim(),
        email: emailController.text.trim(),
        semester: int.parse(semesterController.text),
        ipk: double.parse(ipkController.text.replaceAll(',', '.')),
      );

      if (mahasiswa == null) {
        await _service.tambahMahasiswa(data);
      } else {
        await _service.ubahMahasiswa(data);
      }

      await _loadData();
      if (mounted) {
        _showMessage('Data mahasiswa berhasil disimpan');
      }
    } catch (e) {
      if (mounted) _showMessage('Gagal menyimpan mahasiswa: $e');
    } finally {
      namaController.dispose();
      nimController.dispose();
      emailController.dispose();
      semesterController.dispose();
      ipkController.dispose();
    }
  }

  // FORM MATA KULIAH

  Future<void> _formMataKuliah({MataKuliah? mataKuliah}) async {
    final formKey = GlobalKey<FormState>();

    final kodeController =
        TextEditingController(text: mataKuliah?.kode ?? '');
    final namaController =
        TextEditingController(text: mataKuliah?.nama ?? '');
    final sksController =
        TextEditingController(text: mataKuliah?.sks.toString() ?? '');
    final dosenController =
        TextEditingController(text: mataKuliah?.dosen ?? '');

    try {
      final simpan = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(
            mataKuliah == null ? 'Tambah Mata Kuliah' : 'Edit Mata Kuliah',
          ),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _field(kodeController, 'Kode Mata Kuliah'),
                  _field(namaController, 'Nama Mata Kuliah'),
                  _field(
                    sksController,
                    'Jumlah SKS',
                    keyboard: TextInputType.number,
                  ),
                  _field(dosenController, 'Nama Dosen'),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(dialogContext, true);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      );

      if (simpan != true) return;

      final data = MataKuliah(
        id: mataKuliah?.id,
        kode: kodeController.text.trim(),
        nama: namaController.text.trim(),
        sks: int.parse(sksController.text),
        dosen: dosenController.text.trim(),
      );

      if (mataKuliah == null) {
        await _service.tambahMataKuliah(data);
      } else {
        await _service.ubahMataKuliah(data);
      }

      await _loadData();
      if (mounted) {
        _showMessage('Data mata kuliah berhasil disimpan');
      }
    } catch (e) {
      if (mounted) _showMessage('Gagal menyimpan mata kuliah: $e');
    } finally {
      kodeController.dispose();
      namaController.dispose();
      sksController.dispose();
      dosenController.dispose();
    }
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    TextInputType keyboard = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return '$label wajib diisi';
          }

          if (label == 'Semester' || label == 'Jumlah SKS') {
            if (int.tryParse(value) == null) {
              return 'Masukkan angka yang valid';
            }
          }

          if (label == 'IPK') {
            final ipk = double.tryParse(value.replaceAll(',', '.'));
            if (ipk == null || ipk < 0 || ipk > 4) {
              return 'IPK harus antara 0 sampai 4';
            }
          }

          return null;
        },
      ),
    );
  }

  // HAPUS DATA

  Future<void> _hapusMahasiswa(Mahasiswa mahasiswa) async {
    final yakin = await _konfirmasiHapus(mahasiswa.nama);
    if (yakin != true) return;

    try {
      await _service.hapusMahasiswa(mahasiswa.id!);
      await _loadData();
      if (mounted) _showMessage('Mahasiswa berhasil dihapus');
    } catch (e) {
      if (mounted) _showMessage('Gagal menghapus data: $e');
    }
  }

  Future<void> _hapusMataKuliah(MataKuliah mataKuliah) async {
    final yakin = await _konfirmasiHapus(mataKuliah.nama);
    if (yakin != true) return;

    try {
      await _service.hapusMataKuliah(mataKuliah.id!);
      await _loadData();
      if (mounted) _showMessage('Mata kuliah berhasil dihapus');
    } catch (e) {
      if (mounted) _showMessage('Gagal menghapus data: $e');
    }
  }

  Future<bool?> _konfirmasiHapus(String nama) {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Yakin ingin menghapus "$nama"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  // TAMPILAN

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Aplikasi Akademik'),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.people),
                text: 'Mahasiswa',
              ),
              Tab(
                icon: Icon(Icons.menu_book),
                text: 'Mata Kuliah',
              ),
            ],
          ),
        ),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(
                children: [
                  _buildMahasiswaList(),
                  _buildMataKuliahList(),
                ],
              ),
        floatingActionButton: Builder(
          builder: (context) {
            final tabController = DefaultTabController.of(context);

            return FloatingActionButton(
              onPressed: () {
                if (tabController.index == 0) {
                  _formMahasiswa();
                } else {
                  _formMataKuliah();
                }
              },
              child: const Icon(Icons.add),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMahasiswaList() {
    if (daftarMahasiswa.isEmpty) {
      return const Center(child: Text('Belum ada data mahasiswa'));
    }

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: daftarMahasiswa.length,
        itemBuilder: (context, index) {
          final mahasiswa = daftarMahasiswa[index];

          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.person),
              ),
              title: Text(mahasiswa.nama),
              subtitle: Text(
                'NIM: ${mahasiswa.nim}\n'
                'Semester: ${mahasiswa.semester} • IPK: ${mahasiswa.ipk}',
              ),
              isThreeLine: true,
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    _formMahasiswa(mahasiswa: mahasiswa);
                  } else if (value == 'hapus') {
                    _hapusMahasiswa(mahasiswa);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'edit',
                    child: Text('Edit'),
                  ),
                  PopupMenuItem(
                    value: 'hapus',
                    child: Text('Hapus'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMataKuliahList() {
    if (daftarMataKuliah.isEmpty) {
      return const Center(child: Text('Belum ada data mata kuliah'));
    }

    return RefreshIndicator(
      onRefresh: _loadData,
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: daftarMataKuliah.length,
        itemBuilder: (context, index) {
          final mataKuliah = daftarMataKuliah[index];

          return Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.book),
              ),
              title: Text(mataKuliah.nama),
              subtitle: Text(
                '${mataKuliah.kode} • ${mataKuliah.sks} SKS\n'
                'Dosen: ${mataKuliah.dosen}',
              ),
              isThreeLine: true,
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    _formMataKuliah(mataKuliah: mataKuliah);
                  } else if (value == 'hapus') {
                    _hapusMataKuliah(mataKuliah);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'edit',
                    child: Text('Edit'),
                  ),
                  PopupMenuItem(
                    value: 'hapus',
                    child: Text('Hapus'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
