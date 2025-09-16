import 'package:flutter/material.dart';
import 'student_form_page.dart';

class HomePage extends StatefulWidget {
  final Color primaryDarkBlue;
  final Map<String, dynamic> studentData;

  const HomePage({
    super.key,
    required this.primaryDarkBlue,
    this.studentData = const {},
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Map<String, dynamic> studentData;

  @override
  void initState() {
    super.initState();
    studentData = widget.studentData;
  }

  Widget _buildCard(String title, Map<String, String> data) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const Divider(),
            ...data.entries.map((e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text("${e.key}: ${e.value.isNotEmpty ? e.value : "-"}"),
                ))
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: widget.primaryDarkBlue,
        title: const Text("Home"),
      ),
      body: studentData.isEmpty
          ? const Center(
              child: Text("Belum ada data siswa", style: TextStyle(fontSize: 18)),
            )
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                _buildCard("Data Siswa", {
                  "NISN": studentData["nisn"] ?? "",
                  "Nama": studentData["name"] ?? "",
                  "Jenis Kelamin": studentData["jenis_kelamin"] ?? "",
                  "Agama": studentData["agama"] ?? "",
                  "Tempat & Tanggal Lahir": studentData["tempat_tanggal_lahir"] ?? "",
                  "No Telepon": studentData["no_telepon"] ?? "",
                  "NIK": studentData["nik"] ?? "",
                }),
                _buildCard("Alamat", {
                  "Jalan": studentData["jalan"] ?? "",
                  "RT/RW": studentData["rt_rw"] ?? "",
                  "Dusun": studentData["dusun"] ?? "",
                  "Desa": studentData["desa"] ?? "",
                  "Kecamatan": studentData["kecamatan"] ?? "",
                  "Kabupaten": studentData["kabupaten"] ?? "",
                  "Provinsi": studentData["provinsi"] ?? "",
                  "Kode Pos": studentData["kode_pos"] ?? "",
                }),
                _buildCard("Orang Tua / Wali", {
                  "Nama Ayah": studentData["ayah"] ?? "",
                  "Nama Ibu": studentData["ibu"] ?? "",
                  "Nama Wali": studentData["wali"] ?? "",
                  "Alamat": studentData["alamat_ortu"] ?? "",
                }),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.edit),
                    label: const Text("Edit Data"),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: widget.primaryDarkBlue,
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14)),
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => StudentFormPage(
                            primaryDarkBlue: widget.primaryDarkBlue,
                            existingData: studentData,
                          ),
                        ),
                      );
                      if (result != null && result is Map<String, dynamic>) {
                        setState(() => studentData = result);
                      }
                    },
                  ),
                ),
                const SizedBox(height: 80), // ruang untuk FAB
              ],
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: widget.primaryDarkBlue,
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  StudentFormPage(primaryDarkBlue: widget.primaryDarkBlue),
            ),
          );
          if (result != null && result is Map<String, dynamic>) {
            setState(() => studentData = result);
          }
        },
        tooltip: "Create Data",
        child: const Icon(Icons.add),
      ),
    );
  }
}
