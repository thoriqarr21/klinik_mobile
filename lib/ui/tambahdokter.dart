import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:klinik_mobile/ui/dokterpage.dart';

class TambahDokter extends StatefulWidget {
  TambahDokter({Key? key}) : super(key: key);

  @override
  State<TambahDokter> createState() => _TambahDokterState();
}

class _TambahDokterState extends State<TambahDokter> {
  final formKey = GlobalKey<FormState>();
  TextEditingController nama_dokter = TextEditingController();
  TextEditingController spesialis = TextEditingController();
  TextEditingController nama_polli = TextEditingController();
  TextEditingController alamat = TextEditingController();
  TextEditingController telpon = TextEditingController();
  Future _simpan() async {
    final respone = await http.post(
        Uri.parse('http://192.168.58.27/flutterapi/klinik/createdokter.php'),
        body: {
          "nama_dokter": nama_dokter.text,
          "spesialis": spesialis.text,
          "nama_polli": nama_polli.text,
          "alamat": alamat.text,
          "telpon": telpon.text,
        });
    if (respone.statusCode == 200) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("Tambah dokter"),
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
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: nama_dokter,
                  decoration: InputDecoration(
                    labelText: "Nama Dokter",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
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
                  controller: spesialis,
                  decoration: InputDecoration(
                    labelText: "Spesialis",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Spesialis Tidak Boleh Kosong";
                    }
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: nama_polli,
                  decoration: InputDecoration(
                    labelText: "Nama Poli",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Nama Poli Tidak Boleh Kosong";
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
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Alamat Tidak Boleh Kosong";
                    }
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: telpon,
                  decoration: InputDecoration(
                    labelText: "Telpon",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Nomor Telpon Tidak Boleh Kosong";
                    }
                  },
                ),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10))),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        _simpan().then((value) {
                          if (value) {
                            final snackBar = SnackBar(
                              content: const Text('Data Berhasil Di Simpan'),
                            );
                            ScaffoldMessenger.of(context)
                                .showSnackBar(snackBar);
                          } else {
                            final snackBar = SnackBar(
                              content: const Text('Data Gagal Di Simpan'),
                            );
                            ScaffoldMessenger.of(context)
                                .showSnackBar(snackBar);
                          }
                        });
                        Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                                builder: ((context) => DokterPage())),
                            (route) => false);
                      }
                    },
                    child: Text("Simpan")),
              ],
            ),
          )),
    );
  }
}
