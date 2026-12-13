import 'package:flutter/material.dart';
import 'psikolog_screen.dart';

class HasilSkriningScreen extends StatelessWidget {
  final int totalSkor;
  final String kategori; // "Ringan", "Sedang", "Berat"
  final String jenisTes; // "Cemas", "Depresi", dll

  const HasilSkriningScreen({
    super.key,
    required this.totalSkor,
    required this.kategori,
    required this.jenisTes,
  });

  Map<String, dynamic> _getAnalisis() {
    if (kategori == 'Berat') {
      return {
        'warna': Colors.red,
        'teks_kategori': 'Risiko Tinggi',
        'analisis': 'Hasil menunjukkan bahwa tingkat $jenisTes Anda berada pada kategori Berat. Kondisi ini memerlukan perhatian serius.',
        'rekomendasi': 'Sangat disarankan untuk segera berkonsultasi dengan Psikolog atau Psikiater profesional untuk mendapatkan intervensi dan penanganan yang tepat.',
      };
    } else if (kategori == 'Sedang') {
      return {
        'warna': Colors.orange,
        'teks_kategori': 'Risiko Sedang',
        'analisis': 'Hasil menunjukkan bahwa tingkat $jenisTes Anda berada pada kategori Sedang. Anda mungkin mulai merasakan dampak pada aktivitas sehari-hari.',
        'rekomendasi': 'Disarankan untuk melakukan konseling dengan Psikolog untuk mencegah kondisi memburuk, serta menerapkan manajemen stres yang lebih baik.',
      };
    } else {
      return {
        'warna': Colors.green,
        'teks_kategori': 'Risiko Rendah',
        'analisis': 'Hasil menunjukkan bahwa tingkat $jenisTes Anda berada pada kategori Ringan. Kondisi Anda masih dalam batas wajar.',
        'rekomendasi': 'Tetap jaga pola hidup sehat, kelola stres dengan baik, dan lakukan skrining rutin untuk memantau kondisi mental Anda.',
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final analisis = _getAnalisis();
    final warnaUtama = analisis['warna'] as Color;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      appBar: AppBar(
        title: const Text('Hasil Skrining', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // KARTU SKOR
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: warnaUtama.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'TOTAL SKOR ANDA',
                    style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold, letterSpacing: 1.2),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$totalSkor',
                    style: TextStyle(fontSize: 80, fontWeight: FontWeight.w900, color: warnaUtama, height: 1.0),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: warnaUtama.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: warnaUtama),
                    ),
                    child: Text(
                      analisis['teks_kategori'],
                      style: TextStyle(color: warnaUtama, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // KARTU ANALISIS & REKOMENDASI
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Analisa Hasil:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Text(
                    analisis['analisis'],
                    style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  const Text('Rekomendasi Tindakan:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red.withOpacity(0.2)),
                    ),
                    child: Text(
                      analisis['rekomendasi'],
                      style: const TextStyle(fontSize: 14, color: Colors.red, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // TOMBOL CARI PSIKOLOG
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const PsikologScreen()));
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: const Color(0xFF5B85E8),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              child: const Text('Cari Psikolog', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}