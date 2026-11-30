import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/api_config.dart';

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

      if (!mounted) return; // Mencegah error setState after dispose

      if (data['status'] == 'success') {
        setState(() {
          _psikolog = data['data'];
          _isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      appBar: AppBar(
        title: const Text('Rekomendasi Psikolog', style: TextStyle(fontWeight: FontWeight.bold)),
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
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))]
                  ),
                  child: Material( // Ditambahin Material biar riak kliknya kelihatan
                    color: Colors.transparent,
                    child: Row(
                      children: [
                        Container(
                          width: 60, height: 60,
                          decoration: BoxDecoration(
                            color: const Color(0xFF5B85E8).withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.person, color: Color(0xFF5B85E8), size: 30),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(p['nama'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 4),
                              const Text('Spesialisasi: Klinis', style: TextStyle(color: Colors.grey, fontSize: 13)),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5B85E8).withOpacity(0.1),
                            foregroundColor: const Color(0xFF5B85E8),
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Berhasil booking dengan ${p['nama']}')),
                            );
                          },
                          child: const Text('Booking'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}