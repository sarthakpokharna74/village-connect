import 'package:flutter/material.dart';
import '../../core/theme/app_sizes.dart';

/// Responsive Grid layout designed for displaying feature cards.
/// Dynamically updates cross-axis counts based on width bounds, maintaining readable card dimensions.
class ResponsiveFeatureGrid extends StatelessWidget {
  final List<Widget> children;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  final EdgeInsetsGeometry padding;

  const ResponsiveFeatureGrid({
    super.key,
    required this.children,
    this.physics,
    this.shrinkWrap = false,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSizes.space16),
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        
        // Calculate appropriate columns dynamically
        // Target card width is roughly 190-240dp
        int crossAxisCount = 2;
        double childAspectRatio = 1.15;

        if (width > 900) {
          crossAxisCount = 4;
          childAspectRatio = 1.42;
        } else if (width > 600) {
          crossAxisCount = 3;
          childAspectRatio = 1.35;
        } else if (width < 360) {
          crossAxisCount = 2;
          childAspectRatio = 0.95;
        }

        return GridView.builder(
          physics: physics,
          shrinkWrap: shrinkWrap,
          padding: padding,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: AppSizes.space12,
            mainAxisSpacing: AppSizes.space12,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: children.length,
          itemBuilder: (context, index) => children[index],
        );
      },
    );
  }
}
