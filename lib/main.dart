import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MindCareApp());
}

class MindCareApp extends StatelessWidget {
  const MindCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MindCare',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SkriningPage(),
    );
  }
}

class SkriningPage extends StatefulWidget {
  const SkriningPage({super.key});

  @override
  State<SkriningPage> createState() => _SkriningPageState();
}

class _SkriningPageState extends State<SkriningPage> {
  List<dynamic> _questions = [];
  // Kunci pakai index (0, 1, 2) biar nggak ada drama tipe data ID dari API
  Map<int, int> _jawaban = {};
  bool _isLoading = true;
  String _hasil = "";

  final String apiUrl = "http://localhost/mindcare_api/index.php";

  @override
  void initState() {
    super.initState();
    fetchQuestions();
  }

  Future<void> fetchQuestions() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl?action=get_questions'));
      final data = jsonDecode(response.body);

      if (data['status'] == 'success') {
        setState(() {
          _questions = data['data'];
          _isLoading = false;
        });
      }
    } catch (e) {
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

    // Ambil semua nilai dari map, urutkan berdasarkan index pertanyaan (0, 1, 2)
    List<int> listJawaban = [];
    for (int i = 0; i < _questions.length; i++) {
      listJawaban.add(_jawaban[i]!);
    }

    try {
      final response = await http.post(
        Uri.parse('$apiUrl?action=submit_assessment'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "user_id": 1,
          "jawaban": listJawaban,
        }),
      );

      final data = jsonDecode(response.body);
      if (data['status'] == 'success') {
        setState(() {
          _hasil = "Skor Anda: ${data['total_skor']} (${data['kategori']})";
        });
      }
    } catch (e) {
      setState(() {
        _hasil = "Gagal submit: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skrining Kesehatan Mental')),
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
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(q['teks_pertanyaan'], style: const TextStyle(fontWeight: FontWeight.bold)),
                                ...List.generate(4, (i) {
                                  return RadioListTile<int>(
                                    title: Text("Nilai ${i + 1}"),
                                    value: i + 1,
                                    // PAKE INDEX SEKARANG BANG!
                                    groupValue: _jawaban[index], 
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
                      child: Text(
                        _hasil, 
                        style: const TextStyle(fontSize: 18, color: Colors.red, fontWeight: FontWeight.bold)
                      ),
                    ),
                  ElevatedButton(
                    onPressed: submitJawaban,
                    style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                    child: const Text('Kirim Jawaban & Lihat Skor'),
                  )
                ],
              ),
            ),
    );
  }
}