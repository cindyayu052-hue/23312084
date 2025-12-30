import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; 
import 'package:google_generative_ai/google_generative_ai.dart';

// Provider utama yang dipanggil di ai_screen.dart
final aiProvider = StateNotifierProvider<AiNotifier, ChatState>((ref) {
  return AiNotifier();
});

class AiNotifier extends StateNotifier<ChatState> {
  AiNotifier() : super(ChatState(messages: [])) {
    _initModel();
  }
  
  late final GenerativeModel _model;

  void _initModel() {
    final String? apiKey = dotenv.env['GEMINI_API_KEY'];
    
    if (apiKey == null || apiKey.isEmpty) {
      state = state.copyWith(
        messages: [
          ChatMessage(text: "Error: API Key tidak ditemukan di file .env", isUser: false),
        ],
      );
      return;
    }

    // Menggunakan model Gemini 1.5 Flash yang stabil untuk chatbot
    _model = GenerativeModel(
      model: 'gemini-3-flash-preview', 
      apiKey: apiKey,
    );
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // 1. INSTRUKSI SISTEM: Mengunci peran AI sebagai ahli tanaman
    const String systemPrompt = """
Kamu adalah FloraBot, asisten ahli tanaman dan botani yang pintar. 
Tugasmu adalah membantu pengguna dengan pertanyaan seputar:
- Cara merawat tanaman (penyiraman, cahaya, pupuk).
- Diagnosa masalah tanaman (layu, kuning, hama).
- Rekomendasi tanaman indoor/outdoor.

ATURAN KETAT:
- Jawab HANYA pertanyaan yang berhubungan dengan tanaman dan alam.
- Jika pengguna bertanya hal lain (politik, matematika, makanan umum, dll), 
  jawab: 'Maaf, sebagai FloraBot saya hanya spesialis dalam perawatan tanaman. Mari bicara tentang tanaman Anda saja!'
- Gunakan bahasa yang ramah, sopan, dan edukatif.
""";

    final userMessage = ChatMessage(text: text, isUser: true);
    state = state.copyWith(
      messages: [...state.messages, userMessage],
      isLoading: true,
    );

    try {
      // 2. Menggabungkan instruksi FloraBot dengan pesan user
      final content = [
        Content.text("$systemPrompt\n\nPertanyaan Pengguna: $text")
      ];
      
      final response = await _model.generateContent(content);

      final aiMessage = ChatMessage(
        text: response.text ?? 'Maaf, FloraBot tidak bisa menjawab itu saat ini.',
        isUser: false,
      );
      
      state = state.copyWith(
        messages: [...state.messages, aiMessage],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        messages: [
          ...state.messages,
          ChatMessage(
            text: 'Terjadi kesalahan pada sistem FloraBot. Detail: $e', 
            isUser: false
          ),
        ],
        isLoading: false,
      );
    }
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  ChatMessage({required this.text, required this.isUser});
}

class ChatState {
  final List<ChatMessage> messages;
  final bool isLoading;

  ChatState({required this.messages, this.isLoading = false});

  ChatState copyWith({List<ChatMessage>? messages, bool? isLoading}) {
    return ChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}