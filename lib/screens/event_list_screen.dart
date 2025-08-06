import 'dart:ui';
import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'add_event_screen.dart';

class EventListScreen extends StatelessWidget {
  EventListScreen({super.key});

  final List<Map<String, String>> events = [
    {"title": "Flutter Workshop", "desc": "Dasar Flutter"},
    {"title": "IDCode 2025", "desc": "Kompetisi Coding Indonesia"},
    {"title": "Tech Talk", "desc": "Diskusi tren teknologi terkini"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        title: const Text("Daftar Event"),
        backgroundColor: Colors.black.withOpacity(0.4),
        elevation: 0,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Kembali ke LoginScreen
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          )
        ],
      ),
      body: Stack(
        children: [
          // Gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1A1A1A), Color(0xFF121212)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Event list
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 100, 16, 16),
            child: ListView.builder(
              itemCount: events.length,
              itemBuilder: (context, index) {
                return _buildEventCard(
                  events[index]["title"]!,
                  events[index]["desc"]!,
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEventScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text("Tambah Event"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildEventCard(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ListTile(
              leading: const Icon(Icons.event_note, color: Colors.white),
              title: Text(
                title,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                description,
                style: const TextStyle(color: Colors.white70),
              ),
              trailing: const Icon(Icons.arrow_forward_ios,
                  color: Colors.white38, size: 18),
            ),
          ),
        ),
      ),
    );
  }
}
