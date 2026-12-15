import 'package:flutter/material.dart';

class PembayaranScreen extends StatelessWidget {
  final int nominal;
  final String namaPsikolog;

  const PembayaranScreen({
    super.key,
    required this.nominal,
    required this.namaPsikolog,
  });

  String _formatRupiah(int harga) {
    return 'Rp${harga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      appBar: AppBar(
        title: const Text('Pembayaran', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text('Selesaikan Pembayaran', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Perpanjangan sesi dengan $namaPsikolog', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            
            // Nominal
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text('Total Tagihan', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text(
                    _formatRupiah(nominal),
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF5B85E8)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // QRIS Dummy
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 5))],
              ),
              child: Column(
                children: [
                  const Text('Scan QRIS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),
                  // Bikin QR dummy pakai Icon atau Grid (biar nggak butuh gambar eksternal)
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.qr_code_2, size: 180, color: Colors.black),
                  ),
                  const SizedBox(height: 16),
                  const Text('Atas nama: MindCare App', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            
            const Spacer(),
            
            // Tombol Saya Sudah Bayar
            ElevatedButton(
              onPressed: () {
                // Kembali ke halaman sebelumnya (Chat/Video) sambil bawa status sukses
                Navigator.pop(context, true); 
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5B85E8),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
              child: const Text('Saya Sudah Bayar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}