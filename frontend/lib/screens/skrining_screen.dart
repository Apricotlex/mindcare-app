import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/api_config.dart';
import 'psikolog_screen.dart';

class SkriningScreen extends StatefulWidget {
  final String kategori; // <-- Tambahin ini
  const SkriningScreen({super.key, required this.kategori});

  @override
  State<SkriningScreen> createState() => _SkriningScreenState();
}

class _SkriningScreenState extends State<SkriningScreen> {
  List<dynamic> _questions = [];
  Map<int, int> _jawaban = {};
  bool _isLoading = true;
  String _hasil = "";
  bool _isSelesai = false;

  @override
  void initState() {
    super.initState();
    fetchQuestions();
  }

  Future<void> fetchQuestions() async {
    try {
      // Ubah URL biar bawa parameter kategori
      final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/questions?kategori=${widget.kategori}'));
      final data = jsonDecode(response.body);

      if (!mounted) return;

      if (data['status'] == 'success') {
        setState(() {
          _questions = data['data'];
          _isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _hasil = "Gagal konek ke API: $e";
      });
    }
  }

  Future<void> submitJawaban() async {
    if (_jawaban.length < _questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi semua pertanyaan dulu ya!')),
      );
      return;
    }

    List<int> listJawaban = [];
    for (int i = 0; i < _questions.length; i++) {
      listJawaban.add(_jawaban[i]!);
    }

    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/assessments'),
        headers: {"Content-Type": "application/json", "Accept": "application/json"},
        body: jsonEncode({"user_id": 1, "jawaban": listJawaban}),
      );

      final data = jsonDecode(response.body);

      if (!mounted) return; // Mencegah error setState after dispose

      if (data['status'] == 'success') {
        setState(() {
          _hasil = "Skor Anda: ${data['total_skor']} (${data['kategori']})";
          _isSelesai = true;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _hasil = "Gagal submit: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      appBar: AppBar(
        title: Text('Tes ${widget.kategori}', style: const TextStyle(fontWeight: FontWeight.bold)), // <-- Ubah ini
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: _questions.length,
                      itemBuilder: (context, index) {
                        final q = _questions[index];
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
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(q['teks_pertanyaan'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                const SizedBox(height: 12),
                                ...List.generate(4, (i) {
                                  return RadioListTile<int>(
                                    title: Text("Nilai ${i + 1}", style: const TextStyle(fontSize: 14)),
                                    value: i + 1,
                                    groupValue: _jawaban[index], 
                                    activeColor: const Color(0xFF5B85E8),
                                    contentPadding: EdgeInsets.zero,
                                    onChanged: (val) {
                                      setState(() {
                                        _jawaban[index] = val!;
                                      });
                                    },
                                  );
                                }),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  if (_hasil.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(_hasil, style: const TextStyle(fontSize: 18, color: Colors.red, fontWeight: FontWeight.bold)),
                    ),
                  ElevatedButton(
                    onPressed: _isSelesai 
                      ? () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => const PsikologScreen()));
                        }
                      : submitJawaban,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 55),
                      backgroundColor: _isSelesai ? const Color(0xFF5ED6A9) : const Color(0xFF5B85E8),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text(_isSelesai ? 'Cari Psikolog Terdekat' : 'Kirim Jawaban & Lihat Skor', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
    );
  }
}