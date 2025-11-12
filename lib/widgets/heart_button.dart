
import 'package:flutter/material.dart';

class HeartButton extends StatefulWidget {
  final double size;
  final bool emphasize;
  final VoidCallback? onTap;
  const HeartButton({super.key, required this.size, this.onTap, this.emphasize = false});

  @override
  State<HeartButton> createState() => _HeartButtonState();
}

class _HeartButtonState extends State<HeartButton> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _scale = Tween(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baseColor = widget.emphasize ? const Color(0xFFE91E63) : const Color(0xFFFF80AB);
    return ScaleTransition(
      scale: _scale,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: widget.onTap,
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                baseColor.withOpacity(0.95),
                baseColor.withOpacity(0.75),
              ],
            ),
            boxShadow: const [
              BoxShadow(blurRadius: 18, offset: Offset(0, 8), color: Color(0x33E91E63)),
            ],
          ),
          child: const Icon(Icons.favorite, color: Colors.white),
        ),
      ),
    );
  }
}
