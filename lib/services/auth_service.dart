import 'package:wisata_indonesia/data/auth_data.dart';

class AuthService {
  // User yang sedang login — null kalau belum login
  static UserAccount? currentUser;

  // Login — return true kalau berhasil
  static bool login(String username, String password) {
    try {
      final akun = daftarAkun.firstWhere(
        (a) => a.username == username && a.password == password,
      );
      currentUser = akun;
      return true;
    } catch (_) {
      return false; // tidak ketemu
    }
  }

  static void logout() => currentUser = null;

  static bool get isLoggedIn => currentUser != null;
  static bool get isAdmin => currentUser?.role == 'admin';
  static bool get isUser => currentUser?.role == 'user';
  static String get namaLengkap => currentUser?.namaLengkap ?? '';
  static String get username => currentUser?.username ?? '';
}
