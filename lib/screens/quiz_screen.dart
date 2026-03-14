import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../data/quiz_data.dart';
import '../theme/app_theme.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final QuizDeck deck;

  const QuizScreen({super.key, required this.deck});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<QuizCard> _shuffledCards;
  int _currentIndex = 0;
  int _correct = 0;
  int _incorrect = 0;
  bool? _selectedCorrect; // null = not answered yet
  String? _selectedOption; // which option text was tapped

  @override
  void initState() {
    super.initState();
    _shuffledCards = List.from(widget.deck.cards)..shuffle(Random());
  }

  void _answer(bool correct, String option) {
    if (_selectedCorrect != null) return;
    setState(() {
      _selectedCorrect = correct;
      _selectedOption = option;
      if (correct) {
        _correct++;
      } else {
        _incorrect++;
      }
    });
  }

  void _next() {
    if (_currentIndex >= _shuffledCards.length - 1) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            deck: widget.deck,
            correct: _correct,
            incorrect: _incorrect,
            total: _shuffledCards.length,
          ),
        ),
      );
      return;
    }
    setState(() {
      _currentIndex++;
      _selectedCorrect = null;
      _selectedOption = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = _shuffledCards[_currentIndex];
    final total = _shuffledCards.length;
    final progress = (_currentIndex + 1) / total;

    // Build 4 options: 1 correct (answer) + 3 wrong (from other cards)
    final otherAnswers = widget.deck.cards
        .where((c) => c.answer != card.answer)
        .map((c) => c.answer)
        .toList()
      ..shuffle(Random());
    final wrongOptions = otherAnswers.take(3).toList();
    final options = [card.answer, ...wrongOptions]..shuffle(Random());

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0D1B2A),
              Color(0xFF1B2838),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => _showExitDialog(context),
                      icon: const Icon(Icons.close_rounded),
                      style: IconButton.styleFrom(
                        backgroundColor: AppTheme.surface.withValues(alpha: 0.5),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${widget.deck.title} • Quiz',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: progress,
                              backgroundColor: AppTheme.surface,
                              valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primary),
                              minHeight: 6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        _ScoreChip(
                          icon: Icons.check_rounded,
                          count: _correct,
                          color: AppTheme.success,
                        ),
                        const SizedBox(width: 8),
                        _ScoreChip(
                          icon: Icons.close_rounded,
                          count: _incorrect,
                          color: AppTheme.error,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppTheme.surface.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: AppTheme.primary.withValues(alpha: 0.25),
                          ),
                        ),
                        child: Text(
                          card.question,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                height: 1.4,
                                color: Colors.white,
                              ),
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 300.ms)
                          .slideY(begin: 0.05, end: 0, curve: Curves.easeOut),
                      const SizedBox(height: 24),
                      ...List.generate(options.length, (i) {
                        final option = options[i];
                        final isCorrect = option == card.answer;
                        final wasSelected = _selectedCorrect != null &&
                            ((isCorrect && _selectedCorrect!) ||
                                (!isCorrect && option == _selectedOption));
                        Color? borderColor;
                        Color? bgColor;
                        if (_selectedCorrect != null) {
                          if (isCorrect) {
                            borderColor = AppTheme.success;
                            bgColor = AppTheme.success.withValues(alpha: 0.15);
                          } else if (wasSelected && !_selectedCorrect!) {
                            borderColor = AppTheme.error;
                            bgColor = AppTheme.error.withValues(alpha: 0.15);
                          }
                        }
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: _selectedCorrect == null
                                  ? () => _answer(isCorrect, option)
                                  : null,
                              borderRadius: BorderRadius.circular(16),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: bgColor ??
                                      AppTheme.surface.withValues(alpha: 0.6),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: borderColor ??
                                        AppTheme.primary.withValues(alpha: 0.2),
                                    width: 1.5,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: AppTheme.primary.withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Center(
                                        child: Text(
                                          String.fromCharCode(0x41 + i),
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            color: AppTheme.primary,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Text(
                                        option,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(color: Colors.white),
                                      ),
                                    ),
                                    if (_selectedCorrect != null && isCorrect)
                                      Icon(
                                        Icons.check_circle_rounded,
                                        color: AppTheme.success,
                                        size: 24,
                                      ),
                                    if (wasSelected && !_selectedCorrect!)
                                      Icon(
                                        Icons.cancel_rounded,
                                        color: AppTheme.error,
                                        size: 24,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                            .animate()
                            .fadeIn(
                              delay: Duration(milliseconds: 80 * (i + 1)),
                              duration: 350.ms,
                            )
                            .slideX(
                              begin: 0.03,
                              end: 0,
                              delay: Duration(milliseconds: 80 * (i + 1)),
                              duration: 350.ms,
                              curve: Curves.easeOut,
                            );
                      }),
                    ],
                  ),
                ),
              ),
              if (_selectedCorrect != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _next,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: AppTheme.surface,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text(
                        _currentIndex < total - 1 ? 'Next question' : 'See results',
                      ),
                    ),
                  ),
                )
                    .animate()
                    .fadeIn(duration: 250.ms)
                    .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),
            ],
          ),
        ),
      ),
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Exit quiz?'),
        content: const Text(
          'Your progress will be lost. Are you sure you want to leave?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Exit'),
          ),
        ],
      ),
    );
  }
}

class _ScoreChip extends StatelessWidget {
  final IconData icon;
  final int count;
  final Color color;

  const _ScoreChip({
    required this.icon,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 6),
          Text(
            '$count',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: color,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
