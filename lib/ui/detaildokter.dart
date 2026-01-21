import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:klinik_mobile/ui/editdokter.dart';
import 'package:klinik_mobile/ui/dokterpage.dart';

class DokterDetail extends StatefulWidget {
  final Map ListData;
  DokterDetail({Key? key, required this.ListData}) : super(key: key);

  @override
  State<DokterDetail> createState() => _DokterDetailState();
}

class _DokterDetailState extends State<DokterDetail> {
  final formKey = GlobalKey<FormState>();
  TextEditingController id = TextEditingController();
  TextEditingController nama_dokter = TextEditingController();
  TextEditingController spesialis = TextEditingController();
  TextEditingController nama_polli = TextEditingController();
  TextEditingController alamat = TextEditingController();
  TextEditingController telpon = TextEditingController();
  Future _getbyid() async {
    final respone = await http.post(
        Uri.parse('http://192.168.58.27/flutterapi/klinik/getbydokter.php'),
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
      appBar: AppBar(
        title: Text("Detail Data Dokter"),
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
                      "Nama Dokter : ${widget.ListData['nama_dokter']}",
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Spesialis : ${widget.ListData['spesialis']}",
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Nama Polli : ${widget.ListData['nama_polli']}",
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
                    Text(
                      "Telpon : ${widget.ListData['telpon']}",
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
                                  builder: ((context) => EditDokter(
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
