import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QuoteCard extends StatelessWidget {
  final String quote;
  final String? topEmoji;
  final String? bottomNote;

  const QuoteCard({
    super.key,
    required this.quote,
    this.topEmoji,
    this.bottomNote,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        // Soft gradient glassy feel
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFFFFF),
            Color(0xFFFFF5F8),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26D81B60), // pinky shadow
            blurRadius: 24,
            spreadRadius: 1,
            offset: Offset(0, 14),
          ),
        ],
        border: Border.all(color: const Color(0xFFFFD3E0), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 22, 24, 18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (topEmoji != null)
              Text(topEmoji!, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            Text(
              quote,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 20,
                height: 1.45,
                color: theme.colorScheme.onSurface.withOpacity(0.85),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 14),
            if (bottomNote != null)
              Text(
                bottomNote!,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF8E2E4E),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
