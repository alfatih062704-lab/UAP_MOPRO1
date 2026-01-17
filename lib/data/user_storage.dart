class UserStorage {
  static bool isLogin = false;

  static String alamat = 'Belum diisi';
  static String password = '123456'; // default

  static void login() {
    isLogin = true;
  }

  static void logout() {
    isLogin = false;
  }

  static void updateAlamat(String newAlamat) {
    alamat = newAlamat;
  }

  static bool updatePassword(String oldPass, String newPass) {
    if (password == oldPass) {
      password = newPass;
      return true;
    }
    return false;
  }
}
