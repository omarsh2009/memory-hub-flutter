import 'package:flutter/material.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';

class MHCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool isHighlight;

  const MHCard({
    super.key,
    required this.child,
    this.onTap,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    final cardColor = isHighlight 
        ? colorScheme.secondaryContainer 
        : colorScheme.surfaceContainerLow; // Level 1 elevation via color mapping (M3)

    return Card(
      elevation: 0, // Elevation is handled by color surface mapping in M3
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(isHighlight ? AppSpacing.xl : AppSpacing.md),
          child: child,
        ),
      ),
    );
  }
}
