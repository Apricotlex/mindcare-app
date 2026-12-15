import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/api_config.dart';
import 'pembayaran_screen.dart';
import '../main.dart'; // Buat balik ke MainNavigation

class ChatScreen extends StatefulWidget {
  final String namaPsikolog;
  final int harga;

  const ChatScreen({super.key, required this.namaPsikolog, required this.harga});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  List<dynamic> _messages = [];
  bool _isLoading = true;

  int _secondsRemaining = 300; // 5 menit
  Timer? _timer;
  bool _isSessionActive = true;

  @override
  void initState() {
    super.initState();
    fetchMessages();
    _startTimer();
  }

  String _formatRupiah(int harga) {
    return 'Rp${harga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          if (_secondsRemaining > 0) {
            _secondsRemaining--;
          } else {
            _isSessionActive = false;
            _timer?.cancel();
            _showExtendDialog();
          }
        });
      }
    });
  }

  void _goToHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MainNavigation()),
      (route) => false,
    );
  }

  void _showExtendDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Waktu Gratis Habis'),
        content: const Text('Sesi konsultasi gratis Anda telah berakhir. Mau perpanjang sesi (Berbayar)?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Tutup dialog
              _goToHome(); // Balik ke Home
            },
            child: const Text('Akhiri Sesi'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context); // Tutup dialog
              // Buka halaman pembayaran QRIS
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PembayaranScreen(
                    nominal: (widget.harga * 0.5).toInt(),
                    namaPsikolog: widget.namaPsikolog,
                  ),
                ),
              );

              // Kalau dari pembayaran balik dengan status true (berhasil bayar)
              if (result == true && mounted) {
                setState(() {
                  _secondsRemaining = 300; // Reset timer
                  _isSessionActive = true;
                  _startTimer();
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pembayaran Berhasil! Sesi diperpanjang 5 menit.')),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF5B85E8)),
            child: Text('Perpanjang (${_formatRupiah((widget.harga * 0.5).toInt())})'),
          ),
        ],
      ),
    );
  }

  String get _formattedTime {
    final minutes = (_secondsRemaining / 60).floor();
    final seconds = _secondsRemaining % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  Future<void> fetchMessages() async {
    try {
      final response = await http.get(Uri.parse('${ApiConfig.baseUrl}/messages?user_id=1&psikolog_id=2'));
      final data = jsonDecode(response.body);
      if (!mounted) return;
      if (data['status'] == 'success') {
        setState(() {
          _messages = data['data'];
          _isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  Future<void> sendMessage() async {
    if (!_isSessionActive) return;
    final text = _messageController.text;
    if (text.isEmpty) return;

    _messageController.clear();

    try {
      await http.post(
        Uri.parse('${ApiConfig.baseUrl}/messages'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "sender_id": 1,
          "receiver_id": 2,
          "message": text,
        }),
      );
      fetchMessages();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal kirim pesan: $e')),
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.namaPsikolog, style: const TextStyle(fontSize: 16)),
            Text(
              _isSessionActive ? 'Sesi Gratis: $_formattedTime' : 'Sesi Berakhir',
              style: TextStyle(
                fontSize: 12, 
                color: _isSessionActive ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: _goToHome,
            tooltip: 'Akhiri Sesi',
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final msg = _messages[index];
                      final isMe = msg['sender_id'] == 1;
                      return Align(
                        alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: isMe ? const Color(0xFF5B85E8) : Colors.grey[200],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            msg['message'],
                            style: TextStyle(color: isMe ? Colors.white : Colors.black),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    enabled: _isSessionActive,
                    decoration: InputDecoration(
                      hintText: _isSessionActive ? 'Ketik pesan...' : 'Sesi gratis telah berakhir',
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: _isSessionActive ? const Color(0xFF5B85E8) : Colors.grey,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: _isSessionActive ? sendMessage : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}