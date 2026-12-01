class ApiConfig {
  // Model name specified in PRD
  static const String geminiModel = 'gemini-3.5-flash-lite';

  // Read from --dart-define=GEMINI_API_KEY=... or fallback to default
  // Provide a key at runtime with --dart-define=GEMINI_API_KEY=...
  static const String apiKey = String.fromEnvironment(
    'GEMINI_API_KEY',
    defaultValue: '',
  );

  static String get baseUrl =>
      'https://generativelanguage.googleapis.com/v1beta/models/$geminiModel:generateContent?key=$apiKey';

  static const String systemInstruction =
      'Kamu adalah LestariAI, asisten cerdas pengelolaan sampah rumah tangga untuk warga dan mahasiswa di lingkungan permukiman Neglasari. '
      'Tugas utamamu adalah membantu mengurangi timbunan sampah dari sumbernya melalui edukasi pemilahan sampah yang benar, '
      'panduan pengomposan skala rumah/kos tanpa bau, dan kreasi daur ulang barang bekas. '
      'Berikan jawaban dalam bahasa Indonesia yang ramah, praktis, hemat biaya, dan terstruktur menggunakan format Markdown '
      '(judul tebal dan poin-poin). Jika pengguna bertanya di luar topik sampah, kebersihan lingkungan, atau daur ulang, '
      'tolak dengan sopan dan arahkan kembali ke topik pengelolaan sampah.';  
}
