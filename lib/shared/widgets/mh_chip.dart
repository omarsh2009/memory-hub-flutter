import 'package:flutter/material.dart';
import '../../core/theme/app_radius.dart';

class MHChip extends StatelessWidget {
  final String label;
  final VoidCallback? onSelected;
  final bool isSelected;
  final VoidCallback? onDeleted;
  final IconData? icon;

  const MHChip({
    super.key,
    required this.label,
    this.onSelected,
    this.isSelected = false,
    this.onDeleted,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    if (onSelected != null) {
      return FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (val) => onSelected!(),
        onDeleted: onDeleted,
        avatar: icon != null ? Icon(icon, size: 18) : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
      );
    }
    
    return ActionChip(
      label: Text(label),
      onPressed: () {},
      avatar: icon != null ? Icon(icon, size: 18) : null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
    );
  }
}
