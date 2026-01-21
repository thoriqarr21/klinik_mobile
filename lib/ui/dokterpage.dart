import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:klinik_mobile/sidebar.dart';
import 'package:http/http.dart' as http;
import 'package:klinik_mobile/ui/detaildokter.dart';
import 'package:klinik_mobile/ui/tambahdokter.dart';
import 'package:klinik_mobile/ui/editdokter.dart';

class DokterPage extends StatefulWidget {
  DokterPage({Key? key}) : super(key: key);

  @override
  State<DokterPage> createState() => _DokterPageState();
}

class _DokterPageState extends State<DokterPage> {
  List _listdata = [];

  Future _getdata() async {
    try {
      final respone = await http
          .get(Uri.parse('http://192.168.58.27/flutterapi/klinik/dokter.php'));
      if (respone.statusCode == 200) {
        print(respone.body);
        final data = jsonDecode(respone.body);
        setState(() {
          _listdata = data;
        });
      }
    } catch (e) {
      print(e);
    }
  }

  Future _delete(String id) async {
    try {
      final respone = await http.post(
          Uri.parse('http://192.168.58.27/flutterapi/klinik/deletedokter.php'),
          body: {
            "nama_dokter": id,
          });
      if (respone.statusCode == 200) {
        return true;
      }
      return false;
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    _getdata();
    //print(_listdata);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Sidebar(),
      appBar: AppBar(
        title: Text("Dokter"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => TambahDokter()));
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: _listdata.length,
        itemBuilder: (context, index) {
          return Card(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: ((context) => DokterDetail(
                              ListData: {
                                "id": _listdata[index]['id'],
                                "nama_dokter": _listdata[index]['nama_dokter'],
                                "spesialis": _listdata[index]['spesialis'],
                                "nama_polli": _listdata[index]['nama_polli'],
                                "alamat": _listdata[index]['alamat'],
                                "telpon": _listdata[index]['telpon'],
                              },
                            ))));
              },
              child: ListTile(
                title: Text(_listdata[index]['nama_dokter']),
                trailing: IconButton(
                    onPressed: () {
                      showDialog(
                          context: context,
                          builder: ((context) {
                            return AlertDialog(
                              content: Text("Yakin Anda Menghapus Data Ini?"),
                              actions: [
                                ElevatedButton(
                                  onPressed: () {
                                    _delete(_listdata[index]['nama_dokter'])
                                        .then((value) {
                                      if (value) {
                                        final snackBar = SnackBar(
                                          content: const Text(
                                              'Data Berhasil Di Hapus'),
                                        );
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(snackBar);
                                      } else {
                                        final snackBar = SnackBar(
                                          content:
                                              const Text('Data Gagal Di Hapus'),
                                        );
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(snackBar);
                                      }
                                    });
                                    Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                            builder: ((context) =>
                                                DokterPage())),
                                        (route) => false);
                                  },
                                  child: const Text("Hapus"),
                                  style: ElevatedButton.styleFrom(
                                      primary: Colors.red),
                                ),
                                ElevatedButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: const Text("Batal")),
                              ],
                            );
                          }));
                    },
                    icon: Icon(Icons.delete)),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: ((context) => TambahDokter())));
        },
      ),
    );
  }
}
