import 'package:flutter/material.dart';
import '../../core/theme/app_radius.dart';

class MHFab extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String? tooltip;

  const MHFab({
    super.key,
    required this.onPressed,
    required this.icon,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      tooltip: tooltip,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      elevation: 3, // Level 3 elevation for standard FAB
      child: Icon(icon),
    );
  }
}
