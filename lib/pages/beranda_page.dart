import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BerandaPage extends StatelessWidget {
  final Function(int) onNavigateToTab;

  const BerandaPage({super.key, required this.onNavigateToTab});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF1B4332);
    const accentColor = Color(0xFF40916C);
    const softSage = Color(0xFFD8F3DC);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F9F6),
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: softSage,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.eco_rounded,
                color: primaryColor,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LestariAI Neglasari',
                  style: GoogleFonts.plusJakartaSans(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Edukasi & Pemanfaatan Limbah Mandiri',
                  style: GoogleFonts.inter(fontSize: 11, color: softSage),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero Banner
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B4332), Color(0xFF2D6A4F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      bottom: -30,
                      child: Icon(
                        Icons.compost_rounded,
                        size: 160,
                        color: Colors.white.withOpacity(0.08),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: softSage.withOpacity(0.25),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '🌱 Kawasan Neglasari Bebas Sampah',
                              style: GoogleFonts.inter(
                                fontSize: 11.5,
                                color: softSage,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Kelola Sampah Dari Rumah,\nCiptakan Lingkungan Berkah',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Lebih dari 60% sampah rumah tangga adalah bahan organik yang bisa diubah jadi kompos bernutrisi dan barang bernilai guna.',
                            style: GoogleFonts.inter(
                              fontSize: 12.5,
                              color: const Color(0xFFE8F5E9),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              ElevatedButton.icon(
                                onPressed: () =>
                                    onNavigateToTab(1), // Tab Pilah
                                icon: const Icon(
                                  Icons.search_rounded,
                                  size: 16,
                                ),
                                label: Text(
                                  'Cek Sampah',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.5,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF52B788),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 0,
                                ),
                              ),
                              const SizedBox(width: 10),
                              OutlinedButton.icon(
                                onPressed: () => onNavigateToTab(2), // Tab Chat
                                icon: const Icon(
                                  Icons.chat_bubble_outline,
                                  size: 16,
                                ),
                                label: Text(
                                  'Tanya AI',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12.5,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  side: const BorderSide(color: softSage),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),

            // Section 1: Kategori Sampah
            Text(
              '4 Kategori Pemilahan Sampah',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Pemisahan dari sumber mencegah penumpukan bau di lingkungan Neglasari:',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 12),
            _buildCategoryGrid(),

            const SizedBox(height: 24),

            // Section 2: Panduan Visual Edukasi Praktis
            Text(
              'Pengetahuan & Solusi Limbah Mandiri',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Langkah nyata yang mudah dipraktikkan di rumah tangga dan kamar kos:',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 12),

            // Card 1: Kompos Takakura / Ember Tertutup
            _buildArticleCard(
              imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRE9Z9dHgfBIE9z43he1WOjMQOoii0icnM_0LdyQXgKg&s=10',
              tag: 'Organik & Dapur',
              tagColor: const Color(0xFF2D6A4F),
              title: 'Kompos Ember Kedap Udara untuk Kamar Kos & Lahan Sempit',
              summary: 'Gunakan metode Takakura atau ember komposter bertingkat. Cacah sisa sayur dan kulit buah, beri lapisan sekam/daun kering, lalu tutup rapat. Tanpa bau, tanpa belatung, dan hemat ruang!',
              tip: 'Hindari memasukkan daging berlemak & tulang agar wadah tidak membusuk menyengat.',
            ),
            const SizedBox(height: 16),

            // Card 2: Daur Ulang Plastik & Upcycling
            _buildArticleCard(
              imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ23CTkTpKRx4UZIVudtb5F4oxWaLSe4gwpMavjyP68XVCNb2wOUpwCPD_h&s=10',
              tag: 'Anorganik & Daur Ulang',
              tagColor: const Color(0xFF1D3557),
              title: 'Cuci-Keringkan Sebelum Setor ke Bank Sampah',
              summary: 'Botol plastik, cup boba, dan kaleng minuman harus dibilas dan dikeringkan sebelum dikumpulkan. Sampah bersih memiliki nilai jual lebih tinggi dan aman disimpan di teras rumah tanpa mengundang semut.',
              tip: 'Remas botol plastik untuk menghemat ruang penyimpanan di tempat sampah.',
            ),
            const SizedBox(height: 16),

            // Card 3: Bahaya Limbah B3 Rumah Tangga
            _buildArticleCard(
              imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSECTUDnGNU0CeTkITHtKnD6gu19cMfb_EFwRxZTrl7nOm_-2yeu9PMYqoF&s=10',
              tag: 'Peringatan Khusus B3',
              tagColor: const Color(0xFFD90429),
              title: 'Pisahkan Baterai, Lampu & Obat Kadaluwarsa!',
              summary: 'Limbah B3 mengandung zat korosif dan logam berat yang dapat mencemari air tanah permukiman jika dibuang ke selokan atau dibakar di pekarangan warga.',
              tip: 'Simpan baterai bekas dalam wadah toples plastik kering sebelum diserahkan ke TPS 3R.',
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryGrid() {
    final categories = [
      {
        'title': 'Organik',
        'desc': 'Sisa sayur, buah, nasi, daun kering',
        'icon': Icons.eco_rounded,
        'bg': const Color(0xFFE8F5E9),
        'color': const Color(0xFF2E7D32),
      },
      {
        'title': 'Anorganik',
        'desc': 'Kardus, botol plastik, kaleng, kaca',
        'icon': Icons.recycling_rounded,
        'bg': const Color(0xFFE3F2FD),
        'color': const Color(0xFF1565C0),
      },
      {
        'title': 'Residu',
        'desc': 'Tisu kotor, popok, styrofoam kotor',
        'icon': Icons.delete_outline_rounded,
        'bg': const Color(0xFFFFF3E0),
        'color': const Color(0xFFE65100),
      },
      {
        'title': 'Limbah B3',
        'desc': 'Baterai, racun serangga, obat kadaluwarsa',
        'icon': Icons.warning_amber_rounded,
        'bg': const Color(0xFFFFEBEE),
        'color': const Color(0xFFC62828),
      },
    ];

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.35,
      ),
      itemCount: categories.length,
      itemBuilder: (context, idx) {
        final item = categories[idx];
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: (item['color'] as Color).withOpacity(0.2),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: item['bg'] as Color,
                child: Icon(
                  item['icon'] as IconData,
                  size: 18,
                  color: item['color'] as Color,
                ),
              ),
              const Spacer(),
              Text(
                item['title'] as String,
                style: GoogleFonts.plusJakartaSans(
                  fontWeight: FontWeight.bold,
                  fontSize: 13.5,
                  color: item['color'] as Color,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item['desc'] as String,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(
                  fontSize: 10.5,
                  color: Colors.grey.shade600,
                  height: 1.25,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildArticleCard({
    required String imageUrl,
    required String tag,
    required Color tagColor,
    required String title,
    required String summary,
    required String tip,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Visual Image from Internet
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.network(
              imageUrl,
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  height: 160,
                  color: Colors.grey.shade100,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 140,
                  color: const Color(0xFFD8F3DC),
                  child: const Center(
                    child: Icon(
                      Icons.broken_image_rounded,
                      color: Color(0xFF40916C),
                      size: 36,
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: tagColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    tag,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: tagColor,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1B4332),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  summary,
                  style: GoogleFonts.inter(
                    fontSize: 12.5,
                    color: const Color(0xFF4A5568),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F9F6),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFD8F3DC)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.tips_and_updates_outlined,
                        size: 16,
                        color: Color(0xFF40916C),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Tips: $tip',
                          style: GoogleFonts.inter(
                            fontSize: 11.5,
                            color: const Color(0xFF2D6A4F),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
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
