import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _questionIndex = 0;
  final List<String> _answers = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('SCENT PROFILE MATCHMAKER', style: TextStyle(color: AppTheme.primaryGold, letterSpacing: 2, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text('Question ${_questionIndex + 1} of 4', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            _buildQuizBody(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizBody() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppTheme.cardGray, borderRadius: BorderRadius.circular(16)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('How would you describe your style?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildOptionButton('Timeless & Minimalist'),
          _buildOptionButton('Exotic & Bold'),
          _buildOptionButton('Fresh & Athletic'),
        ],
      ),
    );
  }

  Widget _buildOptionButton(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppTheme.primaryGold),
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onPressed: () {
          setState(() {
            _answers.add(title);
            if (_questionIndex < 3) {
              _questionIndex++;
            } else {
              // Quiz completes
            }
          });
        },
        child: Text(title, style: const TextStyle(color: Colors.white)),
      ),
    );
  }
}
