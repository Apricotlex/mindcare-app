import 'dart:ui';
import 'package:flutter/material.dart';
import 'skrining_screen.dart';

class KategoriScreen extends StatelessWidget {
  const KategoriScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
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
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Pilih Kategori Tes',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Lakukan skrining mandiri untuk memantau kondisi mental Anda.',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 30),
                  
                  // Card Kategori 1
                  _buildKategoriCard(
                    context,
                    'Stres Akademik',
                    'Tingkat stres akibat beban kuliah',
                    Icons.school,
                    Colors.orange,
                    'Stres Akademik',
                  ),
                  const SizedBox(height: 16),

                  // Card Kategori 2
                  _buildKategoriCard(
                    context,
                    'Kecemasan (Anxiety)',
                    'Perasaan cemas berlebihan',
                    Icons.psychology,
                    Colors.blue,
                    'Cemas',
                  ),
                  const SizedBox(height: 16),

                  // Card Kategori 3
                  _buildKategoriCard(
                    context,
                    'Depresi Ringan',
                    'Kehilangan minat dan suasana hati',
                    Icons.self_improvement,
                    Colors.purple,
                    'Depresi',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKategoriCard(BuildContext context, String title, String subtitle, IconData icon, Color color, String kategoriDB) {
    return GestureDetector(
      onTap: () {
        // Pindah ke halaman Skrining sambil bawa nama kategori
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SkriningScreen(kategori: kategoriDB)),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.7),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.8), width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 30),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}