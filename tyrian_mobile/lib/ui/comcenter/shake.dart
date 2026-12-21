import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Shakes [child] sideways each time [count] grows: the action was refused.
class Shake extends StatefulWidget {
  final int count;
  final Widget child;
  const Shake({super.key, required this.count, required this.child});

  @override
  State<Shake> createState() => _ShakeState();
}

class _ShakeState extends State<Shake> with SingleTickerProviderStateMixin {
  late final _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 280),
    value: 1,
  );

  @override
  void didUpdateWidget(Shake old) {
    super.didUpdateWidget(old);
    if (widget.count > old.count) _anim.forward(from: 0);
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _anim,
    child: widget.child,
    builder: (_, child) => Transform.translate(
      offset: Offset(
        math.sin(_anim.value * math.pi * 6) * 5 * (1 - _anim.value),
        0,
      ),
      child: child,
    ),
  );
}
