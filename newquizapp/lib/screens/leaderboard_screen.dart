import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> entries = List.generate(
      8,
      (i) => {'name': 'Player ${i + 1}', 'points': 1200 - i * 100},
    );

    final gradient = LinearGradient(
      colors: [Colors.indigo.shade700, Colors.blueAccent],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () =>
              Navigator.pop(context), // 👈 goes back to previous screen
        ),

        backgroundColor: Colors.indigo.shade700,
        elevation: 0,
      ),

      body: Container(
        decoration: BoxDecoration(gradient: gradient),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text(
                "🏆 Leaderboard",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 20),

              // Top 3 Users Highlight
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildTopUser(
                      context,
                      "🥈",
                      entries[1]['name'] as String,
                      entries[1]['points'] as int,
                    ),
                    _buildTopUser(
                      context,
                      "🥇",
                      entries[0]['name'] as String,
                      entries[0]['points'] as int,
                    ),
                    _buildTopUser(
                      context,
                      "🥉",
                      entries[2]['name'] as String,
                      entries[2]['points'] as int,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Remaining Users List
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: entries.length - 3,
                    itemBuilder: (context, idx) {
                      final e = entries[idx + 3];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.blueAccent,
                              child: Text(
                                '${idx + 4}',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            title: Text(
                              e['name'] as String,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            trailing: Text(
                              '${e['points']} pts',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                color: Colors.indigo,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopUser(
    BuildContext context,
    String emoji,
    String name,
    int points,
  ) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 40)),
        const SizedBox(height: 6),
        CircleAvatar(
          radius: 34,
          backgroundColor: Colors.white,
          child: Icon(Icons.person, color: Colors.indigo, size: 34),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          '$points pts',
          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13),
        ),
      ],
    );
  }
}
