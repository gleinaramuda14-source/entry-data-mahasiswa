import 'dart:io';

class Mahasiswa {
  String nama;
  String nim;
  String jurusan;

  Mahasiswa(this.nama, this.nim, this.jurusan);

  void tampilkanDetail() {
    print('--- Detail Mahasiswa ---');
    print('Nama   : $nama');
    print('NIM    : $nim');
    print('Jurusan: $jurusan');
  }
}

void main() {
  List<Mahasiswa> daftarMahasiswa = [];

  print('=== Entri Data Mahasiswa (Minimal 10) ===');
  for (int i = 0; i < 10; i++) {
    print('\nMahasiswa ke-${i + 1}:');
    stdout.write('Masukkan Nama    : ');
    String nama = stdin.readLineSync() ?? '';
    stdout.write('Masukkan NIM     : ');
    String nim = stdin.readLineSync() ?? '';
    stdout.write('Masukkan Jurusan : ');
    String jurusan = stdin.readLineSync() ?? '';

    daftarMahasiswa.add(Mahasiswa(nama, nim, jurusan));
  }

  // Menampilkan semua data mahasiswa (opsional)
  print('\n=== Daftar Mahasiswa ===');
  for (int i = 0; i < daftarMahasiswa.length; i++) {
    print('${i + 1}. ${daftarMahasiswa[i].nama} (${daftarMahasiswa[i].nim})');
  }

  // Cari mahasiswa berdasarkan NIM
  stdout.write('\nMasukkan NIM untuk mencari data mahasiswa: ');
  String nimCari = stdin.readLineSync() ?? '';

  Mahasiswa? hasilCari = daftarMahasiswa.firstWhere(
    (mhs) => mhs.nim == nimCari,
    orElse: () => Mahasiswa('', '', ''),
  );

  if (hasilCari.nim.isEmpty) {
    print('Data mahasiswa dengan NIM $nimCari tidak ditemukan.');
  } else {
    hasilCari.tampilkanDetail();
  }
}
