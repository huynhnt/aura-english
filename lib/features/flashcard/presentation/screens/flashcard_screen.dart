import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:aura_english/core/constants/app_colors.dart';
import 'package:aura_english/core/util/animations.dart';
import 'package:aura_english/features/flashcard/data/models/flashcard_model.dart';
import 'package:aura_english/features/flashcard/presentation/widgets/flashcard_widget.dart';
import 'package:aura_english/features/flashcard/presentation/providers/audio_service.dart';
import 'package:aura_english/features/flashcard/presentation/providers/notification_service.dart';

final audioServiceProvider = Provider((ref) => AudioService());
final notificationServiceProvider = Provider((ref) => NotificationService());

class FlashcardScreen extends ConsumerStatefulWidget {
  const FlashcardScreen({super.key});

  @override
  ConsumerState<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends ConsumerState<FlashcardScreen> {
  int _currentIndex = 0;
  bool _isNotificationInitialized = false;

  @override
  void initState() {
    super.initState();
    _initNotifications();
  }

  Future<void> _initNotifications() async {
    await ref.read(notificationServiceProvider).init();
    setState(() {
      _isNotificationInitialized = true;
    });
  }

  void _nextCard() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % mockFlashcards.length;
    });
  }

  void _playAudio() {
    final card = mockFlashcards[_currentIndex];
    if (card.audioUrl != null) {
      ref.read(audioServiceProvider).playFromUrl(card.audioUrl!);
    }
  }

  void _scheduleTestReminder() {
    if (!_isNotificationInitialized) return;
    
    final card = mockFlashcards[_currentIndex];
    ref.read(notificationServiceProvider).showInstantNotification(
      id: 0,
      title: 'Time to learn: ${card.vocabulary}',
      body: 'Tap to see the definition and hear the pronunciation!',
    );
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Test notification sent!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentCard = mockFlashcards[_currentIndex];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0.5, -0.5),
            radius: 1.5,
            colors: [
              AppColors.primary.withOpacity(0.05),
              AppColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              FadeInSlide(
                child: Text(
                  'AURA ENGLISH',
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    letterSpacing: 4,
                  ),
                ),
              ),
              const Spacer(),
              FadeInSlide(
                delay: const Duration(milliseconds: 200),
                child: FlashcardWidget(
                  key: ValueKey(currentCard.id),
                  flashcard: currentCard,
                  onFlip: _playAudio,
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _ActionButton(
                      icon: Icons.notifications_active_outlined,
                      onPressed: _scheduleTestReminder,
                      label: 'Remind',
                    ),
                    _ActionButton(
                      icon: Icons.volume_up_outlined,
                      onPressed: _playAudio,
                      label: 'Audio',
                    ),
                    _ActionButton(
                      icon: Icons.arrow_forward_ios,
                      onPressed: _nextCard,
                      label: 'Next',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final String label;

  const _ActionButton({
    required this.icon,
    required this.onPressed,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Icon(icon, color: AppColors.primary, size: 28),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 12,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
