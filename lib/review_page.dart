import 'package:flutter/material.dart';
import 'home_page.dart';

class ReviewPage extends StatelessWidget {
  final Color primaryDarkBlue;
  final String nisn;
  final String name;
  final String jenisKelamin;
  final String agama;
  final String tempatTanggalLahir;
  final String noTelepon;
  final String nik;
  final Map<String, String> alamat;
  final String namaAyah;
  final String namaIbu;
  final String? namaWali;
  final String alamatOrtu;

  const ReviewPage({
    super.key,
    required this.primaryDarkBlue,
    required this.nisn,
    required this.name,
    required this.jenisKelamin,
    required this.agama,
    required this.tempatTanggalLahir,
    required this.noTelepon,
    required this.nik,
    required this.alamat,
    required this.namaAyah,
    required this.namaIbu,
    this.namaWali,
    required this.alamatOrtu,
  });

  Widget _buildAlamat() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: alamat.entries
          .map((e) => Text("${e.key}: ${e.value}"))
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryDarkBlue,
        title: const Text("Review Data"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text("NISN: $nisn"),
            Text("Nama: $name"),
            Text("Jenis Kelamin: $jenisKelamin"),
            Text("Agama: $agama"),
            Text("Tempat & Tanggal Lahir: $tempatTanggalLahir"),
            Text("No Telepon: $noTelepon"),
            Text("NIK: $nik"),
            const SizedBox(height: 10),
            const Text("Alamat:", style: TextStyle(fontWeight: FontWeight.bold)),
            _buildAlamat(),
            const SizedBox(height: 10),
            const Text("Orang Tua/Wali:", style: TextStyle(fontWeight: FontWeight.bold)),
            Text("Ayah: $namaAyah"),
            Text("Ibu: $namaIbu"),
            if (namaWali != null && namaWali!.isNotEmpty) Text("Wali: $namaWali"),
            Text("Alamat Orang Tua/Wali: $alamatOrtu"),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryDarkBlue,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
              ),
              child: const Text("Selesai"),
              onPressed: () {
                Navigator.pop(context, {
                  "nisn": nisn,
                  "name": name,
                  "jenis_kelamin": jenisKelamin,
                  "agama": agama,
                  "tempat_tanggal_lahir": tempatTanggalLahir,
                  "no_telepon": noTelepon,
                  "nik": nik,
                  "jalan": alamat["jalan"],
                  "rt_rw": alamat["rt_rw"],
                  "dusun": alamat["dusun"],
                  "desa": alamat["desa"],
                  "kecamatan": alamat["kecamatan"],
                  "kabupaten": alamat["kabupaten"],
                  "provinsi": alamat["provinsi"],
                  "kode_pos": alamat["kode_pos"],
                  "ayah": namaAyah,
                  "ibu": namaIbu,
                  "wali": namaWali ?? "",
                  "alamat_ortu": alamatOrtu,
                });
              },
            )
          ],
        ),
      ),
    );
  }
}
