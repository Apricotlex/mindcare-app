import 'dart:ui';
import 'package:flutter/material.dart';
import 'kategori_screen.dart';
import 'skrining_screen.dart';
import 'psikolog_screen.dart';
import 'artikel_screen.dart';
import '../models/user_session.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFDDE7FF), Color(0xFFF3F6FF)],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Welcome back 👋', style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(
                    UserSession.nama,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 30),

                  // SEARCH BAR
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Fitur pencarian segera hadir!')),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
                        ],
                      ),
                      child: const TextField(
                        enabled: false,
                        decoration: InputDecoration(
                          hintText: 'Cari artikel kesehatan mental...',
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // BANNER SKRINING
                  ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white.withOpacity(0.8), width: 1.5),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF5B85E8).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text('Tes Skrining', style: TextStyle(color: Color(0xFF5B85E8), fontWeight: FontWeight.bold, fontSize: 12)),
                            ),
                            const SizedBox(height: 16),
                            const Text('Kenali Kondisi Mentalmu', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            const Text('Lakukan tes skrining awal untuk mengetahui tingkat stres dan kecemasanmu saat ini.', style: TextStyle(color: Colors.black54)),
                            const SizedBox(height: 20),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF5B85E8),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                minimumSize: const Size(double.infinity, 50),
                                elevation: 0,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const KategoriScreen()),
                                );
                              },
                              child: const Text('Mulai Skrining', style: TextStyle(fontWeight: FontWeight.bold)),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // KATEGORI KONSELING
                  const Text('Kategori Konseling', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildCategoryIcon(
                        context,
                        Icons.support_agent,
                        'Konsultasi',
                        const Color(0xFF5ED6A9),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const PsikologScreen()),
                          );
                        },
                      ),
                      _buildCategoryIcon(
                        context,
                        Icons.psychology_rounded,
                        'Cemas',
                        const Color(0xFF5B85E8),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const SkriningScreen(kategori: 'Cemas')),
                          );
                        },
                      ),
                      _buildCategoryIcon(
                        context,
                        Icons.bedtime_rounded,
                        'Depresi',
                        const Color(0xFF9B7EF6),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const SkriningScreen(kategori: 'Depresi')),
                          );
                        },
                      ),
                      _buildCategoryIcon(
                        context,
                        Icons.school_rounded,
                        'Akademik',
                        const Color(0xFFFF8A8A),
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const SkriningScreen(kategori: 'Stres Akademik')),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // SECTION ARTIKEL (2 ARTIKEL)
                  const Text('Artikel Kesehatan Mental', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _buildArticleCard(
                    context,
                    'Cara Atasi Overthinking dengan Mindfulness',
                    'Bantu kamu lebih tenang!',
                    Icons.book,
                    const Color(0xFF5B85E8),
                    () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ArtikelScreen()),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildArticleCard(
                    context,
                    'Tips Relaksasi untuk Mahasiswa',
                    'Baca selengkapnya...',
                    Icons.self_improvement,
                    const Color(0xFF5ED6A9),
                    () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Artikel segera hadir!')),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryIcon(BuildContext context, IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 65, height: 65,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: color.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: Icon(icon, color: color, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildArticleCard(BuildContext context, String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 50, height: 50,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}