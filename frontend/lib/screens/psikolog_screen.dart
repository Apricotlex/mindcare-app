import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/api_config.dart';
import 'jadwal_screen.dart'; // <-- UDAH DIGANTI KE JADWAL SCREEN

class PsikologScreen extends StatefulWidget {
  const PsikologScreen({super.key});

  @override
  State<PsikologScreen> createState() => _PsikologScreenState();
}

class _PsikologScreenState extends State<PsikologScreen> {
  List<dynamic> _psikolog = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchPsikolog();
  }

  Future<void> fetchPsikolog() async {
    try {
      final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/psychologists'));
      final data = jsonDecode(response.body);

      if (!mounted) return;

      if (data['status'] == 'success') {
        setState(() {
          _psikolog = data['data'];
          _isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  String _formatRupiah(int harga) {
    return 'Rp${harga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      appBar: AppBar(
        title: const Text('Pilih Psikolog', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _psikolog.length,
              itemBuilder: (context, index) {
                final p = _psikolog[index];
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // FOTO PSIKOLOG
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              p['foto_url'] ?? 'assets/images/1.jpg',
                              width: 80, 
                              height: 100, 
                              fit: BoxFit.cover, 
                              errorBuilder: (context, error, stackTrace) => Container(
                                width: 80, height: 100, color: Colors.grey[200],
                                child: const Icon(Icons.person, size: 40, color: Colors.grey),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          
                          // DATA PSIKOLOG
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  p['nama'],
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${p['spesialisasi']} • ${p['pengalaman_tahun']} thn',
                                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  p['deskripsi_singkat'] ?? 'Psikolog Umum',
                                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(Icons.star, color: Colors.amber, size: 16),
                                    const SizedBox(width: 4),
                                    Text(
                                      p['rating'].toString(),
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Divider(color: Color(0xFFEEEEEE), thickness: 1),
                      const SizedBox(height: 12),
                      
                      // HARGA & TOMBOL JADWALKAN
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatRupiah(p['harga']),
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              // PINDAH KE JADWAL SCREEN (Bukan ChatScreen lagi)
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => JadwalScreen(
                                    namaPsikolog: p['nama'],
                                    fotoUrl: p['foto_url'] ?? 'assets/images/1.jpg',
                                    harga: p['harga'],
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF5B85E8).withOpacity(0.1),
                              foregroundColor: const Color(0xFF5B85E8),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: const BorderSide(color: Color(0xFF5B85E8)),
                              ),
                            ),
                            child: const Text('Jadwalkan', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
    );
  }
}