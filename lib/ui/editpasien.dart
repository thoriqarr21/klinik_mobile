import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:klinik_mobile/ui/pasienpage.dart';

class EditPasien extends StatefulWidget {
  final Map ListData;
  EditPasien({Key? key, required this.ListData}) : super(key: key);

  @override
  State<EditPasien> createState() => _EditPasienState();
}

class _EditPasienState extends State<EditPasien> {
  final formKey = GlobalKey<FormState>();
  TextEditingController id = TextEditingController();
  TextEditingController nama_pasien = TextEditingController();
  TextEditingController nama_dokter = TextEditingController();
  TextEditingController jenis_kel = TextEditingController();
  TextEditingController alamat = TextEditingController();
  Future _update() async {
    final respone = await http.post(
        Uri.parse('http://192.168.58.27/flutterapi/klinik/editpasien.php'),
        body: {
          "id": id.text,
          "nama_pasien": nama_pasien.text,
          "nama_dokter": nama_dokter.text,
          "jenis_kel": jenis_kel.text,
          "alamat": alamat.text,
        });
    if (respone.statusCode == 200) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    id.text = widget.ListData['id'];
    nama_pasien.text = widget.ListData['nama_pasien'];
    nama_dokter.text = widget.ListData['nama_dokter'];
    jenis_kel.text = widget.ListData['jenis_kel'];
    alamat.text = widget.ListData['alamat'];
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("Edit Pasien"),
      ),
      body: Form(
          key: formKey,
          child: Container(
            padding: EdgeInsets.all(10),
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: nama_pasien,
                  decoration: InputDecoration(
                    labelText: "Nama Pasien",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Nama Pasien Tidak Boleh Kosong";
                    }
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: nama_dokter,
                  decoration: InputDecoration(
                    labelText: "Nama Dokter",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Nama Dokter Tidak Boleh Kosong";
                    }
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: jenis_kel,
                  decoration: InputDecoration(
                    labelText: "Jenis Kelamin",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Jenis Kelamin Tidak Boleh Kosong";
                    }
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: alamat,
                  decoration: InputDecoration(
                    labelText: "Alamat",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Alamat Tidak Boleh Kosong";
                    }
                  },
                ),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        shadowColor: Color.fromARGB(255, 206, 32, 32),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15))),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        _update().then((value) {
                          if (value) {
                            final snackBar = SnackBar(
                              content: const Text('Data Berhasil Di Ubah'),
                            );
                            ScaffoldMessenger.of(context)
                                .showSnackBar(snackBar);
                          } else {
                            final snackBar = SnackBar(
                              content: const Text('Data Gagal Di Ubah'),
                            );
                            ScaffoldMessenger.of(context)
                                .showSnackBar(snackBar);
                          }
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: ((context) => PasienPage())),
                            (route) => false);
                      }
                    },
                    child: Text("SIMPAN")),
              ],
            ),
          )),
    );
  }
}
