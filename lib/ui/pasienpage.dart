import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:klinik_mobile/sidebar.dart';
import 'package:klinik_mobile/ui/editpasien.dart';
import 'package:klinik_mobile/ui/editpasien.dart';
import 'package:klinik_mobile/ui/detailpasien.dart';
import 'package:http/http.dart' as http;
import 'package:klinik_mobile/ui/tambahpasien.dart';

class PasienPage extends StatefulWidget {
  PasienPage({Key? key}) : super(key: key);

  @override
  State<PasienPage> createState() => _PasienPageState();
}

class _PasienPageState extends State<PasienPage> {
  List _listdata = [];

  Future _getdata() async {
    try {
      final respone = await http
          .get(Uri.parse('http://192.168.58.27/flutterapi/klinik/pasien.php'));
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
          Uri.parse('http://192.168.58.27/flutterapi/klinik/deletepasien.php'),
          body: {
            "nama_pasien": id,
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
        title: Text("Pasien"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => TambahPasien()));
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: _listdata.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: ((context) => PasienDetail(ListData: {
                            "id": _listdata[index]['id'],
                            "nama_pasien": _listdata[index]['nama_pasien'],
                            "nama_dokter": _listdata[index]['nama_dokter'],
                            "jenis_kel": _listdata[index]['jenis_kel'],
                            "alamat": _listdata[index]['alamat'],
                          }))));
            },
            child: Card(
              child: ListTile(
                title: Text(_listdata[index]['nama_pasien']),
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
                                    _delete(_listdata[index]['nama_pasien'])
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
                                                PasienPage())),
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
              MaterialPageRoute(builder: ((context) => TambahPasien())));
        },
      ),
    );
  }
}
