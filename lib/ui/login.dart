import 'package:flutter/material.dart';
import 'package:klinik_mobile/service/login_service.dart';
import '../ui/beranda.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formkey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text("LOGIN",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500)),
            SizedBox(height: 15),
            new Text("KLINIK MOBILE APP",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500)),
            SizedBox(height: 40),
            Center(
              child: Form(
                key: _formkey,
                child: Container(
                  width: MediaQuery.of(context).size.width / 1.3,
                  child: Column(
                    children: [
                      _usernameTextField(),
                      SizedBox(height: 20),
                      _passwordTextField(),
                      SizedBox(height: 40),
                      _tombolLogin(),
                    ],
                  ),
                ),
              ),
            )
          ]),
        ),
      ),
    );
  }

  Widget _usernameTextField() {
    return TextFormField(
      decoration: InputDecoration(labelText: "Username"),
      style: TextStyle(fontSize: 20),
      controller: _usernameCtrl,
    );
  }

  Widget _passwordTextField() {
    return TextFormField(
      decoration: InputDecoration(labelText: "Password"),
      style: TextStyle(fontSize: 20),
      controller: _passwordCtrl,
    );
  }

  Widget _tombolLogin() {
    return Container(
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
          child: Text(
            "Login",
            style: TextStyle(fontSize: 18),
          ),
          onPressed: () async {
            String username = _usernameCtrl.text;
            String password = _passwordCtrl.text;
            await LoginService().login(username, password).then((value) {
              if (value == true) {
                Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (context) => Beranda()));
              } else {
                AlertDialog alertDialog = AlertDialog(
                  content: const Text("Username Atau Password Tidak Valid"),
                  actions: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("OK"),
                      style: ElevatedButton.styleFrom(primary: Colors.green),
                    )
                  ],
                );
                showDialog(context: context, builder: (context) => alertDialog);
              }
            });
          }),
    );
  }
}
