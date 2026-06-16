class Mahasiswa {
  int nomor;
  String nama;
  String tanggalLahir;
  String jenisKelamin;
  String alamat;
  String nomorTelepon;
  String email;
  String programStudi;

  Mahasiswa({
    required this.nomor,
    required this.nama,
    required this.tanggalLahir,
    required this.jenisKelamin,
    required this.alamat,
    required this.nomorTelepon,
    required this.email,
    required this.programStudi,
  });

  factory Mahasiswa.fromJson(Map<String, dynamic> json) {
    return Mahasiswa(
      nomor: json['nomor'],
      nama: json['nama'],
      tanggalLahir: json['tanggalLahir'],
      jenisKelamin: json['jenisKelamin'],
      alamat: json['alamat'],
      nomorTelepon: json['nomorTelepon'] ?? '',
      email: json['email'] ?? '',
      programStudi: json['programStudi'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nomor': nomor,
      'nama': nama,
      'tanggalLahir': tanggalLahir,
      'jenisKelamin': jenisKelamin,
      'alamat': alamat,
      'nomorTelepon': nomorTelepon,
      'email': email,
      'programStudi': programStudi,
    };
  }
}