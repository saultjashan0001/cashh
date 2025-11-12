import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/quote_card.dart';

enum LoveLang { english, punjabi }

class ThoughtsPage extends StatefulWidget {
  const ThoughtsPage({super.key});

  @override
  State<ThoughtsPage> createState() => _ThoughtsPageState();
}

class _ThoughtsPageState extends State<ThoughtsPage>
    with SingleTickerProviderStateMixin {
  // If you already store quotes in widgets/data.dart, swap these lists with your data.
  static const List<String> _english = [
    "You're the first person I want to tell everything to. That's how I know it's love.",
    "In your smile I see something more beautiful than stars.",
    "You feel like home. Not a place, a feeling.",
    "Every time I see you, my heart whispers, 'That’s the one.'",
    "Love isn’t about how many days you’ve been together. It’s about how much you love each other every day.",
    "You’re my favorite kind of feeling — calm, warm, and endless.",
    "I fell in love with your soul before I even saw your face.",
    "You make my heart skip beats like a song it never wants to end.",
    "Being with you feels like poetry written by the universe.",
    "No matter how the day goes, your name makes it better.",
    "You’re my today and all of my tomorrows.",
    "If kisses were stars, I’d give you the entire galaxy.",
    "Your eyes hold stories I never want to stop reading.",
    "When I hold your hand, I feel like I’m holding my entire world.",
    "You’re not just my love; you’re my peace after chaos.",
    "The way you look at me makes everything else fade away."
  ];

  static const List<String> _punjabi = [
    "ਤੈਨੂੰ ਵੇਖ ਕੇ ਦਿਲ ਖੁਸ਼ ਹੁੰਦਾ, ਤੇਰੇ ਬਿਨਾ ਸਭ ਸੁੰਨਾ ਲੱਗਦਾ।",
    "ਤੇਰੀ ਹਾਸੀ ‘ਚ ਅਸਮਾਨਾਂ ਤੋਂ ਵੀ ਵੱਧ ਰੌਸ਼ਨੀ ਹੈ।",
    "ਤੂੰ ਥਾਂ ਨਹੀਂ, ਇੱਕ ਅਹਿਸਾਸ ਹੈ—ਮੇਰਾ ਘਰ।",
    "ਤੇਰੇ ਨਾਲ ਬੈਠ ਕੇ ਸਮਾਂ ਵੀ ਰੁਕ ਜਾਂਦਾ ਹੈ।",
    "ਤੇਰੇ ਬਿਨਾ ਦਿਨ ਨਹੀਂ ਲੱਗਦੇ, ਰਾਤਾਂ ਸੁੱਤੀਆਂ ਨਹੀਂ ਜਾਂਦੀਆਂ।",
    "ਤੂੰ ਮਿਲੀ ਜਿਵੇਂ ਦੁਆ ਸੁਣੀ ਹੋਵੇ ਰੱਬ ਨੇ।",
    "ਤੇਰੀ ਆਵਾਜ਼ ਮੇਰੇ ਦਿਨ ਦੀ ਸਭ ਤੋਂ ਸੁਹਣੀ ਧੁਨ ਹੈ।",
    "ਤੂੰ ਮੇਰੀ ਜ਼ਿੰਦਗੀ ਦਾ ਸਭ ਤੋਂ ਸੁਹਣਾ ਹਿੱਸਾ ਹੈ।",
    "ਤੇਰੇ ਬਿਨਾ ਸਭ ਕੁਝ ਅਧੂਰਾ ਜਿਹਾ ਲੱਗਦਾ ਹੈ।",
    "ਤੇਰੀ ਮੁਸਕਾਨ ਮੇਰੀ ਕਮਜ਼ੋਰੀ ਵੀ ਹੈ ਤੇ ਤਾਕਤ ਵੀ।",
    "ਜਦ ਤੂੰ ਨੇੜੇ ਹੁੰਦੀ ਏ, ਸਾਰੀ ਦੁਨੀਆ ਭੁੱਲ ਜਾਂਦਾ ਹਾਂ।",
    "ਤੇਰੇ ਨਾਲ ਹਰ ਪਲ ਇਸ਼ਕ ਵਧਦਾ ਜਾਂਦਾ ਏ।",
    "ਤੂੰ ਮੇਰੇ ਦਿਲ ਦੀ ਧੜਕਨ ਨਹੀਂ, ਉਸ ਦਾ ਕਾਰਨ ਏ।",
    "ਰੱਬ ਨੇ ਤੈਨੂੰ ਬਣਾਇਆ ਜਦ ਖੁਸ਼ ਹੋਇਆ ਹੋਵੇਗਾ।",
    "ਤੇਰੇ ਬਿਨਾ ਨਾ ਗੀਤ ਪੂਰੇ, ਨਾ ਕਹਾਣੀਆਂ।",
    "ਤੂੰ ਮੇਰੇ ਖ਼ਿਆਲਾਂ ਵਿੱਚ ਨਹੀਂ, ਮੇਰੇ ਸਾਹਾਂ ਵਿੱਚ ਰਹਿੰਦੀ ਏ।"
  ];


  LoveLang _lang = LoveLang.english;
  late final PageController _page;
  int _index = 0;

  // Subtle animated background
  late final AnimationController _bg;
  late final Animation<double> _bgAnim;

  Timer? _auto;

  List<String> get _quotes => _lang == LoveLang.english ? _english : _punjabi;

  @override
  void initState() {
    super.initState();
    _page = PageController(viewportFraction: 0.88);
    _bg = AnimationController(vsync: this, duration: const Duration(seconds: 12))
      ..repeat(reverse: true);
    _bgAnim = CurvedAnimation(parent: _bg, curve: Curves.easeInOut);
    _startAutoRotate();
  }

  @override
  void dispose() {
    _auto?.cancel();
    _page.dispose();
    _bg.dispose();
    super.dispose();
  }

  void _startAutoRotate() {
    _auto?.cancel();
    _auto = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || _quotes.isEmpty) return;
      final next = (_index + 1) % _quotes.length;
      _animateTo(next);
    });
  }

  void _animateTo(int next) {
    _page.animateToPage(
      next,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    setState(() => _index = next);
  }

  void _copyCurrentQuote() {
    if (_quotes.isEmpty) return;
    Clipboard.setData(ClipboardData(text: _quotes[_index]));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Copied to clipboard 💌'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isPunjabi = _lang == LoveLang.punjabi;

    return Stack(
      children: [
        // Soft animated background with floating tint
        AnimatedBuilder(
          animation: _bgAnim,
          builder: (context, _) {
            final t = _bgAnim.value;
            return Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.lerp(const Color(0xFFFFF1F3), const Color(0xFFFFE7EE), t)!,
                    Color.lerp(const Color(0xFFFFEDF1), const Color(0xFFFDE7F0), 1 - t)!,
                  ],
                ),
              ),
            );
          },
        ),

        // Light floating hearts as decoration  (parent NOT const; child IS const)
        const IgnorePointer(
          child: _FloatingHeartsOverlay(opacity: 0.15),
        ),

        // Content
        SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 8),
              Text(
                'DIL DII GALLL',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.onSurface.withOpacity(0.9),
                ),
              ),
              const SizedBox(height: 12),

              // Language chips
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _LangChip(
                    label: 'English',
                    selected: !isPunjabi,
                    onTap: () {
                      setState(() {
                        _lang = LoveLang.english;
                        _index = 0;
                      });
                      _startAutoRotate();
                    },
                  ),
                  const SizedBox(width: 10),
                  _LangChip(
                    label: 'Punjabi',
                    selected: isPunjabi,
                    onTap: () {
                      setState(() {
                        _lang = LoveLang.punjabi;
                        _index = 0;
                      });
                      _startAutoRotate();
                    },
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Carousel
              Expanded(
                child: PageView.builder(
                  controller: _page,
                  onPageChanged: (i) => setState(() => _index = i),
                  itemCount: _quotes.length,
                  itemBuilder: (context, i) {
                    final active = i == _index;
                    return AnimatedScale(
                      scale: active ? 1.0 : 0.96,
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeOut,
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: active ? 1 : 0.75,
                        child: QuoteCard(
                          quote: _quotes[i],
                          topEmoji: isPunjabi ? '💖' : '💘',
                          bottomNote: isPunjabi ? 'ਪਿਆਰ ਨਾਲ' : 'With love',
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Actions row
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _RoundIconButton(
                      icon: Icons.chevron_left,
                      onTap: () =>
                          _animateTo((_index - 1 + _quotes.length) % _quotes.length),
                    ),
                    _PillButton(
                      icon: Icons.copy_rounded,
                      label: 'Copy',
                      onTap: _copyCurrentQuote,
                    ),
                    _RoundIconButton(
                      icon: Icons.chevron_right,
                      onTap: () => _animateTo((_index + 1) % _quotes.length),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LangChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _LangChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = selected ? const Color(0xFFFFD8E4) : Colors.white;
    final fg =
        selected ? const Color(0xFF8E2E4E) : theme.colorScheme.onSurface.withOpacity(0.7);

    return Material(
      color: bg,
      shape: const StadiumBorder(),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Container(
          decoration: const ShapeDecoration(
            shape: StadiumBorder(
              side: BorderSide(color: Colors.black12, width: 1),
            ),
          ),
          child: Container(
            decoration: ShapeDecoration(
              shape: StadiumBorder(
                side: BorderSide(
                  color: selected ? const Color(0xFFDC6A8D) : Colors.transparent,
                  width: selected ? 1.5 : 0,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  if (selected)
                    const Icon(Icons.check, size: 16, color: Color(0xFF8E2E4E)),
                  if (selected) const SizedBox(width: 6),
                  Text(
                    label,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      color: fg,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _RoundIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color.fromARGB(255, 233, 119, 147),
      shape: const CircleBorder(),
      elevation: 2,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: const Color.fromARGB(255, 245, 106, 138)),
        ),
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _PillButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF8E2E4E),
      shape: const StadiumBorder(),
      elevation: 3,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Row(
            children: [
              Icon(icon, color: const Color.fromARGB(255, 243, 154, 154), size: 18),
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.poppins(
                  color: const Color.fromARGB(255, 221, 123, 123),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Decorative floating hearts in the background
class _FloatingHeartsOverlay extends StatelessWidget {
  final double opacity;
  const _FloatingHeartsOverlay({this.opacity = 0.2});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: List.generate(6, (i) {
          final double top = 80.0 + i * 70.0;                // <- make double
          final double left = (i.isEven ? 40.0 : 0.0) + i * 50.0; // <- make double
          return Positioned(
            top: top,
            left: left,
            child: Icon(
              Icons.favorite,
              size: 26.0 + i * 2.0,                          // <- make double
              color: const Color.fromARGB(255, 238, 127, 155).withOpacity(opacity),
            ),
          );
        }),
      ),
    );
  }
}
