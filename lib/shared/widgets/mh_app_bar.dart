import 'package:flutter/material.dart';

class MHAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;

  const MHAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      actions: actions,
      leading: leading,
      elevation: 0,
      scrolledUnderElevation: 1, // Standard M3 scrolled elevation
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(64.0); // AppConstants.defaultAppBarHeight
}
