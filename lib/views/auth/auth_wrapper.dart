import 'package:flutter/material.dart';

import '../../data/user_storage.dart';
import '../home/home_page.dart';
import 'login_page.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    if (UserStorage.isLogin) {
      // sudah login → masuk ke daftar makanan
      return const HomePage();
    } else {
      // belum login → masuk ke login
      return const LoginPage();
    }
  }
}
