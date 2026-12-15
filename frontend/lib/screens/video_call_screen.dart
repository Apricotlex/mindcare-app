import 'dart:async';
import 'package:flutter/material.dart';
import 'pembayaran_screen.dart';
import '../main.dart'; // Buat balik ke MainNavigation

class VideoCallScreen extends StatefulWidget {
  final String namaPsikolog;
  final int harga;

  const VideoCallScreen({super.key, required this.namaPsikolog, required this.harga});

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  bool _isMuted = false;
  bool _isVideoOff = false;
  int _secondsRemaining = 300; 
  Timer? _timer;
  bool _isSessionActive = true;

  @override
  void initState() {
    super.initState();
    _startTimer();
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

  String _formatRupiah(int harga) {
    return 'Rp${harga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }

  void _goToHome() {
    _timer?.cancel();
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
        content: const Text('Sesi video call gratis Anda telah berakhir. Mau perpanjang sesi (Berbayar)?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _goToHome(); // Balik ke Home
            },
            child: const Text('Akhiri Sesi'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PembayaranScreen(
                    nominal: (widget.harga * 0.5).toInt(),
                    namaPsikolog: widget.namaPsikolog,
                  ),
                ),
              );

              if (result == true && mounted) {
                setState(() {
                  _secondsRemaining = 300;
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

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              color: Colors.grey[900],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 80,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, size: 100, color: Colors.white54),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    widget.namaPsikolog,
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _isSessionActive ? 'Sedang Terhubung (Demo Mode)' : 'Sesi Berakhir',
                    style: TextStyle(color: _isSessionActive ? Colors.white70 : Colors.red),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 40,
            left: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: _secondsRemaining <= 60 ? Colors.red : Colors.black54,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer, color: Colors.white, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    'Sisa Waktu: $_formattedTime',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: Container(
              width: 100,
              height: 140,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white30, width: 2),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person, color: Colors.white54, size: 40),
                  Text('Anda', style: TextStyle(color: Colors.white54, fontSize: 12)),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildControlButton(
                  icon: _isMuted ? Icons.mic_off : Icons.mic,
                  color: _isMuted ? Colors.white : Colors.white24,
                  iconColor: _isMuted ? Colors.black : Colors.white,
                  onTap: () => setState(() => _isMuted = !_isMuted),
                ),
                _buildControlButton(
                  icon: _isVideoOff ? Icons.videocam_off : Icons.videocam,
                  color: _isVideoOff ? Colors.white : Colors.white24,
                  iconColor: _isVideoOff ? Colors.black : Colors.white,
                  onTap: () => setState(() => _isVideoOff = !_isVideoOff),
                ),
                _buildControlButton(
                  icon: Icons.call_end,
                  color: Colors.red,
                  iconColor: Colors.white,
                  onTap: _goToHome, // LANGSUNG KE HOME
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({required IconData icon, required Color color, required Color iconColor, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 65,
        height: 65,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Icon(icon, color: iconColor, size: 30),
      ),
    );
  }
}