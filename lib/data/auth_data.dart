class UserAccount {
  final String username;
  final String password;
  final String role; // 'admin' atau 'user'
  final String namaLengkap;

  const UserAccount({
    required this.username,
    required this.password,
    required this.role,
    required this.namaLengkap,
  });
}

// ✅ Data dummy — 2 akun hardcoded
const List<UserAccount> daftarAkun = [
  UserAccount(
    username: 'admin',
    password: 'admin123',
    role: 'admin',
    namaLengkap: 'Administrator',
  ),
  UserAccount(
    username: 'user',
    password: 'user123',
    role: 'user',
    namaLengkap: 'Pengguna Biasa',
  ),
];
