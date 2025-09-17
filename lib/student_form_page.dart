import 'package:flutter/material.dart';
import 'student_service.dart';

class StudentFormPage extends StatefulWidget {
  final Color primaryDarkBlue;
  final Map<String, dynamic>? existingData; // null = tambah, ada = edit

  const StudentFormPage({
    super.key,
    required this.primaryDarkBlue,
    this.existingData,
  });

  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  final _formKey = GlobalKey<FormState>();
  final StudentService studentService = StudentService();

  // Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController nisnController = TextEditingController();
  final TextEditingController desaController = TextEditingController();
  final TextEditingController agamaController = TextEditingController();
  final TextEditingController jenisKelaminController = TextEditingController();
  final TextEditingController tempatLahirController = TextEditingController();
  final TextEditingController tanggalLahirController = TextEditingController();
  final TextEditingController noTeleponController = TextEditingController();
  final TextEditingController nikController = TextEditingController();
  final TextEditingController dusunController = TextEditingController();
  final TextEditingController kecamatanController = TextEditingController();
  final TextEditingController rtRwController = TextEditingController();
  final TextEditingController jalanController = TextEditingController();
  final TextEditingController kabupatenController = TextEditingController();
  final TextEditingController provinsiController = TextEditingController();
  final TextEditingController kodePosController = TextEditingController(); // Tambah controller untuk kode_pos

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.existingData != null) {
      nameController.text = widget.existingData!['name'] ?? '';
      nisnController.text = widget.existingData!['nisn'] ?? '';
      desaController.text = widget.existingData!['desa'] ?? '';
      agamaController.text = widget.existingData!['agama'] ?? '';
      jenisKelaminController.text = widget.existingData!['jenis_kelamin'] ?? '';
      tempatLahirController.text = widget.existingData!['tempat_lahir'] ?? '';
      tanggalLahirController.text = widget.existingData!['tanggal_lahir'] ?? '';
      noTeleponController.text = widget.existingData!['no_telepon'] ?? '';
      nikController.text = widget.existingData!['nik'] ?? '';
      dusunController.text = widget.existingData!['dusun'] ?? '';
      kecamatanController.text = widget.existingData!['kecamatan'] ?? '';
      rtRwController.text = widget.existingData!['rt_rw'] ?? '';
      jalanController.text = widget.existingData!['jalan'] ?? '';
      kabupatenController.text = widget.existingData!['kabupaten'] ?? '';
      provinsiController.text = widget.existingData!['provinsi'] ?? '';
      kodePosController.text = widget.existingData!['kode_pos'] ?? ''; // Isi data existing untuk kode_pos
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    nisnController.dispose();
    desaController.dispose();
    agamaController.dispose();
    jenisKelaminController.dispose();
    tempatLahirController.dispose();
    tanggalLahirController.dispose();
    noTeleponController.dispose();
    nikController.dispose();
    dusunController.dispose();
    kecamatanController.dispose();
    rtRwController.dispose();
    jalanController.dispose();
    kabupatenController.dispose();
    provinsiController.dispose();
    kodePosController.dispose(); // Dispose controller kode_pos
    super.dispose();
  }

  Future<void> _saveStudent() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
      });

      final studentData = {
        'name': nameController.text.trim(),
        'nisn': nisnController.text.trim(),
        'desa': desaController.text.trim(),
        'agama': agamaController.text.trim(),
        'jenis_kelamin': jenisKelaminController.text.trim(),
        'tempat_lahir': tempatLahirController.text.trim(),
        'tanggal_lahir': tanggalLahirController.text.trim(),
        'no_telepon': noTeleponController.text.trim(),
        'nik': nikController.text.trim(),
        'dusun': dusunController.text.trim(),
        'kecamatan': kecamatanController.text.trim(),
        'rt_rw': rtRwController.text.trim(),
        'jalan': jalanController.text.trim(),
        'kabupaten': kabupatenController.text.trim(),
        'provinsi': provinsiController.text.trim(),
        'kode_pos': kodePosController.text.trim(), // Tambahkan kode_pos ke data
      };

      try {
        if (widget.existingData == null) {
          await studentService.addStudent(studentData);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Data siswa berhasil ditambahkan')),
            );
          }
        } else {
          final id = widget.existingData!['id'] ?? widget.existingData!['nisn'];
          await studentService.updateStudent(id, studentData);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Data siswa berhasil diperbarui')),
            );
          }
        }

        if (mounted) {
          Navigator.pop(context, true);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Gagal menyimpan data: $e')),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            isLoading = false;
          });
        }
      }
    }
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) =>
            value == null || value.isEmpty ? '$label wajib diisi' : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existingData != null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: widget.primaryDarkBlue,
        title: Text(isEdit ? 'Edit Data Siswa' : 'Tambah Siswa'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildTextField(label: 'Nama Lengkap', controller: nameController),
              _buildTextField(
                label: 'NISN',
                controller: nisnController,
                keyboardType: TextInputType.number,
              ),
              _buildTextField(label: 'Desa', controller: desaController),
              _buildTextField(label: 'Agama', controller: agamaController),
              _buildTextField(label: 'Jenis Kelamin', controller: jenisKelaminController),
              _buildTextField(label: 'Tempat Lahir', controller: tempatLahirController),
              _buildTextField(label: 'Tanggal Lahir', controller: tanggalLahirController),
              _buildTextField(
                label: 'No Telepon',
                controller: noTeleponController,
                keyboardType: TextInputType.phone,
              ),
              _buildTextField(
                label: 'NIK',
                controller: nikController,
                keyboardType: TextInputType.number,
              ),
              _buildTextField(label: 'Dusun', controller: dusunController),
              _buildTextField(label: 'Kecamatan', controller: kecamatanController),
              _buildTextField(
                label: 'RT/RW',
                controller: rtRwController,
                keyboardType: TextInputType.text,
              ),
              _buildTextField(label: 'Jalan', controller: jalanController),
              _buildTextField(label: 'Kabupaten', controller: kabupatenController),
              _buildTextField(label: 'Provinsi', controller: provinsiController),
              _buildTextField(
                label: 'Kode Pos',
                controller: kodePosController,
                keyboardType: TextInputType.number, // Sesuaikan dengan kebutuhan
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.primaryDarkBlue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: isLoading ? null : _saveStudent,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(
                        isEdit ? 'Update' : 'Simpan',
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}