import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:klinik_mobile/ui/editpasien.dart';
import 'package:klinik_mobile/ui/editpolli.dart';
import 'package:klinik_mobile/ui/dokterpage.dart';

class PasienDetail extends StatefulWidget {
  final Map ListData;
  PasienDetail({Key? key, required this.ListData}) : super(key: key);

  @override
  State<PasienDetail> createState() => _PasienDetailState();
}

class _PasienDetailState extends State<PasienDetail> {
  final formKey = GlobalKey<FormState>();
  TextEditingController id = TextEditingController();
  TextEditingController nama_pasien = TextEditingController();
  TextEditingController nama_dokter = TextEditingController();
  TextEditingController jenis_kel = TextEditingController();
  TextEditingController alamat = TextEditingController();
  Future _getbyid() async {
    final respone = await http.post(
        Uri.parse('http://192.168.58.27/flutterapi/klinik/getbypasien.php'),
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
      appBar: AppBar(
        title: Text("Detail Data Pasien"),
      ),
      body: Form(
          key: formKey,
          child: Container(
              padding: EdgeInsets.all(10),
              child: Align(
                alignment: Alignment.topCenter,
                child: Column(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Nama Pasien : ${widget.ListData['nama_pasien']}",
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Nama Dokter : ${widget.ListData['nama_dokter']}",
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Jenis Kelamin : ${widget.ListData['jenis_kel']}",
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Alamat : ${widget.ListData['alamat']}",
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: ((context) => EditPasien(
                                        ListData: widget.ListData,
                                      ))));
                        },
                        style: ElevatedButton.styleFrom(
                          primary: Colors.green,
                        ),
                        child: const Text(
                          "UBAH",
                        ))
                  ],
                ),
              ))),
    );
  }
}
