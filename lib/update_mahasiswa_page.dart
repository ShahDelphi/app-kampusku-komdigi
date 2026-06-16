import 'package:flutter/material.dart';
import 'mahasiswa_model.dart';
import 'mahasiswa_storage.dart';
import 'package:intl/intl.dart';

class UpdateMahasiswaPage extends StatefulWidget {
  final int nomor;
  final String nama;
  final String tanggalLahir;
  final String jenisKelamin;
  final String alamat;
  final String nomorTelepon;
  final String email;
  final String programStudi;
  final int index;

  const UpdateMahasiswaPage({
    Key? key,
    required this.nomor,
    required this.nama,
    required this.tanggalLahir,
    required this.jenisKelamin,
    required this.alamat,
    required this.nomorTelepon,
    required this.email,
    required this.programStudi,
    required this.index,
  }) : super(key: key);

  @override
  State<UpdateMahasiswaPage> createState() => _UpdateMahasiswaPageState();
}

class _UpdateMahasiswaPageState extends State<UpdateMahasiswaPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomorController;
  late TextEditingController _namaController;
  late TextEditingController _tanggalLahirController;
  late TextEditingController _alamatController;
  late TextEditingController _nomorTeleponController;
  late TextEditingController _emailController;
  late TextEditingController _programStudiController;
  late String _jenisKelamin;

  @override
  void initState() {
    super.initState();
    _nomorController = TextEditingController(text: widget.nomor.toString());
    _namaController = TextEditingController(text: widget.nama);
    _tanggalLahirController = TextEditingController(text: widget.tanggalLahir);
    _alamatController = TextEditingController(text: widget.alamat);
    _nomorTeleponController = TextEditingController(text: widget.nomorTelepon);
    _emailController = TextEditingController(text: widget.email);
    _programStudiController = TextEditingController(text: widget.programStudi);
    _jenisKelamin = widget.jenisKelamin == 'Laki-laki' ? 'L' : 'P';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Data'),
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
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      'Update Data Mahasiswa',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF008080)),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextFormField(
                          controller: _nomorController,
                          decoration: const InputDecoration(
                            labelText: 'NIM',
                            prefixIcon: Icon(Icons.edit),
                          ),
                          keyboardType: TextInputType.number,
                          validator: (value) => value == null || value.isEmpty ? 'NIM wajib diisi' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _namaController,
                          decoration: const InputDecoration(
                            labelText: 'Nama',
                            prefixIcon: Icon(Icons.person),
                          ),
                          validator: (value) => value == null || value.isEmpty ? 'Nama wajib diisi' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _tanggalLahirController,
                          decoration: const InputDecoration(
                            labelText: 'Tanggal Lahir',
                            prefixIcon: Icon(Icons.cake),
                          ),
                          readOnly: true,
                          onTap: () async {
                            FocusScope.of(context).requestFocus(FocusNode());
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: DateTime.tryParse(_tanggalLahirController.text) ?? DateTime.now(),
                              firstDate: DateTime(1950),
                              lastDate: DateTime.now(),
                            );
                            if (picked != null) {
                              _tanggalLahirController.text = DateFormat('yyyy-MM-dd').format(picked);
                            }
                          },
                          validator: (value) => value == null || value.isEmpty ? 'Tanggal lahir wajib diisi' : null,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const Icon(Icons.male),
                            const SizedBox(width: 8),
                            const Text('Jenis Kelamin:'),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                alignment: WrapAlignment.start,
                                spacing: 16,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<String>(
                                        value: 'L',
                                        groupValue: _jenisKelamin,
                                        onChanged: (value) {
                                          setState(() {
                                            _jenisKelamin = value!;
                                          });
                                        },
                                      ),
                                      const Text('Laki-laki'),
                                    ],
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<String>(
                                        value: 'P',
                                        groupValue: _jenisKelamin,
                                        onChanged: (value) {
                                          setState(() {
                                            _jenisKelamin = value!;
                                          });
                                        },
                                      ),
                                      const Text('Perempuan'),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _alamatController,
                          decoration: const InputDecoration(
                            labelText: 'Alamat',
                            prefixIcon: Icon(Icons.location_on),
                          ),
                          validator: (value) => value == null || value.isEmpty ? 'Alamat wajib diisi' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _nomorTeleponController,
                          decoration: const InputDecoration(
                            labelText: 'Nomor Telepon',
                            prefixIcon: Icon(Icons.phone),
                            hintText: 'Contoh: 08123456789',
                          ),
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Nomor telepon wajib diisi';
                            }
                            if (!RegExp(r'^[0-9+\-\s()]+$').hasMatch(value)) {
                              return 'Format nomor telepon tidak valid';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email),
                            hintText: 'Contoh: nama@email.com',
                          ),
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Email wajib diisi';
                            }
                            if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(value)) {
                              return 'Format email tidak valid';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _programStudiController,
                          decoration: const InputDecoration(
                            labelText: 'Program Studi',
                            prefixIcon: Icon(Icons.school),
                            hintText: 'Contoh: Teknik Informatika',
                          ),
                          validator: (value) => value == null || value.isEmpty ? 'Program studi wajib diisi' : null,
                        ),
                        const SizedBox(height: 32),
                        Center(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF008080),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                              textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                final mhs = Mahasiswa(
                                  nomor: int.tryParse(_nomorController.text) ?? 0,
                                  nama: _namaController.text,
                                  tanggalLahir: _tanggalLahirController.text,
                                  jenisKelamin: _jenisKelamin == 'L' ? 'Laki-laki' : 'Perempuan',
                                  alamat: _alamatController.text,
                                  nomorTelepon: _nomorTeleponController.text,
                                  email: _emailController.text,
                                  programStudi: _programStudiController.text,
                                );
                                await MahasiswaStorage.update(widget.index, mhs);
                                if (mounted) {
                                  Navigator.of(context).pop();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Data berhasil diupdate!')),
                                  );
                                }
                              }
                            },
                            child: const Text('SIMPAN'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}