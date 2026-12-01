import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/sampah_history.dart';
import '../services/gemini_service.dart';
import '../services/local_storage_service.dart';
import '../widgets/error_alert_box.dart';
import '../widgets/markdown_result_card.dart';

class PilahPage extends StatefulWidget {
  const PilahPage({super.key});

  @override
  State<PilahPage> createState() => _PilahPageState();
}

class _PilahPageState extends State<PilahPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _pilahInputController = TextEditingController();
  final TextEditingController _diyInputController = TextEditingController();

  final GeminiService _geminiService = GeminiService();

  bool _isLoading = false;
  String? _statusMessage;
  String? _errorMessage;
  String? _analysisResult;
  String? _lastQuery;
  String _currentMode = 'pilah'; // 'pilah' or 'diy'

  final List<String> _quickChipsPilah = [
    'Wadah sterofoam bekas makanan berminyak',
    'Sisa sayur & kulit buah dapur',
    'Baterai & lampu bohlam bekas',
    'Botol plastik air mineral & kardus paket',
  ];

  final List<String> _quickChipsDiy = [
    '4 galon sekali pakai & 3 kardus bekas',
    '5 botol plastik 1.5L & sumpit bambu',
    'Kaleng biskuit bekas & kardus susu',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() {
          _currentMode = _tabController.index == 0 ? 'pilah' : 'diy';
          _errorMessage = null;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _pilahInputController.dispose();
    _diyInputController.dispose();
    super.dispose();
  }

  Future<void> _handleProcess() async {
    final isPilah = _currentMode == 'pilah';
    final controller = isPilah ? _pilahInputController : _diyInputController;
    final query = controller.text.trim();

    // 1. Validasi input kosong di UI layer (PRD 5.3 item 1 & PRD 4.1 item 2)
    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isPilah
                ? 'Ketik atau pilih jenis sampah terlebih dahulu!'
                : 'Daftar barang bekas tidak boleh kosong!',
            style: GoogleFonts.inter(fontWeight: FontWeight.w500),
          ),
          backgroundColor: const Color(0xFFD90429),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _analysisResult = null;
      _lastQuery = query;
      _statusMessage = isPilah
          ? 'Menganalisis jenis sampah...'
          : 'Merancang ide kreasi DIY...';
    });

    try {
      String response;
      if (isPilah) {
        response = await _geminiService.analyzeSampah(
          query,
          onRetry: (msg) {
            if (mounted) setState(() => _statusMessage = msg);
          },
        );
      } else {
        response = await _geminiService.generateDiyProject(
          query,
          onRetry: (msg) {
            if (mounted) setState(() => _statusMessage = msg);
          },
        );
      }

      // Save to local storage for offline view
      final history = SampahHistory(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        query: query,
        response: response,
        category: _currentMode,
        createdAt: DateTime.now(),
      );
      await LocalStorageService.saveHistory(history);

      if (mounted) {
        setState(() {
          _analysisResult = response;
          _isLoading = false;
          _statusMessage = null;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _statusMessage = null;
          _errorMessage = e.toString();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF1B4332);
    const accentColor = Color(0xFF40916C);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F9F6),
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        centerTitle: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'LestariAI Neglasari',
              style: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            Text(
              'Asisten Pemilah & Olah Sampah Mandiri',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: const Color(0xFFD8F3DC),
              ),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF52B788),
          indicatorWeight: 3.5,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w700,
            fontSize: 13.5,
          ),
          tabs: const [
            Tab(
              icon: Icon(Icons.recycling_rounded, size: 20),
              text: 'Pilah Cepat',
            ),
            Tab(
              icon: Icon(Icons.handyman_rounded, size: 20),
              text: 'Kalkulator Kreasi DIY',
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Mode Banner Info
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFD8F3DC).withOpacity(0.6),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: accentColor.withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _currentMode == 'pilah'
                        ? Icons.info_outline_rounded
                        : Icons.lightbulb_outline_rounded,
                    color: primaryColor,
                    size: 22,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _currentMode == 'pilah'
                          ? 'Ketahui cara pilah sampah rumah & kos agar lingkungan Neglasari bersih & bebas bau.'
                          : 'Ubah barang bekas di teras rumah/kos jadi barang fungsional & bernilai.',
                      style: GoogleFonts.inter(
                        fontSize: 12.5,
                        color: primaryColor,
                        fontWeight: FontWeight.w500,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Input Card (Bento Style)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _currentMode == 'pilah'
                        ? 'Apa sampah yang ingin Anda periksa?'
                        : 'Daftar barang bekas yang menumpuk:',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _currentMode == 'pilah'
                        ? _pilahInputController
                        : _diyInputController,
                    maxLines: 3,
                    style: GoogleFonts.inter(fontSize: 14.5),
                    decoration: InputDecoration(
                      hintText: _currentMode == 'pilah'
                          ? 'Contoh: Wadah sterofoam bekas seblak, botol kecap kaca, kulit jeruk...'
                          : 'Contoh: 4 galon sekali pakai, 3 kardus paket, botol detergen kosong...',
                      hintStyle: GoogleFonts.inter(
                        color: Colors.grey.shade400,
                        fontSize: 13.5,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF8FAF9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: Colors.grey.shade200),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(color: accentColor, width: 1.5),
                      ),
                      contentPadding: const EdgeInsets.all(14),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Quick prompt chips
                  Text(
                    'Pilihan Cepat:',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: (_currentMode == 'pilah'
                            ? _quickChipsPilah
                            : _quickChipsDiy)
                        .map((chipText) {
                      return ActionChip(
                        label: Text(
                          chipText,
                          style: GoogleFonts.inter(
                            fontSize: 11.5,
                            color: primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        backgroundColor: const Color(0xFFD8F3DC),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(color: accentColor.withOpacity(0.2)),
                        ),
                        onPressed: () {
                          if (_currentMode == 'pilah') {
                            _pilahInputController.text = chipText;
                          } else {
                            _diyInputController.text = chipText;
                          }
                          _handleProcess();
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  // CTA Button
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleProcess,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentColor,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: accentColor.withOpacity(0.6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      child: _isLoading
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.2,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  _statusMessage ?? 'Memproses...',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.5,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _currentMode == 'pilah'
                                      ? Icons.search_rounded
                                      : Icons.auto_awesome_rounded,
                                  size: 19,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _currentMode == 'pilah'
                                      ? 'Analisis Sampah Sekarang'
                                      : 'Rancang Ide Kreasi DIY',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Error display
            if (_errorMessage != null)
              ErrorAlertBox(
                message: _errorMessage!,
                onRetry: _handleProcess,
              ),

            // Result Display
            if (_analysisResult != null) ...[
              MarkdownResultCard(
                markdownData: _analysisResult!,
                title: _currentMode == 'pilah'
                    ? 'Hasil Pemilahan: $_lastQuery'
                    : 'Ide Kreasi: $_lastQuery',
                shareSubject: _currentMode == 'pilah'
                    ? 'Panduan Pemilahan Sampah: $_lastQuery'
                    : 'Ide Kreasi Daur Ulang: $_lastQuery',
              ),
              const SizedBox(height: 24),
            ],
          ],
        ),
      ),
    );
  }
}
