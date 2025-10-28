import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../widgets/quiz_card.dart';
import '../widgets/bottom_nav.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String userName = 'Lakshmi';

  // ✅ For filtering
  String _selectedCategory = 'All';
  String _searchQuery = '';

  // ✅ Filtered quizzes
  List get _filteredQuizzes {
    return sampleQuizzes.where((quiz) {
      final matchesCategory = _selectedCategory == 'All' ||
          quiz.category.toLowerCase() == _selectedCategory.toLowerCase();

      final matchesSearch = quiz.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          quiz.description.toLowerCase().contains(_searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const AppBottomNav(),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(right: 1.0),
          child: CircleAvatar(child: Image.asset('assets/images/nav-logo.png')),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, $userName',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(
              'Ready for a quiz today?',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔍 Search bar
            TextField(
              onChanged: (value) {
                setState(() => _searchQuery = value);
              },
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search quizzes',
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // 🏷️ Category chips
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (var category in ['All', 'Science', 'GK', 'Tech', 'Math', 'History', 'Sports', 'Language'])
                    _chip(category),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // 🧩 Filtered list
            Expanded(
              child: _filteredQuizzes.isEmpty
                  ? const Center(
                      child: Text('No quizzes found 😕'),
                    )
                  : ListView.builder(
                      itemCount: _filteredQuizzes.length,
                      itemBuilder: (context, idx) =>
                          QuizCard(quiz: _filteredQuizzes[idx]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Category chip widget
  Widget _chip(String text) {
    final isSelected = _selectedCategory == text;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
          ),
        ),
        selected: isSelected,
        selectedColor: Colors.blueAccent,
        onSelected: (_) {
          setState(() => _selectedCategory = text);
        },
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
