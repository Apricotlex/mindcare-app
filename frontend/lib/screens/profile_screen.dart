import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/api_config.dart';
import '../models/user_session.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/profile?user_id=${UserSession.userId}'));
      final data = jsonDecode(response.body);
      if (!mounted) return;
      if (data['status'] == 'success') {
        final user = data['data'];
        setState(() {
          UserSession.nama = user['nama'] ?? UserSession.nama;
          UserSession.tanggalLahir = user['tanggal_lahir'] ?? '-';
          UserSession.jenisKelamin = user['jenis_kelamin'] ?? '-';
          UserSession.noTelepon = user['no_telepon'] ?? '-';
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  Future<void> _editProfile() async {
    final namaController = TextEditingController(text: UserSession.nama);
    final tglController = TextEditingController(
      text: (UserSession.tanggalLahir == '-' || UserSession.tanggalLahir.isEmpty) ? '' : UserSession.tanggalLahir,
    );
    final telpController = TextEditingController(
      text: (UserSession.noTelepon == '-' || UserSession.noTelepon.isEmpty) ? '' : UserSession.noTelepon,
    );
    String selectedJK = (UserSession.jenisKelamin == 'Laki-laki' || UserSession.jenisKelamin == 'Perempuan')
        ? UserSession.jenisKelamin
        : 'Laki-laki';

    final messenger = ScaffoldMessenger.of(context); // capture sebelum dialog

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Edit Profil'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: 'Nama'),
                ),
                TextField(
                  controller: tglController,
                  decoration: const InputDecoration(labelText: 'Tanggal Lahir (YYYY-MM-DD)'),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: selectedJK,
                  decoration: const InputDecoration(labelText: 'Jenis Kelamin'),
                  items: ['Laki-laki', 'Perempuan']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setDialogState(() => selectedJK = val);
                    }
                  },
                ),
                TextField(
                  controller: telpController,
                  decoration: const InputDecoration(labelText: 'No Telepon'),
                  keyboardType: TextInputType.phone,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(dialogContext); // tutup dialog dulu
                try {
                  final response = await http.post(
                    Uri.parse('${ApiConfig.baseUrl}/profile'),
                    headers: {"Content-Type": "application/json", "Accept": "application/json"},
                    body: jsonEncode({
                      "user_id": UserSession.userId,
                      "nama": namaController.text,
                      "tanggal_lahir": tglController.text,
                      "jenis_kelamin": selectedJK,
                      "no_telepon": telpController.text,
                    }),
                  );
                  print("POST PROFILE: ${response.statusCode} ${response.body}");

                  await fetchProfile();
                  if (!mounted) return;
                  messenger.showSnackBar(const SnackBar(content: Text('Profil diupdate!')));
                } catch (e) {
                  if (!mounted) return;
                  messenger.showSnackBar(SnackBar(content: Text('Gagal update: $e')));
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    const Text('Profil Saya', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 30),
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: Color(0xFF5B85E8),
                      child: Icon(Icons.person, size: 60, color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    Text(UserSession.nama, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    const Text('Pengguna MindCare', style: TextStyle(fontSize: 14, color: Colors.grey)),
                    const SizedBox(height: 30),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                        ],
                      ),
                      child: Column(
                        children: [
                          _buildProfileItem(Icons.email, 'Email', UserSession.email),
                          const Divider(),
                          _buildProfileItem(Icons.cake, 'Tanggal Lahir', UserSession.tanggalLahir),
                          const Divider(),
                          _buildProfileItem(Icons.wc, 'Jenis Kelamin', UserSession.jenisKelamin),
                          const Divider(),
                          _buildProfileItem(Icons.phone, 'No Telepon', UserSession.noTelepon),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: _editProfile,
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit Profil', style: TextStyle(fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5B85E8),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () {
                        UserSession.clearSession();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                          (route) => false,
                        );
                      },
                      icon: const Icon(Icons.logout),
                      label: const Text('Keluar Akun', style: TextStyle(fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.red,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                        side: BorderSide(color: Colors.red.withOpacity(0.3)),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF5B85E8).withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFF5B85E8), size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}