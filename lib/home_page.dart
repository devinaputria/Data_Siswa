import 'package:flutter/material.dart';
import 'student_form_page.dart';
import 'student_service.dart';

// KOMENTAR: Widget untuk halaman utama yang menampilkan daftar siswa
class HomePage extends StatefulWidget {
  final Color primaryDarkBlue;

  const HomePage({
    super.key,
    required this.primaryDarkBlue,
  });

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final StudentService studentService = StudentService();
  List<Map<String, dynamic>> students = [];
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _testConnectionAndFetch(); // KOMENTAR: Uji koneksi sebelum ambil data
  }

  // KOMENTAR: Fungsi untuk menguji koneksi dan mengambil data siswa
  Future<void> _testConnectionAndFetch() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });
    try {
      await studentService.testConnection();
      await _fetchStudents();
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoading = false;
          errorMessage = 'Gagal menghubungkan ke database: $e';
        });
      }
      print('Error koneksi: $e');
    }
  }

  // KOMENTAR: Fungsi untuk mengambil data siswa dari Supabase
  Future<void> _fetchStudents() async {
    try {
      final response = await studentService.getStudents();
      if (mounted) {
        setState(() {
          students = response;
          isLoading = false;
        });
      }
      print('Berhasil memuat siswa: $students'); // Debug log
    } catch (e) {
      if (mounted) {
        setState(() {
          isLoading = false;
          errorMessage = 'Gagal memuat data siswa: $e';
        });
      }
      print('Error memuat data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: widget.primaryDarkBlue,
        title: const Text('Daftar Siswa'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(errorMessage!, style: const TextStyle(fontSize: 18, color: Colors.red)),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: _testConnectionAndFetch,
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                )
              : students.isEmpty
                  ? const Center(
                      child: Text('Belum ada data siswa', style: TextStyle(fontSize: 18)),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: students.length,
                      itemBuilder: (context, index) {
                        final student = students[index];
                        return Dismissible(
                          key: Key(student['nisn']),
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(Icons.delete, color: Colors.white),
                          ),
                          onDismissed: (direction) async {
                            try {
                              await studentService.deleteStudent(student['nisn']);
                              setState(() {
                                students.removeAt(index);
                              });
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Data ${student['name']} dihapus')),
                                );
                              }
                            } catch (e) {
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Gagal menghapus data: $e')),
                                );
                              }
                              print('Error menghapus: $e');
                            }
                          },
                          child: ListTile(
                            title: Text(student['name']),
                            subtitle: Text('NISN: ${student['nisn']} | Desa: ${student['desa']}'),
                            onTap: () async {
                              // KOMENTAR: Buka form untuk edit data
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => StudentFormPage(
                                    primaryDarkBlue: widget.primaryDarkBlue,
                                    existingData: student,
                                  ),
                                ),
                              );
                              if (result != null && result is Map<String, dynamic>) {
                                await _fetchStudents(); // KOMENTAR: Perbarui daftar setelah edit
                              }
                            },
                          ),
                        );
                      },
                    ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: widget.primaryDarkBlue,
        onPressed: () async {
          // KOMENTAR: Buka form untuk data baru
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => StudentFormPage(primaryDarkBlue: widget.primaryDarkBlue),
            ),
          );
          if (result != null && result is Map<String, dynamic>) {
            await _fetchStudents(); // KOMENTAR: Perbarui daftar setelah simpan baru
          }
        },
        tooltip: 'Tambah Data',
        child: const Icon(Icons.add),
      ),
    );
  }
}