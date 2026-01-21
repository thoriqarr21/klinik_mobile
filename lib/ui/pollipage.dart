import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:klinik_mobile/sidebar.dart';
import 'package:http/http.dart' as http;
import 'package:klinik_mobile/ui/detailpolli.dart';
import 'package:klinik_mobile/ui/tambahpolli.dart';
import 'package:klinik_mobile/ui/editpolli.dart';

class PolliPage extends StatefulWidget {
  PolliPage({Key? key}) : super(key: key);

  @override
  State<PolliPage> createState() => _PolliPageState();
}

class _PolliPageState extends State<PolliPage> {
  List _listdata = [];

  Future _getdata() async {
    try {
      final respone = await http
          .get(Uri.parse('http://192.168.0.14/vigenesia-main/api/role'));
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
          Uri.parse('http://192.168.58.27/flutterapi/klinik/deletepolli.php'),
          body: {
            "nama_polli": id,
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
        title: Text("ROLE"),
        actions: [
          GestureDetector(
            child: const Icon(Icons.add),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => TambahPolli()));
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
                        builder: ((context) => PoliDetail(
                              ListData: {
                                "id": _listdata[index]['id'],
                                "role": _listdata[index]['role'],
                              },
                            ))));
              },
              child: ListTile(
                title: Text(_listdata[index]['role']),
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
                                    _delete(_listdata[index]['nama_polli'])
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
                                                PolliPage())),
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
              MaterialPageRoute(builder: ((context) => TambahPolli())));
        },
      ),
    );
  }
}
