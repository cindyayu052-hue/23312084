import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../screens/ai/ai_screen.dart'; // Pastikan path import ini benar

// State untuk mengatur perpindahan halaman
final indexProvider = StateProvider<int>((ref) => 0);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(indexProvider);

    // Fragment halaman: Index 0 untuk Dashboard, Index 1 untuk Chat AI
    final List<Map<String, dynamic>> fragment = [
      {
        'title': 'FloraBot Home',
        'body': _buildPlantDashboard(ref),
      },
      {
        'title': 'Konsultasi FloraBot',
        'body': const AiScreen(),
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          fragment[index]['title'],
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF1B5E20), // Hijau Botani
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: _buildPlantDrawer(ref, context),
      body: fragment[index]['body'],
    );
  }

  // TAMPILAN DASHBOARD AWAL YANG MENARIK
  Widget _buildPlantDashboard(WidgetRef ref) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [const Color(0xFFE8F5E9), Colors.white],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 40.0),
        child: Column(
          children: [
            const Icon(Icons.auto_awesome, size: 40, color: Color(0xFF2E7D32)),
            const SizedBox(height: 15),
            const Text(
              "Temukan Rahasia\nTanaman Subur",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B5E20),
                height: 1.2,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Setiap daun punya cerita unik. Apakah tanamanmu sedang haus, butuh cahaya, atau sekadar ingin nutrisi lebih?",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
            ),
            const SizedBox(height: 40),
            
            // Kartu Interaktif
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              elevation: 10,
              shadowColor: Colors.green.withOpacity(0.4),
              child: Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  children: [
                    const Text(
                      "Bingung kenapa daun tanamanmu menguning? Atau ingin tahu rahasia agar bunga mawar mekar sempurna?",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton.icon(
                      onPressed: () => ref.read(indexProvider.notifier).state = 1,
                      icon: const Icon(Icons.search_rounded),
                      label: const Text("Tanya FloraBot Sekarang"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        elevation: 5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 60),
            
            // Branding Mahasiswa
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text("Studi Kasus AI oleh:", style: TextStyle(fontSize: 10, color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text(
                    "CINDY AYU ESRIMA DEWI",
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green.shade900),
                  ),
                  Text(
                    "NPM: 23312084",
                    style: TextStyle(fontSize: 12, color: Colors.green.shade700),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TAMPILAN DRAWER (NAVIGASI SAMPING)
  Widget _buildPlantDrawer(WidgetRef ref, BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF1B5E20)),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.eco, color: Color(0xFF1B5E20), size: 40),
            ),
            accountName: const Text("Cindy Ayu Esrima Dewi", style: TextStyle(fontWeight: FontWeight.bold)),
            accountEmail: const Text("NPM: 23312084"),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined, color: Color(0xFF2E7D32)),
            title: const Text("Halaman Utama"),
            onTap: () {
              ref.read(indexProvider.notifier).state = 0;
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.chat_bubble_outline, color: Color(0xFF2E7D32)),
            title: const Text("Konsultasi FloraBot (AI)"),
            onTap: () {
              ref.read(indexProvider.notifier).state = 1;
              Navigator.pop(context);
            },
          ),
          const Spacer(),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text("FloraBot v1.0", style: TextStyle(color: Colors.grey, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}