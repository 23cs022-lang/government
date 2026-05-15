import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../config/theme.dart';
import '../../../services/schemes_repository.dart';
import '../../../services/local_bookmarks_service.dart';
import '../../../models/models.dart';

/// 📋 Scheme Listing Screen — Premium Government aesthetic
class SchemeListingScreen extends ConsumerStatefulWidget {
  final bool embedded;
  const SchemeListingScreen({Key? key, this.embedded = false}) : super(key: key);

  @override
  ConsumerState<SchemeListingScreen> createState() => _SchemeListingScreenState();
}

class _SchemeListingScreenState extends ConsumerState<SchemeListingScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = '';
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<GovernmentScheme> _getFilteredSchemes() {
    final repo = ref.read(schemesRepositoryProvider);
    List<GovernmentScheme> schemes;

    if (_searchQuery.isNotEmpty) {
      schemes = repo.searchSchemes(_searchQuery);
    } else if (_selectedCategory != 'All') {
      schemes = repo.getSchemesByCategory(_selectedCategory);
    } else {
      schemes = repo.getAllSchemes();
    }
    return schemes;
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['All', ...ref.read(schemesRepositoryProvider).getCategories()];
    final schemes = _getFilteredSchemes();
    final bookmarkedIds = ref.watch(bookmarkedIdsProvider);

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: widget.embedded
          ? null
          : AppBar(
              title: const Text('Government Schemes', style: TextStyle(fontWeight: FontWeight.bold)),
              backgroundColor: Colors.white,
              elevation: 1,
            ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          if (widget.embedded)
            SliverAppBar(
              pinned: true,
              automaticallyImplyLeading: false,
              elevation: 1,
              backgroundColor: Colors.white,
              title: const Text('Government Schemes', style: TextStyle(fontWeight: FontWeight.bold)),
            ),

          // Search Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [AppShadow.small],
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: 'Search schemes by name, category...',
                    prefixIcon: const Icon(Icons.search_rounded, color: AppColors.secondary),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, color: AppColors.mediumText),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                  ),
                ),
              ),
            ),
          ),

          // Category Filter Chips
          SliverToBoxAdapter(
            child: SizedBox(
              height: 48,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                itemCount: categories.length,
                itemBuilder: (context, i) {
                  final cat = categories[i];
                  final isSelected = _selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: FilterChip(
                      label: Text(
                        cat,
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.secondary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        ),
                      ),
                      backgroundColor: Colors.white,
                      selectedColor: AppColors.secondary,
                      checkmarkColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                        side: BorderSide(
                          color: isSelected ? AppColors.secondary : AppColors.border,
                        ),
                      ),
                      selected: isSelected,
                      onSelected: (_) => setState(() => _selectedCategory = cat),
                    ),
                  );
                },
              ),
            ),
          ),

          // Results count
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.lg, AppSpacing.xl, AppSpacing.sm),
              child: Text(
                '${schemes.length} scheme${schemes.length != 1 ? 's' : ''} found',
                style: const TextStyle(color: AppColors.mediumText, fontWeight: FontWeight.w600),
              ),
            ),
          ),

          // Scheme List
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.sm),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final scheme = schemes[index];
                  final isBookmarked = bookmarkedIds.contains(scheme.id);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: _SchemeListTile(
                      scheme: scheme,
                      isBookmarked: isBookmarked,
                      onTap: () => context.push('/scheme-detail/${scheme.id}'),
                      onBookmark: () async {
                        final svc = ref.read(bookmarksServiceProvider);
                        await svc.toggle(scheme.id);
                        ref.read(bookmarkedIdsProvider.notifier).state = List.from(svc.bookmarkedIds);
                      },
                    ),
                  );
                },
                childCount: schemes.length,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

class _SchemeListTile extends StatelessWidget {
  final GovernmentScheme scheme;
  final bool isBookmarked;
  final VoidCallback onTap;
  final VoidCallback onBookmark;

  const _SchemeListTile({
    required this.scheme,
    required this.isBookmarked,
    required this.onTap,
    required this.onBookmark,
  });

  Color get _catColor {
    const map = {
      'Education': AppColors.primary,
      'Agriculture': AppColors.accent,
      'Health': Color(0xFFE53935),
      'Employment': Color(0xFF8E24AA),
      'Startup': Color(0xFFFF6F00),
      'Housing': Color(0xFF00897B),
      'Women & Child': Color(0xFFD81B60),
      'Pension': Color(0xFF5D4037),
      'Energy': Color(0xFFFDD835),
      'Financial': Color(0xFF1565C0),
    };
    return map[scheme.category] ?? AppColors.secondary;
  }

  @override
  Widget build(BuildContext context) {
    final daysLeft = scheme.deadline != null ? scheme.deadline!.difference(DateTime.now()).inDays : null;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [AppShadow.small],
        border: Border.all(color: AppColors.border),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Row(
            children: [
              // Premium Color bar Indicator
              Container(
                width: 6,
                height: 100,
                decoration: BoxDecoration(
                  color: _catColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                ),
              ),
              // Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              scheme.name,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: _catColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              scheme.category,
                              style: TextStyle(fontSize: 10, color: _catColor, fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        scheme.description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.mediumText),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          if (daysLeft != null) ...[
                            Icon(Icons.schedule_rounded, size: 14, color: daysLeft <= 7 ? AppColors.error : AppColors.lightText),
                            const SizedBox(width: 4),
                            Text(
                              '$daysLeft days',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: daysLeft <= 7 ? AppColors.error : AppColors.lightText,
                              ),
                            ),
                            const SizedBox(width: 12),
                          ],
                          Expanded(
                            child: Row(
                              children: [
                                const Icon(Icons.account_balance_rounded, size: 14, color: AppColors.lightText),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    scheme.ministry,
                                    style: const TextStyle(fontSize: 11, color: AppColors.lightText),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              // Bookmark + arrow
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: Icon(
                        isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
                        color: isBookmarked ? AppColors.primary : AppColors.lightText,
                        size: 24,
                      ),
                      onPressed: onBookmark,
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.border),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
