import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:klinik_mobile/ui/pollipage.dart';

class EditPolli extends StatefulWidget {
  final Map ListData;
  EditPolli({Key? key, required this.ListData}) : super(key: key);

  @override
  State<EditPolli> createState() => _EditPolliState();
}

class _EditPolliState extends State<EditPolli> {
  final formKey = GlobalKey<FormState>();
  TextEditingController id = TextEditingController();
  TextEditingController nama_polli = TextEditingController();
  Future _update() async {
    final respone = await http.post(
        Uri.parse('http://192.168.58.27/flutterapi/klinik/editpolli.php'),
        body: {
          "id": id.text,
          "nama_polli": nama_polli.text,
        });
    if (respone.statusCode == 200) {
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    id.text = widget.ListData['id'];
    nama_polli.text = widget.ListData['nama_polli'];
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Polli"),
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
                  controller: nama_polli,
                  decoration: InputDecoration(
                    labelText: "Nama Polli",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Nama Polli Tidak Boleh Kosong";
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
                                builder: ((context) => PolliPage())),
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
