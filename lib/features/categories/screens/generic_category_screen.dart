import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import '../../../core/theme/app_constants.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/mh_app_bar.dart';
import '../../../shared/widgets/mh_badge.dart';
import '../../../shared/widgets/mh_card.dart';
import '../../../shared/widgets/mh_drawer.dart';
import '../../../shared/widgets/mh_fab.dart';
import '../../../shared/widgets/mh_scaffold.dart';

enum CategoryScreenState { loading, empty, populated }

class GenericCategoryScreen extends StatelessWidget {
  final String categoryName;
  final String categoryDescription;
  final int itemCount;
  final IconData categoryIcon;
  final CategoryScreenState state;

  const GenericCategoryScreen({
    super.key,
    required this.categoryName,
    required this.categoryDescription,
    required this.itemCount,
    required this.categoryIcon,
    this.state = CategoryScreenState.populated,
  });

  @override
  Widget build(BuildContext context) {
    return MHScaffold(
      appBar: MHAppBar(
        title: categoryName,
      ),
      drawer: const MHDrawer(
        children: [
          DrawerHeader(child: Text('Memory Hub')),
          ListTile(
            leading: Icon(Icons.dashboard),
            title: Text('Dashboard'),
          ),
        ],
      ),
      floatingActionButton: MHFab(
        onPressed: () {},
        icon: Icons.add,
        tooltip: 'Add new $categoryName',
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            categoryName,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            categoryDescription,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            '$itemCount items',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: AppSpacing.xl),
          Expanded(
            child: _buildContent(context),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    switch (state) {
      case CategoryScreenState.loading:
        return const Center(
          child: CircularProgressIndicator(),
        );
      case CategoryScreenState.empty:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                categoryIcon,
                size: 64,
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'No items yet',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Tap the + button to add a new item.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        );
      case CategoryScreenState.populated:
        final isDesktop = ResponsiveLayout.isDesktop(context);
        final isTablet = ResponsiveLayout.isTablet(context);
        final crossAxisCount = isDesktop ? 3 : (isTablet ? 2 : 1);
        final rowCount = (itemCount / crossAxisCount).ceil();

        return ListView.separated(
          itemCount: rowCount,
          separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.md),
          itemBuilder: (context, rowIndex) {
            final startIndex = rowIndex * crossAxisCount;
            
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch, // Requires IntrinsicHeight in a ListView
                children: List.generate(crossAxisCount, (colIndex) {
                  final itemIndex = startIndex + colIndex;
                  
                  if (itemIndex >= itemCount) {
                    return const Expanded(child: SizedBox.shrink());
                  }
  
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: colIndex == 0 ? 0 : AppSpacing.md / 2,
                        right: colIndex == crossAxisCount - 1 ? 0 : AppSpacing.md / 2,
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minHeight: AppConstants.defaultCardHeight,
                        ),
                        child: _buildCard(context, itemIndex),
                      ),
                    ),
                  );
                }),
              ),
            );
          },
        );
    }
  }

  Widget _buildCard(BuildContext context, int index) {
    final theme = Theme.of(context);
    
    // Simulate some optional data based on index
    final isHighPriority = index % 3 == 0;
    final hasDueDate = index % 2 == 0;

    return MHCard(
      onTap: () {},
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            categoryIcon,
            size: AppConstants.iconSizeStandard,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Placeholder Item $index',
                  style: theme.textTheme.titleMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'This is a placeholder description for item $index that might span multiple lines depending on length.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    if (isHighPriority) ...[
                      MHBadge(
                        label: 'High',
                        backgroundColor: theme.colorScheme.errorContainer,
                        foregroundColor: theme.colorScheme.onErrorContainer,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                    if (hasDueDate)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: AppConstants.iconSizeSmall,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            'Tomorrow',
                            style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Icon(
            Icons.chevron_right,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
