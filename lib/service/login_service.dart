import 'package:klinik_mobile/helpers/user_infoo.dart';

class LoginService {
  Future<bool> login(String username, String password) async {
    bool isLogin = false;
    if (username == 'admin' && password == '12345') {
      await user_info().setToken("admin");
      await user_info().setUserID("1");
      await user_info().setUsername("admin");
      isLogin = true;
    }
    return isLogin;
  }
}
