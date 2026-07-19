import 'package:flutter/material.dart';

class MHIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final bool isFilled;

  const MHIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.isFilled = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isFilled) {
      return IconButton.filled(
        icon: Icon(icon),
        onPressed: onPressed,
        tooltip: tooltip,
      );
    }
    return IconButton(
      icon: Icon(icon),
      onPressed: onPressed,
      tooltip: tooltip,
    );
  }
}
