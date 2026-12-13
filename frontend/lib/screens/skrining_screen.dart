import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/api_config.dart';
import 'hasil_skrining_screen.dart';

class SkriningScreen extends StatefulWidget {
  final String kategori;
  const SkriningScreen({super.key, required this.kategori});

  @override
  State<SkriningScreen> createState() => _SkriningScreenState();
}

class _SkriningScreenState extends State<SkriningScreen> {
  List<dynamic> _questions = [];
  Map<int, int> _jawaban = {};
  bool _isLoading = true;
  bool _isSubmitting = false; // Biar tombol bisa loading
  String _pesanError = "";

  @override
  void initState() {
    super.initState();
    fetchQuestions();
  }

  Future<void> fetchQuestions() async {
    try {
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
        _pesanError = "Gagal konek ke API: $e";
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

    setState(() {
      _isSubmitting = true;
      _pesanError = "";
    });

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

      if (!mounted) return;

      if (data['status'] == 'success') {
        // LANGSUNG PINDAH KE HALAMAN HASIL
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => HasilSkriningScreen(
              totalSkor: data['total_skor'],
              kategori: data['kategori'],
              jenisTes: widget.kategori,
            ),
          ),
        );
      } else {
        setState(() {
          _pesanError = "Gagal: ${data['message']}";
          _isSubmitting = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _pesanError = "Gagal submit: $e";
        _isSubmitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      appBar: AppBar(
        title: Text('Tes ${widget.kategori}', style: const TextStyle(fontWeight: FontWeight.bold)),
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
                        );
                      },
                    ),
                  ),
                  
                  if (_pesanError.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(_pesanError, style: const TextStyle(fontSize: 14, color: Colors.red, fontWeight: FontWeight.bold)),
                    ),

                  // TOMBOL CEK HASIL (LANGSUNG PROSES)
                  ElevatedButton(
                    onPressed: _isSubmitting ? null : submitJawaban, // Kalau lagi loading, tombol mati
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 55),
                      backgroundColor: const Color(0xFF5B85E8),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: _isSubmitting 
                      ? const SizedBox(
                          height: 20, 
                          width: 20, 
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                        )
                      : const Text('Cek Hasil', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),
    );
  }
}