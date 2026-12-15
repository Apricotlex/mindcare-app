import 'package:flutter/material.dart';

class ArtikelScreen extends StatelessWidget {
  const ArtikelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FF),
      appBar: AppBar(
        title: const Text('Artikel Kesehatan Mental', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Cara Atasi Overthinking dengan Mindfulness, Bantu Kamu Lebih Tenang!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, height: 1.3),
            ),
            const SizedBox(height: 8),
            const Text(
              'Sumber: psikologi.ui.ac.id | 6 Februari 2025',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 24),
            _buildParagraf(
              'Pernah nggak merasa kepalamu penuh dengan pikiran yang berputar-putar, bahkan untuk hal-hal kecil? Misalnya, terus-menerus memikirkan apakah pesanmu tadi terlalu singkat, atau mengulang-ulang adegan percakapan di kepala. Kalau iya, bisa jadi sedang mengalami overthinking.',
            ),
            _buildSubJudul('Apa Itu Overthinking?'),
            _buildParagraf(
              'Overthinking, atau berpikir secara berlebihan, adalah kondisi di mana seseorang terus-menerus memikirkan suatu hal tanpa henti. Pikiran ini sering kali terfokus pada masalah, kekhawatiran, atau penyesalan. Alih-alih menemukan solusi, overthinking malah membuat seseorang merasa lebih cemas dan kewalahan.',
            ),
            _buildParagraf(
              'Contohnya, kamu mungkin pernah menghabiskan waktu berjam-jam hanya untuk merenungkan apakah keputusan yang kamu buat sudah benar. Padahal, semakin lama kamu berpikir, semakin sulit rasanya untuk mengambil tindakan.',
            ),
            _buildSubJudul('Mengapa Overthinking Bisa Terjadi?'),
            _buildParagraf(
              'Overthinking biasanya berupa pengulangan pola pikir negatif, atau yang sering disebut dengan "ruminasi." Awalnya, kita mungkin berpikir bahwa merenung lebih lama bisa membantu menemukan solusi. Namun, dalam banyak kasus, pemikiran ini justru menjadi kebiasaan yang berulang tanpa menghasilkan solusi yang efektif. Ketika ini terjadi, seseorang mungkin mulai merasa bahwa pikiran mereka tidak terkendali. Akhirnya, siklus ini membuat seseorang merasa terjebak dalam overthinking yang sulit dihentikan.',
            ),
            _buildSubJudul('Hubungan Overthinking dan Mindfulness'),
            _buildParagraf(
              'Mindfulness adalah praktik kesadaran penuh terhadap momen saat ini, tanpa menghakimi pikiran atau perasaan yang muncul. Singkatnya, mindfulness mengajarkan kita untuk fokus pada "sekarang" daripada terjebak dalam pikiran tentang masa lalu atau masa depan.',
            ),
            _buildParagraf(
              'Ketika kita overthinking, pikiran kita cenderung berlarian ke masa lalu atau ke masa depan. Kurangnya kesadaran akan masa sekarang sering kali berujung pada emosi yang tidak menyenangkan dan membuat kita sulit menikmati kehidupan sehari-hari. Dengan melatih mindfulness, kita belajar untuk lebih fokus pada saat ini dan mengurangi kebiasaan berpikir yang berulang-ulang.',
            ),
            _buildSubJudul('Tips Mengatasi Overthinking'),
            _buildParagraf('Berikut adalah beberapa langkah sederhana yang bisa kamu coba:'),
            _buildList('Sadari Ketika Kamu Mulai Overthinking', 'Langkah pertama adalah mengenali bahwa kamu sedang overthinking. Misalnya, jika kamu mulai memikirkan masalah kecil berulang kali, coba berhenti sejenak dan katakan pada diri sendiri, "Ini hanya pikiranku, bukan kenyataan."'),
            _buildList('Latih Pernapasan Dalam', 'Teknik pernapasan dalam bisa membantu kamu kembali fokus ke momen sekarang. Coba tarik napas perlahan selama 4 detik, tahan selama 4 detik, lalu hembuskan selama 4 detik. Ulangi beberapa kali hingga pikiranmu lebih tenang.'),
            _buildList('Gunakan Teknik Grounding', 'Ketika pikiranmu terlalu berlarian, coba gunakan teknik grounding seperti "5-4-3-2-1": Sebutkan 5 hal yang kamu lihat, 4 hal yang bisa kamu sentuh, 3 hal yang bisa kamu dengar, 2 hal yang bisa kamu cium, dan 1 hal yang bisa kamu rasakan.'),
            _buildList('Mulai Menulis Jurnal', 'Tuliskan apa yang ada di pikiranmu ke dalam sebuah jurnal. Dengan menuangkannya ke kertas, kamu bisa "melepaskan" sebagian beban pikiranmu. Journaling juga membantu kamu merefleksikan apa yang mengganggu pikiranmu.'),
            _buildList('Meditasi Singkat', 'Luangkan waktu 5-10 menit setiap hari untuk meditasi. Duduklah dengan nyaman, tutup mata, dan fokus pada napasmu. Jika pikiranmu mulai melantur, sadari itu, lalu kembalikan fokusmu ke napas.'),
            const SizedBox(height: 16),
            _buildParagraf(
              'Overthinking memang melelahkan, tapi bukan berarti kita nggak bisa mengatasinya. Dengan menerapkan mindfulness, kita bisa melatih diri untuk lebih fokus pada momen sekarang dan melepaskan pikiran-pikiran yang tidak perlu. Jadi, mulai sekarang, yuk coba praktikkan langkah-langkah di atas. Apabila kamu masih kesulitan untuk mengontrol pikiranmu, jangan ragu mencari bantuan ke profesional, seperti psikolog dan psikiater, ya!',
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 12),
            const Text(
              'Penulis: Belinda Adriani Ariyantoputri, S.Psi., Dr. Dyah Triarini Indirasari, M.A., Psikolog',
              style: TextStyle(color: Colors.grey, fontSize: 12, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParagraf(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 14, height: 1.6, color: Colors.black87),
        textAlign: TextAlign.justify,
      ),
    );
  }

  Widget _buildSubJudul(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 12.0),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF5B85E8)),
      ),
    );
  }

  Widget _buildList(String judul, String isi) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF5B85E8))),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 14, height: 1.6, color: Colors.black87),
                children: [
                  TextSpan(text: '$judul: ', style: const TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(text: isi),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}