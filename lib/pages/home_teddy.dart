import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';
import '../widgets/heart_button.dart';

class HomeTeddyPage extends StatefulWidget {
  const HomeTeddyPage({super.key});
  @override
  State<HomeTeddyPage> createState() => _HomeTeddyPageState();
}

class _HomeTeddyPageState extends State<HomeTeddyPage>
    with TickerProviderStateMixin {
  late final AnimationController _bgController;
  late final ConfettiController _confetti;

  static const String kTeddyAssetPath = 'assets/images/teddy.png';

  // === Placement controls ===
  // Approx image aspect ratio (width / height) for teddy.png.
  // If your PNG crops differently, nudge this (e.g., 0.78 .. 0.85).
  static const double kImageAspectRatio = 0.80;

  // Fractional center of the glitter heart within the image (0..1 for both).
  // X=0.50 is centered horizontally; Y≈0.57 sits slightly below the geometric center.
  static const Offset kHeartCenter = Offset(0.53, 0.60);

  // Button size scales with image width, clamped to a comfy range.
  static const double kButtonSizeFactor = 0.18;
  static const double kButtonMin = 64.0;
  static const double kButtonMax = 96.0;

  @override
  void initState() {
    super.initState();
    _bgController =
        AnimationController(vsync: this, duration: const Duration(seconds: 12))
          ..repeat(reverse: true);
    _confetti = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _bgController.dispose();
    _confetti.dispose();
    super.dispose();
  }

  void _showLoveDialog() {
    _confetti.play();
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => Dialog(
        backgroundColor: const Color.fromARGB(255, 243, 159, 159),
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "I Really like you 💗",
                    style: GoogleFonts.poppins(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFE91E63),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Forever & always 💞",
                    style: GoogleFonts.poppins(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.favorite),
                    label: const Text("Awww,okaa Accept💗"),
                  ),
                ],
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                ignoring: true,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConfettiWidget(
                    confettiController: _confetti,
                    blastDirectionality: BlastDirectionality.explosive,
                    numberOfParticles: 30,
                    maxBlastForce: 20,
                    minBlastForce: 8,
                    emissionFrequency: 0.01,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(0, 168, 78, 78),
      body: Stack(
        children: [
          // Animated gradient background
          AnimatedBuilder(
            animation: _bgController,
            builder: (context, _) {
              final t = _bgController.value;
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color.lerp(const Color.fromARGB(255, 245, 134, 145),
                          const Color.fromARGB(255, 212, 72, 93), t)!,
                      Color.lerp(const Color.fromARGB(255, 247, 156, 188),
                          const Color.fromARGB(255, 243, 117, 155), 1 - t)!,
                    ],
                  ),
                ),
              );
            },
          ),

          // Teddy with precisely positioned heart button
          Center(
            child: LayoutBuilder(
              builder: (context, c) {
                final maxW = c.maxWidth;
                final imgW = maxW > 700 ? 480.0 : maxW * 0.82;
                final imgH = imgW / kImageAspectRatio; // H = W / (W/H)

                final double btnSize =
                    (imgW * kButtonSizeFactor).clamp(kButtonMin, kButtonMax);

                // Convert fractional heart center (0..1) to pixel offsets
                final double leftPx = imgW * kHeartCenter.dx - btnSize / 2;
                final double topPx  = imgH * kHeartCenter.dy - btnSize / 2;

                return SizedBox(
                  width: imgW,
                  height: imgH,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Image.asset(
                          kTeddyAssetPath,
                          width: imgW,
                          height: imgH,
                          fit: BoxFit.cover, // use the same box we measured for
                        ),
                      ),
                      Positioned(
                        left: leftPx,
                        top: topPx,
                        child: HeartButton(
                          size: btnSize,
                          emphasize: true,
                          onTap: _showLoveDialog,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
