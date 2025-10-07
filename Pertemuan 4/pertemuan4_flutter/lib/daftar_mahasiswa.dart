import 'package:flutter/material.dart';

class DaftarMahasiswaPage extends StatelessWidget {
  const DaftarMahasiswaPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy untuk demonstrasi
    final mahasiswa = [
      {
        'Nama': 'Nisrina Dwi Devina Sari',
        'NPM': '2310631250071',
        'Fakultas': 'Fakultas Ilmu Komputer',
        'Prodi': 'Sistem Informasi',
        'Email': '2310631250071@student.unsika.ac.id',
        'No. Telepon': '087876248743',
        'Alamat': 'Jl. Penegak No. 32'
      },
      {
        'Nama': 'Oxifer Dersen Jayadiningrat',
        'NPM': '231063121071',
        'Fakultas': 'Fakultas Teknik',
        'Prodi': 'Teknik Mesin',
        'Email': '231063121071@student.unsika.ac.id',
        'No. Telepon': '086841220897',
        'Alamat': 'Jl. Narogong No. 12'
      },
      {
        'Nama': 'Nova Clark Wijaya',
        'NPM': '231063128071',
        'Fakultas': 'Fakultas Hukum',
        'Prodi': 'Ilmu Hukum',
        'Email': '231063128071@student.unsika.ac.id',
        'No. Telepon': '08548900132345',
        'Alamat': 'Jl. Kapan No. 13'
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Mahasiswa')),
      body: mahasiswa.isEmpty
          ? const Center(child: Text('Belum ada data mahasiswa'))
          : ListView.builder(
              itemCount: mahasiswa.length,
              itemBuilder: (context, index) {
                final m = mahasiswa[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.person, size: 40),
                    title: Text(
                      m['Nama']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("NPM: ${m['NPM']}"),
                        Text("Fakultas: ${m['Fakultas']}"),
                        Text("Prodi: ${m['Prodi']}"),
                        Text("Email: ${m['Email']}"),
                        Text("No. Telp: ${m['No. Telepon']}"),
                        Text("Alamat: ${m['Alamat']}"),
                      ],
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}