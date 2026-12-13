import 'package:flutter/material.dart';
import 'chat_screen.dart';
import 'video_call_screen.dart'; // Pastiin file ini nanti lu bikin

class JadwalScreen extends StatefulWidget {
  final String namaPsikolog;
  final String fotoUrl;
  final int harga;

  const JadwalScreen({
    super.key,
    required this.namaPsikolog,
    required this.fotoUrl,
    required this.harga,
  });

  @override
  State<JadwalScreen> createState() => _JadwalScreenState();
}

class _JadwalScreenState extends State<JadwalScreen> {
  String _selectedDay = 'Sen, 14';
  String? _selectedTime;

  // Data dummy tanggal dan jam
  final List<Map<String, String>> _days = [
    {'day': 'Hari ini', 'date': '13'},
    {'day': 'Sen', 'date': '14'},
    {'day': 'Sel', 'date': '15'},
    {'day': 'Rab', 'date': '16'},
  ];

  final List<String> _times = ['09:00', '10:30', '13:00', '15:30', '19:00'];

  // Fungsi format Rupiah
  String _formatRupiah(int harga) {
    return 'Rp${harga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }

  // Fungsi buat nampilin Bottom Sheet Chat / Video Call
  void _showMetodeKonsultasi() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Pilih Metode Konsultasi',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              
              // Pilihan Chat
              ListTile(
                leading: const Icon(Icons.chat, color: Color(0xFF5B85E8)),
                title: const Text('Chat (Pesan Teks)', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text('Konsultasi via teks'),
                onTap: () {
                  Navigator.pop(context); // Tutup bottom sheet
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatScreen(
                        namaPsikolog: widget.namaPsikolog,
                        harga: widget.harga, // Lempar harga ke Chat
                      ),
                    ),
                  );
                },
              ),
              
              const Divider(),
              
              // Pilihan Video Call
              ListTile(
                leading: const Icon(Icons.videocam, color: Color(0xFF5B85E8)),
                title: const Text('Video Call', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text('Konsultasi tatap muka virtual'),
                onTap: () {
                  Navigator.pop(context); // Tutup bottom sheet
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VideoCallScreen(
                        namaPsikolog: widget.namaPsikolog,
                        harga: widget.harga, // Lempar harga ke Video Call
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      appBar: AppBar(
        title: const Text('Jadwalkan Konsultasi', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [
          // Banner Info
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            color: const Color(0xFFDDE7FF),
            child: const Row(
              children: [
                Icon(Icons.info, color: Color(0xFF5B85E8), size: 20),
                SizedBox(width: 8),
                Text('Baca syarat pemesanan konsultasi kami.', style: TextStyle(color: Colors.black87, fontSize: 13)),
              ],
            ),
          ),
          
          // Kartu Info Psikolog
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    widget.fotoUrl, 
                    width: 60, 
                    height: 80, 
                    fit: BoxFit.cover, 
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 60, height: 80, color: Colors.grey[200], 
                      child: const Icon(Icons.person)
                    )
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.namaPsikolog, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      const Text('Psikolog Klinis', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      const SizedBox(height: 8),
                      Text(_formatRupiah(widget.harga), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const Divider(thickness: 8, color: Color(0xFFF3F6FF)),

          // Pilih Tanggal
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Pilih Tanggal & Waktu Konsultasi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _days.map((item) {
                      final isSelected = _selectedDay == '${item['day']}, ${item['date']}';
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedDay = '${item['day']}, ${item['date']}';
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected ? const Color(0xFF5B85E8).withOpacity(0.1) : Colors.white,
                            border: Border.all(color: isSelected ? const Color(0xFF5B85E8) : Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Text(item['day']!, style: TextStyle(color: isSelected ? const Color(0xFF5B85E8) : Colors.grey, fontSize: 12)),
                              const SizedBox(height: 4),
                              Text(item['date']!, style: TextStyle(color: isSelected ? const Color(0xFF5B85E8) : Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          // Pilih Jam
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Waktu', style: TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: _times.map((time) {
                    final isSelected = _selectedTime == time;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedTime = time;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF5B85E8).withOpacity(0.1) : Colors.white,
                          border: Border.all(color: isSelected ? const Color(0xFF5B85E8) : Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          time,
                          style: TextStyle(color: isSelected ? const Color(0xFF5B85E8) : Colors.black, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          const Spacer(),

          // Tombol Lanjut Bawah
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _selectedTime == null ? 'Pilih tanggal & waktu' : '$_selectedDay • $_selectedTime',
                      style: TextStyle(color: _selectedTime == null ? Colors.grey : Colors.black, fontSize: 14),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: _selectedTime == null 
                    ? null 
                    : _showMetodeKonsultasi, // Panggil pop-up Chat/Video
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedTime == null ? Colors.grey.shade300 : const Color(0xFF5B85E8),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: const Text('Lanjut', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}