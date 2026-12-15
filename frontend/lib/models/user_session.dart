class UserSession {
  static int userId = 1;
  static String nama = "Guest";
  static String email = "";
  static String role = "mahasiswa";
  static String tanggalLahir = "-";
  static String jenisKelamin = "-";
  static String noTelepon = "-";

  static void setSession({
    required int id,
    required String namaUser,
    required String emailUser,
    required String roleUser,
    String tglLahir = "-",
    String jk = "-",
    String telepon = "-",
  }) {
    userId = id;
    nama = namaUser;
    email = emailUser;
    role = roleUser;
    tanggalLahir = tglLahir;
    jenisKelamin = jk;
    noTelepon = telepon;
  }

  static void clearSession() {
    userId = 1;
    nama = "Guest";
    email = "";
    role = "";
    tanggalLahir = "-";
    jenisKelamin = "-";
    noTelepon = "-";
  }
}