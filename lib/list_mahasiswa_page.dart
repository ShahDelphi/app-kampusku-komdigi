import 'package:flutter/material.dart';
import 'detail_mahasiswa_page.dart';
import 'input_mahasiswa_page.dart';
import 'update_mahasiswa_page.dart';
import 'mahasiswa_model.dart';
import 'mahasiswa_storage.dart';

class ListMahasiswaPage extends StatefulWidget {
  const ListMahasiswaPage({Key? key}) : super(key: key);

  @override
  State<ListMahasiswaPage> createState() => _ListMahasiswaPageState();
}

class _ListMahasiswaPageState extends State<ListMahasiswaPage> {
  List<Mahasiswa> _mahasiswa = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    _mahasiswa = await MahasiswaStorage.getAll();
    setState(() => _loading = false);
  }

  void _showMahasiswaDialog(BuildContext context, int index, Mahasiswa mhs) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pilihan'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Lihat Data'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => DetailMahasiswaPage(
                        nomor: mhs.nomor,
                        nama: mhs.nama,
                        tanggalLahir: mhs.tanggalLahir,
                        jenisKelamin: mhs.jenisKelamin,
                        alamat: mhs.alamat,
                        nomorTelepon: mhs.nomorTelepon,
                        email: mhs.email,
                        programStudi: mhs.programStudi
                      ),
                    ),
                  );
                },
              ),
              ListTile(
                title: const Text('Update Data'),
                onTap: () async {
                  Navigator.pop(context);
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => UpdateMahasiswaPage(
                        nomor: mhs.nomor,
                        nama: mhs.nama,
                        tanggalLahir: mhs.tanggalLahir,
                        jenisKelamin: mhs.jenisKelamin,
                        alamat: mhs.alamat,
                        nomorTelepon: mhs.nomorTelepon,
                        email: mhs.email,
                        programStudi: mhs.programStudi,
                        index: index,
                      ),
                    ),
                  );
                  _loadData();
                },
              ),
              ListTile(
                title: const Text('Hapus Data'),
                onTap: () async {
                  Navigator.pop(context);
                  await MahasiswaStorage.delete(index);
                  _loadData();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Mahasiswa'),
        backgroundColor: const Color(0xFF008080),
        foregroundColor: Colors.white,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB2DFDB), Color(0xFF008080)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _mahasiswa.isEmpty
                ? const Center(child: Text('Belum ada data mahasiswa.'))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: _mahasiswa.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      final mhs = _mahasiswa[index];
                      return ListTile(
                        title: Text(mhs.nama),
                        onTap: () => _showMahasiswaDialog(context, index, mhs),
                      );
                    },
                  ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 16.0, right: 8.0),
        child: Align(
          alignment: Alignment.bottomRight,
          child: FloatingActionButton.extended(
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const InputMahasiswaPage()),
              );
              _loadData();
            },
            icon: const Icon(Icons.add),
            label: const Text('INPUT DATA'),
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
    );
  }
}
