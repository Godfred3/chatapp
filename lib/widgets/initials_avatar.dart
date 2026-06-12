import 'package:flutter/material.dart';

class InitialsAvatar extends StatelessWidget {
  final String text;        // initials
  final bool isGroup;
  final double radius;

  const InitialsAvatar({
    super.key,
    required this.text,
    this.isGroup = false,
    this.radius = 24,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: radius,
      backgroundColor:
          isGroup ? colors.tertiaryContainer : colors.secondaryContainer,
      child: isGroup
          ? Icon(Icons.groups_rounded,
              color: colors.onTertiaryContainer, size: radius)
          : Text(
              text,
              style: TextStyle(
                color: colors.onSecondaryContainer,
                fontWeight: FontWeight.w800,
                fontSize: radius * 0.8,
              ),
            ),
    );
  }
}