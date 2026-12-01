import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/chat_message.dart';

class GeminiApiException implements Exception {
  final String message;
  final int? statusCode;

  GeminiApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class GeminiService {
  final http.Client _client;

  GeminiService({http.Client? client}) : _client = client ?? http.Client();

  /// Single turn query with temperature 0.4 (classification/penanganan)
  Future<String> analyzeSampah(
    String query, {
    void Function(String retryMessage)? onRetry,
  }) async {
    final contents = [
      {
        'role': 'user',
        'parts': [
          {'text': query}
        ]
      }
    ];

    return _sendRequestWithRetry(
      contents: contents,
      temperature: 0.4,
      onRetry: onRetry,
    );
  }

  /// Single turn query for DIY creation project with temperature 0.7
  Future<String> generateDiyProject(
    String materials, {
    void Function(String retryMessage)? onRetry,
  }) async {
    final prompt =
        'Saya memiliki tumpukan barang bekas berikut di rumah/kos: $materials. '
        'Rancanglah 1 ide proyek DIY fungsional yang praktis, bernilai guna, dan hemat biaya. '
        'Sertakan nama proyek, daftar alat sederhana yang dibutuhkan, langkah pembuatan ringkas, dan estimasi pengurangan sampah.';

    final contents = [
      {
        'role': 'user',
        'parts': [
          {'text': prompt}
        ]
      }
    ];

    return _sendRequestWithRetry(
      contents: contents,
      temperature: 0.7,
      onRetry: onRetry,
    );
  }

  /// Multi turn chat request with temperature 0.7
  Future<String> sendChatMessage(
    List<ChatMessage> conversation, {
    void Function(String retryMessage)? onRetry,
  }) async {
    final contents = conversation.map((msg) => msg.toGeminiContent()).toList();

    return _sendRequestWithRetry(
      contents: contents,
      temperature: 0.7,
      onRetry: onRetry,
    );
  }

  /// Request executor with try-catch & Auto-retry logic for 429/503 (max 2 retries)
  Future<String> _sendRequestWithRetry({
    required List<Map<String, dynamic>> contents,
    required double temperature,
    void Function(String message)? onRetry,
  }) async {
    // Check if API key is configured
    if (ApiConfig.apiKey.isEmpty ||
        ApiConfig.apiKey == 'GANTI-DENGAN-API-KEY') {
      throw GeminiApiException(
        'API Key belum diatur atau masih menggunakan template. '
        'Silakan masukkan API Key Gemini Anda pada lib/config/api_config.dart atau jalankan dengan --dart-define=GEMINI_API_KEY=...',
        statusCode: 401,
      );
    }

    final url = Uri.parse(ApiConfig.baseUrl);
    final payload = {
      'systemInstruction': {
        'parts': [
          {'text': ApiConfig.systemInstruction}
        ]
      },
      'contents': contents,
      'generationConfig': {
        'temperature': temperature,
        'topK': 40,
        'topP': 0.95,
        'maxOutputTokens': 2048,
      }
    };

    int attempts = 0;
    const maxRetries = 2;
    final backoffs = [2, 4]; // 2s, 4s exponential backoff

    while (true) {
      try {
        final response = await _client
            .post(
              url,
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode(payload),
            )
            .timeout(const Duration(seconds: 30));

        final statusCode = response.statusCode;

        if (statusCode == 200) {
          final data = jsonDecode(response.body);
          final candidates = data['candidates'] as List?;
          if (candidates != null && candidates.isNotEmpty) {
            final candidate = candidates[0];
            final parts = candidate['content']?['parts'] as List?;
            if (parts != null && parts.isNotEmpty) {
              return parts[0]['text'] ?? 'Tidak ada teks yang dihasilkan.';
            }
          }
          return 'Tidak ada jawaban yang diterima dari sistem.';
        }

        // Handle 429 or 503 auto retry
        if ((statusCode == 429 || statusCode == 503) && attempts < maxRetries) {
          final waitSec = backoffs[attempts];
          attempts++;
          onRetry?.call(
            'Server sibuk (Status $statusCode), mencoba ulang otomatis dalam $waitSec detik... (Percobaan ke-$attempts)',
          );
          await Future.delayed(Duration(seconds: waitSec));
          continue;
        }

        // Non-recoverable or retries exhausted
        if (statusCode == 429) {
          throw GeminiApiException(
            'Batas kuota penggunaan API sementara tercapai. Silakan tunggu 1 menit lalu coba lagi.',
            statusCode: 429,
          );
        } else if (statusCode == 400 || statusCode == 403) {
          throw GeminiApiException(
            'API Key tidak valid atau belum diatur. Periksa konfigurasi pada api_config.dart.',
            statusCode: statusCode,
          );
        } else if (statusCode == 503) {
          throw GeminiApiException(
            'Layanan server Gemini sedang dalam pemeliharaan atau kelebihan beban (503). Coba lagi beberapa saat.',
            statusCode: 503,
          );
        } else {
          String errorMessage = 'Permintaan gagal (Status $statusCode).';
          try {
            final errorJson = jsonDecode(response.body);
            if (errorJson['error']?['message'] != null) {
              errorMessage = errorJson['error']['message'];
            }
          } catch (_) {}
          throw GeminiApiException(errorMessage, statusCode: statusCode);
        }
      } on SocketException {
        throw GeminiApiException(
          'Tidak ada koneksi internet. Periksa Wi-Fi atau data seluler Anda.',
        );
      } on http.ClientException {
        throw GeminiApiException(
          'Tidak dapat menghubungi server. Periksa jaringan internet Anda.',
        );
      } on TimeoutException {
        throw GeminiApiException(
          'Koneksi waktu tunggu habis (timeout). Silakan periksa koneksi Anda dan coba lagi.',
        );
      } catch (e) {
        if (e is GeminiApiException) rethrow;
        throw GeminiApiException('Terjadi kesalahan tak terduga: ${e.toString()}');
      }
    }
  }
}
