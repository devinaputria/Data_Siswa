import 'package:flutter/material.dart';
import 'review_page.dart';

class StudentFormPage extends StatefulWidget {
  final Color primaryDarkBlue;
  final Map<String, dynamic>? existingData;

  const StudentFormPage({
    super.key,
    required this.primaryDarkBlue,
    this.existingData,
  });

  @override
  _StudentFormPageState createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Data Siswa
  late TextEditingController nisnController;
  late TextEditingController nameController;
  late String jenisKelamin;
  late TextEditingController agamaController;
  late TextEditingController tempatLahirController;
  late TextEditingController tanggalLahirController;
  late TextEditingController noTeleponController;
  late TextEditingController nikController;

  // Alamat
  late TextEditingController jalanController;
  late TextEditingController rtRwController;
  late TextEditingController dusunController;
  late TextEditingController desaController;
  late TextEditingController kecamatanController;
  late TextEditingController kabupatenController;
  late TextEditingController provinsiController;
  late TextEditingController kodePosController;

  // Orang Tua/Wali
  late TextEditingController ayahController;
  late TextEditingController ibuController;
  late TextEditingController waliController;
  late TextEditingController alamatOrtuController;

  @override
  void initState() {
    super.initState();

    nisnController = TextEditingController(text: widget.existingData?["nisn"] ?? "");
    nameController = TextEditingController(text: widget.existingData?["name"] ?? "");
    jenisKelamin = widget.existingData?["jenis_kelamin"] ?? "Laki-laki";
    agamaController = TextEditingController(text: widget.existingData?["agama"] ?? "");
    tempatLahirController = TextEditingController(text: widget.existingData?["tempat_lahir"] ?? "");
    tanggalLahirController = TextEditingController(text: widget.existingData?["tanggal_lahir"] ?? "");
    noTeleponController = TextEditingController(text: widget.existingData?["no_telepon"] ?? "");
    nikController = TextEditingController(text: widget.existingData?["nik"] ?? "");

    jalanController = TextEditingController(text: widget.existingData?["jalan"] ?? "");
    rtRwController = TextEditingController(text: widget.existingData?["rt_rw"] ?? "");
    dusunController = TextEditingController(text: widget.existingData?["dusun"] ?? "");
    desaController = TextEditingController(text: widget.existingData?["desa"] ?? "");
    kecamatanController = TextEditingController(text: widget.existingData?["kecamatan"] ?? "");
    kabupatenController = TextEditingController(text: widget.existingData?["kabupaten"] ?? "");
    provinsiController = TextEditingController(text: widget.existingData?["provinsi"] ?? "");
    kodePosController = TextEditingController(text: widget.existingData?["kode_pos"] ?? "");

    ayahController = TextEditingController(text: widget.existingData?["ayah"] ?? "");
    ibuController = TextEditingController(text: widget.existingData?["ibu"] ?? "");
    waliController = TextEditingController(text: widget.existingData?["wali"] ?? "");
    alamatOrtuController = TextEditingController(text: widget.existingData?["alamat_ortu"] ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: widget.primaryDarkBlue,
        title: const Text("Form Data Siswa"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Data Siswa
              TextFormField(controller: nisnController, decoration: const InputDecoration(labelText: "NISN"), validator: (v)=>v!.isEmpty?"Wajib diisi":null),
              TextFormField(controller: nameController, decoration: const InputDecoration(labelText: "Nama Lengkap"), validator: (v)=>v!.isEmpty?"Wajib diisi":null),

              DropdownButtonFormField<String>(
                value: jenisKelamin,
                decoration: const InputDecoration(labelText: "Jenis Kelamin"),
                items: const [
                  DropdownMenuItem(value: "Laki-laki", child: Text("Laki-laki")),
                  DropdownMenuItem(value: "Perempuan", child: Text("Perempuan")),
                ],
                onChanged: (val) => setState(()=>jenisKelamin=val!),
              ),

              TextFormField(controller: agamaController, decoration: const InputDecoration(labelText: "Agama"), validator: (v)=>v!.isEmpty?"Wajib diisi":null),
              TextFormField(controller: tempatLahirController, decoration: const InputDecoration(labelText: "Tempat Lahir"), validator: (v)=>v!.isEmpty?"Wajib diisi":null),
              TextFormField(controller: tanggalLahirController, decoration: const InputDecoration(labelText: "Tanggal Lahir (dd/mm/yyyy)"), validator: (v)=>v!.isEmpty?"Wajib diisi":null),
              TextFormField(controller: noTeleponController, decoration: const InputDecoration(labelText: "No Telepon"), validator: (v)=>v!.isEmpty?"Wajib diisi":null),
              TextFormField(controller: nikController, decoration: const InputDecoration(labelText: "NIK"), validator: (v)=>v!.isEmpty?"Wajib diisi":null),

              const SizedBox(height: 20),
              const Text("Alamat", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextFormField(controller: jalanController, decoration: const InputDecoration(labelText: "Jalan")),
              TextFormField(controller: rtRwController, decoration: const InputDecoration(labelText: "RT/RW")),
              TextFormField(controller: dusunController, decoration: const InputDecoration(labelText: "Dusun")),
              TextFormField(controller: desaController, decoration: const InputDecoration(labelText: "Desa")),
              TextFormField(controller: kecamatanController, decoration: const InputDecoration(labelText: "Kecamatan")),
              TextFormField(controller: kabupatenController, decoration: const InputDecoration(labelText: "Kabupaten")),
              TextFormField(controller: provinsiController, decoration: const InputDecoration(labelText: "Provinsi")),
              TextFormField(controller: kodePosController, decoration: const InputDecoration(labelText: "Kode Pos")),

              const SizedBox(height: 20),
              const Text("Orang Tua / Wali", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              TextFormField(controller: ayahController, decoration: const InputDecoration(labelText: "Nama Ayah"), validator: (v)=>v!.isEmpty?"Wajib diisi":null),
              TextFormField(controller: ibuController, decoration: const InputDecoration(labelText: "Nama Ibu"), validator: (v)=>v!.isEmpty?"Wajib diisi":null),
              TextFormField(controller: waliController, decoration: const InputDecoration(labelText: "Nama Wali (Opsional)")),
              TextFormField(controller: alamatOrtuController, decoration: const InputDecoration(labelText: "Alamat Orang Tua/Wali")),

              const SizedBox(height: 20),
              ElevatedButton(
                child: const Text("Lanjut Review"),
                onPressed: () async {
                  if(_formKey.currentState!.validate()){
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_)=>ReviewPage(
                          primaryDarkBlue: widget.primaryDarkBlue,
                          nisn: nisnController.text,
                          name: nameController.text,
                          jenisKelamin: jenisKelamin,
                          agama: agamaController.text,
                          tempatTanggalLahir: "${tempatLahirController.text}, ${tanggalLahirController.text}",
                          noTelepon: noTeleponController.text,
                          nik: nikController.text,
                          alamat: {
                            "jalan": jalanController.text,
                            "rt_rw": rtRwController.text,
                            "dusun": dusunController.text,
                            "desa": desaController.text,
                            "kecamatan": kecamatanController.text,
                            "kabupaten": kabupatenController.text,
                            "provinsi": provinsiController.text,
                            "kode_pos": kodePosController.text
                          },
                          namaAyah: ayahController.text,
                          namaIbu: ibuController.text,
                          namaWali: waliController.text.isEmpty?null: waliController.text,
                          alamatOrtu: alamatOrtuController.text
                        ),
                      ),
                    );
                    if(result!=null && result is Map<String,dynamic>){
                      Navigator.pop(context,result);
                    }
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
