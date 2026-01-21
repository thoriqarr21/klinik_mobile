import 'package:flutter/material.dart';
import 'package:klinik_mobile/ui/beranda.dart';
import 'package:klinik_mobile/ui/pollipage.dart';
import 'package:klinik_mobile/ui/login.dart';
import 'package:klinik_mobile/ui/pasienpage.dart';
import 'package:klinik_mobile/ui/dokterpage.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
              accountName: Text("KLINIK"),
              accountEmail: Text("klinik@gmail.com")),
          ListTile(
            leading: Icon(Icons.home),
            title: Text("Beranda"),
            onTap: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (context) => Beranda()));
            },
          ),
          ListTile(
            leading: Icon(Icons.accessible),
            title: Text("Poli"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => PolliPage()));
            },
          ),
          ListTile(
            leading: Icon(Icons.people),
            title: Text("Dokter"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => DokterPage()));
            },
          ),
          ListTile(
            leading: Icon(Icons.account_box_sharp),
            title: Text("Pasien"),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => PasienPage()));
            },
          ),
          ListTile(
            leading: Icon(Icons.logout_rounded),
            title: Text("Keluar"),
            onTap: () {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => Login()),
                  (Route<dynamic> route) => false);
            },
          ),
        ],
      ),
    );
  }
}
