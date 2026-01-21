import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:klinik_mobile/sidebar.dart';

class Beranda extends StatelessWidget {
  const Beranda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Sidebar(),
      appBar: AppBar(
        title: Text("Beranda"),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 160,
          ),
          Center(
            child: Text(
              "Selamat Datang ",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "Klinik Mobile APP",
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
