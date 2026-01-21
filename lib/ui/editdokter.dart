import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:klinik_mobile/ui/dokterpage.dart';

class EditDokter extends StatefulWidget {
  final Map ListData;
  EditDokter({Key? key, required this.ListData}) : super(key: key);

  @override
  State<EditDokter> createState() => _EditDokterState();
}

class _EditDokterState extends State<EditDokter> {
  final formKey = GlobalKey<FormState>();
  TextEditingController id = TextEditingController();
  TextEditingController nama_dokter = TextEditingController();
  TextEditingController spesialis = TextEditingController();
  TextEditingController nama_polli = TextEditingController();
  TextEditingController alamat = TextEditingController();
  TextEditingController telpon = TextEditingController();
  Future _update() async {
    final respone = await http.post(
        Uri.parse('http://192.168.58.27/flutterapi/klinik/editdokter.php'),
        body: {
          "id": id.text,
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
    id.text = widget.ListData['id'];
    nama_dokter.text = widget.ListData['nama_dokter'];
    spesialis.text = widget.ListData['spesialis'];
    nama_polli.text = widget.ListData['nama_polli'];
    alamat.text = widget.ListData['alamat'];
    telpon.text = widget.ListData['telpon'];
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("Edit dokter"),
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
                  controller: nama_dokter,
                  decoration: InputDecoration(
                    labelText: "Nama dokter",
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
                  controller: spesialis,
                  decoration: InputDecoration(
                    labelText: "Spesialis ",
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
                  controller: nama_polli,
                  decoration: InputDecoration(
                    labelText: "Nama Poli",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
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
                  height: 10,
                ),
                TextFormField(
                  controller: telpon,
                  decoration: InputDecoration(
                    labelText: "Telpon",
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
                                builder: ((context) => DokterPage())),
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
