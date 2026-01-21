import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:klinik_mobile/ui/editpolli.dart';
import 'package:klinik_mobile/ui/pollipage.dart';

class PoliDetail extends StatefulWidget {
  final Map ListData;
  PoliDetail({Key? key, required this.ListData}) : super(key: key);

  @override
  State<PoliDetail> createState() => _PoliDetailState();
}

class _PoliDetailState extends State<PoliDetail> {
  final formKey = GlobalKey<FormState>();
  TextEditingController id = TextEditingController();
  TextEditingController nama_polli = TextEditingController();
  Future _getbyid() async {
    final respone = await http.post(
        Uri.parse('http://192.168.58.27/flutterapi/klinik/getbyid.php'),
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
        title: Text("Detail Data Polli"),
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
                      "Nama Poli : ${widget.ListData['nama_polli']}",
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
                                  builder: ((context) => EditPolli(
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
