import 'package:flutter/material.dart';
import '../../core/theme/app_constants.dart';

class MHDrawer extends StatelessWidget {
  final List<Widget> children;

  const MHDrawer({
    super.key,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationDrawer(
      children: children,
    );
  }
}
