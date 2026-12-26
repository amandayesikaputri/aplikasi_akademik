
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Akademik',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const DashboardPage(),
    );
  }
}

// HALAMAN DASHBOARD
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<Map<String, String>> daftarMahasiswa = [
    {
      'nama': 'Amanda Yesika Putri',
      'nim': '701240101',
      'email': 'amanda@email.com',
      'semester': '5',
    },
    {
      'nama': 'Budi Santoso',
      'nim': '2023002',
      'email': 'budi@email.com',
      'semester': '5',
    },
  ];

  // MEMBUKA FORM DAN MENERIMA DATA
  Future<void> _bukaFormTambah() async {
    final hasil = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (context) => const FormMahasiswaPage(),
      ),
    );

    if (!mounted) return;

    if (hasil != null) {
      setState(() {
        daftarMahasiswa.add(hasil);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mahasiswa berhasil ditambahkan'),
        ),
      );
    }
  }

  // MEMBUKA HALAMAN DETAIL
  void _bukaDetail(Map<String, String> mahasiswa) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            DetailMahasiswaPage(mahasiswa: mahasiswa),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Mahasiswa'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: daftarMahasiswa.length,
        itemBuilder: (context, index) {
          final mahasiswa = daftarMahasiswa[index];

          return KartuMahasiswa(
            mahasiswa: mahasiswa,
            onTap: () => _bukaDetail(mahasiswa),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _bukaFormTambah,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// HALAMAN FORM TAMBAH MAHASISWA
class FormMahasiswaPage extends StatefulWidget {
  const FormMahasiswaPage({super.key});

  @override
  State<FormMahasiswaPage> createState() =>
      _FormMahasiswaPageState();
}

class _FormMahasiswaPageState extends State<FormMahasiswaPage> {
  final namaController = TextEditingController();
  final nimController = TextEditingController();
  final emailController = TextEditingController();
  final semesterController = TextEditingController();

  @override
  void dispose() {
    namaController.dispose();
    nimController.dispose();
    emailController.dispose();
    semesterController.dispose();
    super.dispose();
  }

  void _simpanData() {
    if (namaController.text.trim().isEmpty ||
        nimController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        semesterController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua data harus diisi'),
        ),
      );
      return;
    }

    final dataBaru = {
      'nama': namaController.text.trim(),
      'nim': nimController.text.trim(),
      'email': emailController.text.trim(),
      'semester': semesterController.text.trim(),
    };

    Navigator.pop(context, dataBaru);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Mahasiswa'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Lengkap',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: nimController,
              decoration: const InputDecoration(
                labelText: 'NIM',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.badge),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: semesterController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Semester',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.school),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _simpanData,
                icon: const Icon(Icons.save),
                label: const Text('Simpan Mahasiswa'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// HALAMAN DETAIL MAHASISWA
class DetailMahasiswaPage extends StatelessWidget {
  final Map<String, String> mahasiswa;

  const DetailMahasiswaPage({
    super.key,
    required this.mahasiswa,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Mahasiswa'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 40,
                  child: Icon(Icons.person, size: 45),
                ),
                const SizedBox(height: 20),
                Text(
                  mahasiswa['nama'] ?? '',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(height: 30),
                BarisInfo(
                  label: 'NIM',
                  value: mahasiswa['nim'] ?? '',
                ),
                BarisInfo(
                  label: 'Email',
                  value: mahasiswa['email'] ?? '',
                ),
                BarisInfo(
                  label: 'Semester',
                  value: mahasiswa['semester'] ?? '',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// WIDGET KARTU MAHASISWA
class KartuMahasiswa extends StatelessWidget {
  final Map<String, String> mahasiswa;
  final VoidCallback onTap;

  const KartuMahasiswa({
    super.key,
    required this.mahasiswa,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.person),
        ),
        title: Text(
          mahasiswa['nama'] ?? '',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(mahasiswa['nim'] ?? ''),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

// WIDGET BARIS INFORMASI
class BarisInfo extends StatelessWidget {
  final String label;
  final String value;

  const BarisInfo({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 85,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
