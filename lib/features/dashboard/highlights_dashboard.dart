import 'package:flutter/material.dart';
import '../../core/responsive/responsive_layout.dart';
import '../../shared/widgets/mh_scaffold.dart';
import '../../shared/widgets/mh_app_bar.dart';
import '../../shared/widgets/mh_drawer.dart';
import '../../shared/widgets/mh_section.dart';
import '../../shared/widgets/mh_card.dart';
import '../../shared/widgets/mh_button.dart';
import '../../shared/widgets/mh_badge.dart';
import '../../core/theme/app_spacing.dart';

class HighlightsDashboard extends StatelessWidget {
  const HighlightsDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return MHScaffold(
      appBar: const MHAppBar(title: 'Highlights'),
      drawer: _buildDrawer(context),
      body: SingleChildScrollView(
        child: ResponsiveLayout(
          mobile: _buildContent(context, crossAxisCount: 1),
          tablet: _buildContent(context, crossAxisCount: 2),
          desktop: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1440),
              child: _buildContent(context, crossAxisCount: 3),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return MHDrawer(
      children: [
        DrawerHeader(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
          ),
          child: Text(
            'Memory Hub',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.dashboard),
          title: const Text('Highlights'),
          selected: true,
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.folder),
          title: const Text('Archives'),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.settings),
          title: const Text('Settings'),
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context, {required int crossAxisCount}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildWelcomeSection(context),
        _buildHighPrioritySection(context, crossAxisCount),
        _buildUpcomingSection(context, crossAxisCount),
        _buildRecentlyAddedSection(context, crossAxisCount),
      ],
    );
  }

  Widget _buildGrid(BuildContext context, int crossAxisCount, List<Widget> children) {
    return LayoutBuilder(builder: (context, constraints) {
      final double spacing = AppSpacing.md;
      final double width = (constraints.maxWidth - (crossAxisCount - 1) * spacing) / crossAxisCount;
      return Wrap(
        spacing: spacing,
        runSpacing: spacing,
        children: children.map((c) => SizedBox(width: width, child: c)).toList(),
      );
    });
  }

  Widget _buildWelcomeSection(BuildContext context) {
    return MHSection(
      child: MHCard(
        isHighlight: true,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Good Morning, User',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'You have 3 high priority items today.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            MHButton(
              label: 'View All',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHighPrioritySection(BuildContext context, int crossAxisCount) {
    return MHSection(
      title: 'High Priority',
      child: _buildGrid(
        context,
        crossAxisCount,
        [
          _buildItemCard(
            context,
            title: 'Q3 Financial Report',
            description: 'Due today by 5 PM. Needs final review.',
            badgeText: 'Urgent',
            icon: Icons.warning_amber_rounded,
          ),
          _buildItemCard(
            context,
            title: 'Team Sync Prep',
            description: 'Compile notes for the weekly engineering sync.',
            badgeText: 'Today',
            icon: Icons.group,
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingSection(BuildContext context, int crossAxisCount) {
    return MHSection(
      title: 'Upcoming',
      child: _buildGrid(
        context,
        crossAxisCount,
        [
          _buildItemCard(
            context,
            title: 'Doctor Appointment',
            description: 'Tomorrow at 10:00 AM.',
            badgeText: 'Tomorrow',
            icon: Icons.local_hospital,
          ),
          _buildItemCard(
            context,
            title: 'Project Alpha Deadline',
            description: 'Friday, 12:00 PM. Submit all deliverables.',
            badgeText: 'This Week',
            icon: Icons.assignment_turned_in,
          ),
          _buildItemCard(
            context,
            title: 'Car Maintenance',
            description: 'Saturday morning.',
            badgeText: 'This Weekend',
            icon: Icons.directions_car,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentlyAddedSection(BuildContext context, int crossAxisCount) {
    return MHSection(
      title: 'Recently Added',
      child: _buildGrid(
        context,
        crossAxisCount,
        [
          _buildItemCard(
            context,
            title: 'Meeting Notes: Design',
            description: 'Discussed the new Memory Hub layout.',
            badgeText: 'Note',
            icon: Icons.note,
          ),
          _buildItemCard(
            context,
            title: 'Grocery List',
            description: 'Milk, Eggs, Bread, and Coffee.',
            badgeText: 'List',
            icon: Icons.list,
          ),
        ],
      ),
    );
  }

  Widget _buildItemCard(
    BuildContext context, {
    required String title,
    required String description,
    required String badgeText,
    required IconData icon,
  }) {
    return MHCard(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20),
              MHBadge(label: badgeText),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            description,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
