import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../data/quiz_data.dart';
import '../theme/app_theme.dart';
import 'quiz_screen.dart';

class ResultScreen extends StatelessWidget {
  final QuizDeck deck;
  final int correct;
  final int incorrect;
  final int total;

  const ResultScreen({
    super.key,
    required this.deck,
    required this.correct,
    required this.incorrect,
    required this.total,
  });

  double get _percentage => total > 0 ? (correct / total) * 100 : 0;

  @override
  Widget build(BuildContext context) {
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
              const SizedBox(height: 32),
              Text(
                'Quiz complete!',
                style: Theme.of(context).textTheme.headlineMedium,
              )
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: -0.1, end: 0, curve: Curves.easeOut),
              const SizedBox(height: 8),
              Text(
                deck.title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.primary,
                    ),
              )
                  .animate()
                  .fadeIn(delay: 100.ms, duration: 400.ms),
              const SizedBox(height: 40),
              SizedBox(
                width: 160,
                height: 160,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 160,
                      height: 160,
                      child: CircularProgressIndicator(
                        value: _percentage / 100,
                        strokeWidth: 8,
                        backgroundColor: AppTheme.surface,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _percentage >= 70 ? AppTheme.success : AppTheme.primary,
                        ),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${_percentage.toStringAsFixed(0)}%',
                          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                fontSize: 36,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
                  .animate()
                  .scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1, 1),
                    delay: 200.ms,
                    duration: 600.ms,
                    curve: Curves.elasticOut,
                  )
                  .fadeIn(delay: 200.ms, duration: 400.ms),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ResultChip(
                    icon: Icons.check_circle_rounded,
                    label: 'Correct',
                    value: correct,
                    color: AppTheme.success,
                  )
                      .animate()
                      .fadeIn(delay: 400.ms, duration: 350.ms)
                      .slideX(begin: -0.2, end: 0, delay: 400.ms, duration: 350.ms, curve: Curves.easeOut),
                  const SizedBox(width: 20),
                  _ResultChip(
                    icon: Icons.cancel_rounded,
                    label: 'Incorrect',
                    value: incorrect,
                    color: AppTheme.error,
                  )
                      .animate()
                      .fadeIn(delay: 500.ms, duration: 350.ms)
                      .slideX(begin: 0.2, end: 0, delay: 500.ms, duration: 350.ms, curve: Curves.easeOut),
                ],
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.of(context).popUntil((route) => route.isFirst);
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.primary,
                          foregroundColor: AppTheme.surface,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Text('Back to decks'),
                      ),
                    )
                        .animate()
                        .fadeIn(delay: 600.ms, duration: 350.ms)
                        .slideY(begin: 0.2, end: 0, delay: 600.ms, duration: 350.ms, curve: Curves.easeOut),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).popUntil((route) => route.isFirst);
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => QuizScreen(deck: deck),
                          ),
                        );
                      },
                      child: const Text('Try again'),
                    )
                        .animate()
                        .fadeIn(delay: 700.ms, duration: 350.ms),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final Color color;

  const _ResultChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Column(
        children: [
          Icon(icon, size: 32, color: color),
          const SizedBox(height: 8),
          Text(
            '$value',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w800,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: color.withValues(alpha: 0.9),
                ),
          ),
        ],
      ),
    );
  }
}
