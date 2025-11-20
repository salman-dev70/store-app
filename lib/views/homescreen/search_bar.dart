import 'package:flutter/material.dart';

class SearchBarPersistentHeader extends SliverPersistentHeaderDelegate {
  final Widget searchBarWidget;
  SearchBarPersistentHeader({required this.searchBarWidget});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color:
          Theme.of(
            context,
          ).scaffoldBackgroundColor, // Background color for smooth transition
      child: searchBarWidget,
    );
  }

  @override
  double get maxExtent => 86.0; // Search bar ki max height (Padding + TextField height)

  @override
  double get minExtent => 86.0; // Search bar ki min height (same as max for fixed height when visible)

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}
