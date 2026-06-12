import 'package:flutter/material.dart';

class ResponsivePane extends StatelessWidget {
  final Widget child;
  const ResponsivePane({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 920),
        child: child,
      ),
    );
  }
}