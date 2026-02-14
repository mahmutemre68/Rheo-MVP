import 'package:flutter/material.dart';
import '../theme.dart';
import '../animations.dart';

/// Mascot mood states
enum MascotMood {
  greeting,      // Karşılama
  happy,         // Mutlu
  celebrating,   // Kutlama
  thinking,      // Düşünüyor
  encouraging,   // Cesaretlendirici
  sad,           // Üzgün
  sleeping,      // Uyuyor
  excited,       // Heyecanlı
}

/// Gets the mascot asset for a given mood
String getMascotAsset(MascotMood mood) {
  switch (mood) {
    case MascotMood.greeting:
      return 'assets/mascot_greeting.png';
    case MascotMood.happy:
      return 'assets/mascot_happy.png';
    case MascotMood.celebrating:
      return 'assets/mascot_celebrating.png';
    case MascotMood.thinking:
      return 'assets/mascot_thinking.png';
    case MascotMood.encouraging:
      return 'assets/mascot_encouraging.png';
    case MascotMood.sad:
      return 'assets/mascot_sad.png';
    case MascotMood.sleeping:
      return 'assets/mascot_greeting.png';
    case MascotMood.excited:
      return 'assets/mascot_celebrating.png';
  }
}

/// Gets the glow color for the mascot based on mood
Color _getMoodGlowColor(MascotMood mood) {
  switch (mood) {
    case MascotMood.greeting:
    case MascotMood.happy:
      return RheoColors.primary;
    case MascotMood.celebrating:
    case MascotMood.excited:
      return RheoColors.success;
    case MascotMood.thinking:
      return RheoColors.accent;
    case MascotMood.encouraging:
      return RheoColors.primary;
    case MascotMood.sad:
      return RheoColors.error;
    case MascotMood.sleeping:
      return RheoColors.textMuted;
  }
}

/// Mascot helper messages
class MascotHelper {
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 6) return 'Gece kuşu! 🌙 Geç saatte çalışıyorsun!';
    if (hour < 12) return 'Günaydın! ☀️ Bugün kod zamanı!';
    if (hour < 18) return 'İyi günler! 💪 Devam edelim!';
    return 'İyi akşamlar! 🌅 Biraz pratik yapalım mı?';
  }

  static MascotMood getGreetingMood() {
    final hour = DateTime.now().hour;
    if (hour < 6) return MascotMood.sleeping;
    if (hour < 12) return MascotMood.happy;
    if (hour < 18) return MascotMood.excited;
    return MascotMood.greeting;
  }

  static String getCorrectMessage() {
    final messages = [
      'Harika! 🎉 Kod ustası!',
      'Mükemmel! 💯 Tam isabet!',
      'Süper! ⚡ Çok hızlısın!',
      'Bravo! 🌟 Böyle devam!',
      'Muhteşem! 🔥 Durdurulamazsın!',
      'Tam on numara! 🎯 Çok iyi!',
    ];
    return messages[DateTime.now().millisecond % messages.length];
  }

  static String getWrongMessage() {
    final messages = [
      'Olsun, öğreniyoruz! 📚',
      'Yaklaştın! Bir daha dene 💪',
      'Hata yapmak öğrenmenin parçası! 🌱',
      'Endişelenme, bir sonrakini bulursun! 🎯',
      'Her hata seni güçlendirir! 💎',
    ];
    return messages[DateTime.now().millisecond % messages.length];
  }

  static String getResultComment(int accuracy) {
    if (accuracy >= 90) return 'İnanılmaz! 🏆 Kod dehası!';
    if (accuracy >= 70) return 'Çok güzel! 🌟 Harika gidiyorsun!';
    if (accuracy >= 50) return 'Fena değil! 💪 Pratik yap, gelişeceksin!';
    return 'Merak etme! 📖 Her yeni gün yeni fırsat!';
  }

  static String getDailyGoalMessage(int progress, int goal) {
    if (progress >= goal) return 'Hedef tamam! 🎊 Bugün çok çalıştın!';
    if (progress >= goal * 0.7) return 'Hedefe az kaldı! Son hamle!';
    if (progress > 0) return 'İyi gidiyorsun! Devam et!';
    return 'Hadi başlayalım! Bugünün hedefi $goal soru!';
  }

  static String getStreakMessage(int streak) {
    if (streak >= 7) return 'Muhteşem! $streak gün seri! 🔥';
    if (streak >= 3) return '$streak gün seri! Devam! 💪';
    if (streak > 0) return 'Seri başladı! $streak gün! 🌱';
    return 'Bugün seri başlat! 🚀';
  }

  static String getBugHuntCorrect() {
    final msgs = [
      '🐞 Bug bulundu! Tebrikler!',
      '🎯 Doğru satır! Harika göz!',
      '🔍 Profesyonel bug avcısı!',
    ];
    return msgs[DateTime.now().millisecond % msgs.length];
  }

  static String getBugHuntWrong() {
    final msgs = [
      '🐞 Bu satır değilmiş, tekrar bak!',
      '🔍 Daha dikkatli incele!',
      '💡 İpucu: Değişken isimlerine dikkat!',
    ];
    return msgs[DateTime.now().millisecond % msgs.length];
  }

  static String getTimeUpMessage() {
    final msgs = [
      '⏰ Süre doldu! Daha hızlı ol!',
      '⌛ Zaman bitti! Bir dahakine!',
      '🏃 Hız çalışmaya devam!',
    ];
    return msgs[DateTime.now().millisecond % msgs.length];
  }

  static String getTimeAttackEncourage() {
    final msgs = [
      '⚡ Hızlı düşün, hızlı cevapla!',
      '🏎️ Yarışta gidiyorsun!',
      '⏳ Zamana karşı yarış!',
    ];
    return msgs[DateTime.now().millisecond % msgs.length];
  }

  static String getRankComment(int elo) {
    if (elo >= 2000) return 'Efsane seviyesindesin! 💎';
    if (elo >= 1500) return 'Harika gidiyorsun, usta! 🏆';
    if (elo >= 1200) return 'Gelişimin muhteşem! 🌟';
    if (elo >= 1000) return 'İyi yoldasın! Devam et! 💪';
    return 'Yeni maceralara hazır mısın? 🚀';
  }

  static String getDailyGoalComplete() {
    final msgs = [
      '🎊 Bugünkü hedefini tamamladın! Süpersin!',
      '🏆 Günlük görev tamam! Bravo!',
      '✅ Hedef tamamlandı! Harika iş!',
    ];
    return msgs[DateTime.now().millisecond % msgs.length];
  }

  static String getStreakWarning() {
    final msgs = [
      '🔥 Seriyi kaybetme! Bugün bir oyun oyna!',
      '⚡ Serin devam etsin! Hadi başla!',
      '🦦 Seni bekliyorum! Bugün pratik yapalım!',
    ];
    return msgs[DateTime.now().millisecond % msgs.length];
  }

  static String getWaitingMessage() {
    final msgs = [
      '🤔 Soru hazırlıyorum...',
      '⏳ Düşünüyorum...',
      '🧠 AI sorusu geliyor...',
      '🦦 Bir saniye, harika bir soru buluyorum!',
    ];
    return msgs[DateTime.now().millisecond % msgs.length];
  }
}

/// Basic mascot widget (static or simple animated)
class MascotWidget extends StatelessWidget {
  final MascotMood mood;
  final String? message;
  final double size;
  final bool animate;
  final Color? bubbleColor;

  const MascotWidget({
    super.key,
    required this.mood,
    this.message,
    this.size = 80,
    this.animate = false,
    this.bubbleColor,
  });

  @override
  Widget build(BuildContext context) {
    final assetPath = getMascotAsset(mood);

    Widget mascotImage = Image.asset(
      assetPath,
      height: size,
      errorBuilder: (_, __, ___) => Text('🦦', style: TextStyle(fontSize: size * 0.5)),
    );

    if (animate) {
      mascotImage = PulseAnimation(
        minScale: 0.95,
        maxScale: 1.05,
        child: mascotImage,
      );
    }

    if (message == null) return mascotImage;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        mascotImage,
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: (bubbleColor ?? RheoColors.primary).withAlpha(25),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: (bubbleColor ?? RheoColors.primary).withAlpha(60),
            ),
          ),
          child: Text(
            message!,
            style: TextStyle(
              color: bubbleColor ?? RheoColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

/// 🦦 AnimatedMascotWidget – Premium animated mascot with mood-specific animations
/// This is the upgraded version for hero placements and key UI moments
class AnimatedMascotWidget extends StatelessWidget {
  final MascotMood mood;
  final String? message;
  final double size;
  final bool showGlow;
  final Color? glowColor;

  const AnimatedMascotWidget({
    super.key,
    required this.mood,
    this.message,
    this.size = 100,
    this.showGlow = true,
    this.glowColor,
  });

  @override
  Widget build(BuildContext context) {
    final assetPath = getMascotAsset(mood);
    final glow = glowColor ?? _getMoodGlowColor(mood);

    Widget mascotImage = Image.asset(
      assetPath,
      height: size,
      errorBuilder: (_, __, ___) => Text('🦦', style: TextStyle(fontSize: size * 0.5)),
    );

    // Apply mood-specific animation
    mascotImage = _wrapWithMoodAnimation(mascotImage);

    // Apply glow aura
    if (showGlow) {
      mascotImage = GlowPulse(
        color: glow,
        maxSpread: size * 0.2,
        child: mascotImage,
      );
    }

    if (message == null) return mascotImage;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        mascotImage,
        const SizedBox(height: 10),
        // Premium speech bubble
        BounceInAnimation(
          delay: const Duration(milliseconds: 300),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  glow.withAlpha(25),
                  glow.withAlpha(15),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: glow.withAlpha(70)),
              boxShadow: [
                BoxShadow(
                  color: glow.withAlpha(20),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Text(
              message!,
              style: TextStyle(
                color: glow,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  Widget _wrapWithMoodAnimation(Widget child) {
    switch (mood) {
      case MascotMood.greeting:
      case MascotMood.encouraging:
        return WiggleAnimation(
          maxAngle: 0.06,
          duration: const Duration(milliseconds: 1000),
          child: FloatingAnimation(
            amplitude: 5,
            duration: const Duration(milliseconds: 3000),
            child: child,
          ),
        );
      case MascotMood.happy:
      case MascotMood.excited:
        return FloatingAnimation(
          amplitude: 6,
          duration: const Duration(milliseconds: 2000),
          child: child,
        );
      case MascotMood.celebrating:
        return BounceInAnimation(
          child: WiggleAnimation(
            maxAngle: 0.1,
            duration: const Duration(milliseconds: 600),
            child: child,
          ),
        );
      case MascotMood.thinking:
        return FloatingAnimation(
          amplitude: 3,
          duration: const Duration(milliseconds: 4000),
          child: child,
        );
      case MascotMood.sad:
        return PulseAnimation(
          minScale: 0.97,
          maxScale: 1.0,
          duration: const Duration(milliseconds: 2000),
          child: child,
        );
      case MascotMood.sleeping:
        return FloatingAnimation(
          amplitude: 2,
          duration: const Duration(milliseconds: 5000),
          child: child,
        );
    }
  }
}

/// Mascot greeting card (used on home screen)
class MascotGreetingCard extends StatelessWidget {
  const MascotGreetingCard({super.key});

  @override
  Widget build(BuildContext context) {
    final greeting = MascotHelper.getGreeting();
    final mood = MascotHelper.getGreetingMood();

    return GlassCard(
      tealTint: true,
      borderColor: RheoColors.primary.withAlpha(40),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          AnimatedMascotWidget(
            mood: mood,
            size: 70,
            showGlow: true,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [RheoColors.primary, RheoColors.accent],
                  ).createShader(bounds),
                  child: const Text(
                    'Merhaba! 🦦',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  greeting,
                  style: TextStyle(
                    color: RheoColors.textSecondary,
                    fontSize: 13,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Mascot result card (shown after quiz / game)
class MascotResultCard extends StatelessWidget {
  final int accuracy;
  
  const MascotResultCard({super.key, required this.accuracy});

  @override
  Widget build(BuildContext context) {
    final mood = accuracy >= 70
        ? MascotMood.celebrating
        : (accuracy >= 40 ? MascotMood.encouraging : MascotMood.sad);
    final comment = MascotHelper.getResultComment(accuracy);

    return AnimatedMascotWidget(
      mood: mood,
      message: comment,
      size: 65,
      showGlow: true,
    );
  }
}
