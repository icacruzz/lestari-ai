import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';

class MarkdownResultCard extends StatelessWidget {
  final String markdownData;
  final String? title;
  final String? shareSubject;

  const MarkdownResultCard({
    super.key,
    required this.markdownData,
    this.title,
    this.shareSubject,
  });

  void _shareContent(BuildContext context) {
    final text = '${title != null ? "$title\n\n" : ""}$markdownData\n\n— Dibagikan dari LestariAI (Edisi Neglasari Bersih)';
    Share.share(
      text,
      subject: shareSubject ?? 'Panduan Pemilahan Sampah LestariAI',
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF1B4332);
    const accentColor = Color(0xFF40916C);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: accentColor.withOpacity(0.15),
          width: 1.2,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFD8F3DC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.eco_rounded,
                  color: primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title ?? 'Hasil Analisis LestariAI',
                  style: GoogleFonts.plusJakartaSans(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: primaryColor,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Bagikan ke WhatsApp / Sosmed',
                icon: const Icon(Icons.share_outlined, color: accentColor),
                onPressed: () => _shareContent(context),
              ),
            ],
          ),
          const Divider(height: 24, thickness: 1, color: Color(0xFFE5E7EB)),
          MarkdownBody(
            data: markdownData,
            selectable: true,
            styleSheet: MarkdownStyleSheet(
              p: GoogleFonts.inter(
                fontSize: 14.5,
                height: 1.6,
                color: const Color(0xFF2D3748),
              ),
              h1: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: primaryColor,
                height: 1.4,
              ),
              h2: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: primaryColor,
                height: 1.4,
              ),
              h3: GoogleFonts.plusJakartaSans(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: primaryColor,
                height: 1.4,
              ),
              strong: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
              listBullet: GoogleFonts.inter(
                fontSize: 14,
                color: accentColor,
              ),
              blockSpacing: 12,
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => _shareContent(context),
              icon: const Icon(Icons.share, size: 16, color: primaryColor),
              label: Text(
                'Bagikan Panduan Ini',
                style: GoogleFonts.plusJakartaSans(
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 12.5,
                ),
              ),
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFFD8F3DC),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
