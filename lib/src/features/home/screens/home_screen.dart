import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../config/theme.dart';
import '../../../services/auth_service.dart';
import '../../../services/schemes_repository.dart';
import '../../../services/local_bookmarks_service.dart';
import '../../../data/local_schemes_data.dart';
import '../../../models/models.dart';
import '../../schemes/screens/scheme_listing_screen.dart';
import '../../eligibility/screens/eligibility_checker_screen.dart';
import '../../notifications/screens/notifications_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../../services/location_service.dart';

/// 🏠 Home Screen - Premium Government Dashboard
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with TickerProviderStateMixin {
  int _selectedIndex = 0;

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHomeTab(),
          const SchemeListingScreen(embedded: true),
          const EligibilityCheckerScreen(),
          const NotificationsScreen(embedded: true),
          const ProfileScreen(embedded: true),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        backgroundColor: Colors.white,
        elevation: 16,
        shadowColor: AppColors.secondary.withOpacity(0.2),
        indicatorColor: AppColors.primary.withOpacity(0.15),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: AppColors.primary),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description_rounded, color: AppColors.primary),
            label: 'Schemes',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline),
            selectedIcon: Icon(Icons.check_circle_rounded, color: AppColors.primary),
            label: 'Check',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_outlined),
            selectedIcon: Icon(Icons.notifications_rounded, color: AppColors.primary),
            label: 'Alerts',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded, color: AppColors.primary),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () => context.push('/chatbot'),
              backgroundColor: AppColors.secondary,
              elevation: 8,
              icon: const Icon(Icons.smart_toy_rounded, color: Colors.white),
              label: const Text('GovAI', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
            )
          : null,
    );
  }

  Widget _buildHomeTab() {
    final user = ref.watch(currentUserProvider);
    final repo = ref.read(schemesRepositoryProvider);
    final recommended = repo.getRecommendedSchemes();
    final deadlines = repo.getSchemesWithDeadlines();
    final categories = LocalSchemesData.categoryIcons;
    final locationState = ref.watch(locationServiceProvider);

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // ━━━ Advanced Gradient App Bar ━━━
        SliverAppBar(
          expandedHeight: 160,
          pinned: true,
          automaticallyImplyLeading: false,
          elevation: 0,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.saffronGradient,
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -50,
                    top: -50,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const CircleAvatar(
                                  radius: 20,
                                  backgroundColor: AppColors.secondary,
                                  child: Icon(Icons.person, color: Colors.white),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${_getGreeting()},',
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white.withOpacity(0.9)),
                                    ),
                                    Text(
                                      '${user?.firstName ?? "Citizen"}',
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w800,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              // Mic
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: IconButton(
                                  icon: const Icon(Icons.mic_rounded, color: Colors.white),
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('🎤 Voice search coming soon!')),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.lg),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // ━━━ Quick Actions Grid ━━━
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.xl, AppSpacing.xl, AppSpacing.sm),
            child: Row(
              children: [
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.search_rounded,
                    title: 'Search',
                    color: AppColors.primary,
                    onTap: () => setState(() => _selectedIndex = 1),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.check_circle_outline_rounded,
                    title: 'Eligibility',
                    color: AppColors.secondary,
                    onTap: () => setState(() => _selectedIndex = 2),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.track_changes_rounded,
                    title: 'Tracker',
                    color: AppColors.accent,
                    onTap: () => context.push('/tracker'),
                  ),
                ),
              ],
            ),
          ),
        ),

        // ━━━ Deadline Alert Banner ━━━
        if (deadlines.isNotEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.sm),
              child: _DeadlineBanner(scheme: deadlines.first),
            ),
          ),

        // ━━━ Browse by Category ━━━
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.xl, AppSpacing.xl, AppSpacing.md),
            child: Text('Browse Categories', style: Theme.of(context).textTheme.titleLarge),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              children: categories.entries.map((e) {
                return _CategoryChip(
                  emoji: e.value,
                  label: e.key,
                  onTap: () => setState(() => _selectedIndex = 1),
                );
              }).toList(),
            ),
          ),
        ),

        // ━━━ Schemes in Your State (Location Based) ━━━
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.xl, AppSpacing.xl, AppSpacing.sm),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Schemes in Your State', style: Theme.of(context).textTheme.titleLarge),
                if (locationState.stateName != null)
                  TextButton(
                    onPressed: () {},
                    child: Text(locationState.stateName!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
            child: _buildLocationSchemesSection(locationState, repo),
          ),
        ),

        // ━━━ Recommended For You ━━━
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.xl, AppSpacing.xl, AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recommended for You', style: Theme.of(context).textTheme.titleLarge),
                TextButton(
                  onPressed: () => setState(() => _selectedIndex = 1),
                  child: const Text('View All'),
                ),
              ],
            ),
          ),
        ),

        // ━━━ Scheme Cards ━━━
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final scheme = recommended[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.sm),
                child: _SchemeCard(
                  scheme: scheme,
                  onTap: () => context.push('/scheme-detail/${scheme.id}'),
                  onBookmark: () async {
                    final svc = ref.read(bookmarksServiceProvider);
                    await svc.toggle(scheme.id);
                    ref.read(bookmarkedIdsProvider.notifier).state = List.from(svc.bookmarkedIds);
                  },
                  isBookmarked: ref.watch(bookmarkedIdsProvider).contains(scheme.id),
                ),
              );
            },
            childCount: recommended.length,
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }

  Widget _buildLocationSchemesSection(LocationState locationState, SchemesRepository repo) {
    if (locationState.isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xl),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (locationState.stateName == null) {
      return Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            const Icon(Icons.location_on_rounded, color: AppColors.primary, size: 36),
            const SizedBox(height: AppSpacing.sm),
            const Text(
              'Discover schemes specific to your state',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.darkText),
            ),
            if (locationState.error != null) ...[
              const SizedBox(height: 4),
              Text(
                locationState.error!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: AppColors.error),
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            ElevatedButton.icon(
              onPressed: () {
                ref.read(locationServiceProvider.notifier).fetchUserLocation();
              },
              icon: const Icon(Icons.my_location_rounded),
              label: const Text('Enable Location'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      );
    }

    final stateSchemes = repo.getOnlyStateSpecificSchemes(locationState.stateName!);

    if (stateSchemes.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.lightBackground, shape: BoxShape.circle),
              child: const Icon(Icons.info_outline_rounded, color: AppColors.mediumText),
            ),
            const SizedBox(width: AppSpacing.md),
            const Expanded(
              child: Text(
                'No exclusive state-level schemes found for your location yet. Exploring central schemes.',
                style: TextStyle(color: AppColors.darkText, fontSize: 13),
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: stateSchemes.length,
        itemBuilder: (context, index) {
          final scheme = stateSchemes[index];
          return Container(
            width: 280,
            margin: const EdgeInsets.only(right: AppSpacing.md),
            decoration: BoxDecoration(
              gradient: AppColors.saffronGradient,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [AppShadow.medium],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => context.push('/scheme-detail/\${scheme.id}'),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          scheme.category.toUpperCase(),
                          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        scheme.name,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          if (scheme.benefitAmount != null && scheme.benefitAmount! > 0)
                            Row(
                              children: [
                                const Icon(Icons.currency_rupee_rounded, size: 14, color: Colors.white),
                                Text(
                                  _formatAmount(scheme.benefitAmount!),
                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white),
                                ),
                              ],
                            ),
                          const Spacer(),
                          const Icon(Icons.arrow_forward_rounded, size: 18, color: Colors.white),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _formatAmount(double amount) {
    if (amount >= 10000000) return '${(amount / 10000000).toStringAsFixed(0)} Cr';
    if (amount >= 100000) return '${(amount / 100000).toStringAsFixed(0)} L';
    if (amount >= 1000) return '${(amount / 1000).toStringAsFixed(0)}K';
    return amount.toStringAsFixed(0);
  }
}

// ━━━ REUSABLE WIDGETS ━━━

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg, horizontal: AppSpacing.sm),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 28, color: color),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.darkText,
                        fontSize: 12,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DeadlineBanner extends StatelessWidget {
  final GovernmentScheme scheme;
  const _DeadlineBanner({required this.scheme});

  @override
  Widget build(BuildContext context) {
    final daysLeft = scheme.deadline!.difference(DateTime.now()).inDays;
    final urgencyColor = daysLeft <= 3 ? AppColors.error : (daysLeft <= 7 ? AppColors.warning : AppColors.success);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: urgencyColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: urgencyColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: urgencyColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.alarm_rounded, color: urgencyColor, size: 24),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Deadline Alert', style: TextStyle(fontWeight: FontWeight.w700, color: urgencyColor, fontSize: 13)),
                const SizedBox(height: 2),
                Text(
                  scheme.name,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.darkText, fontWeight: FontWeight.w500),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: urgencyColor, borderRadius: BorderRadius.circular(20)),
            child: Text('$daysLeft days left', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String emoji;
  final String label;
  final VoidCallback onTap;
  const _CategoryChip({required this.emoji, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Container(
        width: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
          boxShadow: [BoxShadow(color: AppColors.secondary.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 26)),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600, fontSize: 11),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SchemeCard extends StatelessWidget {
  final GovernmentScheme scheme;
  final VoidCallback onTap;
  final VoidCallback onBookmark;
  final bool isBookmarked;

  const _SchemeCard({
    required this.scheme,
    required this.onTap,
    required this.onBookmark,
    required this.isBookmarked,
  });

  Color get _categoryColor {
    switch (scheme.category) {
      case 'Education': return AppColors.primary;
      case 'Agriculture': return AppColors.accent;
      case 'Health': return const Color(0xFFE53935);
      case 'Employment': return const Color(0xFF8E24AA);
      case 'Startup': return const Color(0xFFFF6F00);
      case 'Housing': return const Color(0xFF00897B);
      case 'Women & Child': return const Color(0xFFD81B60);
      case 'Pension': return const Color(0xFF5D4037);
      case 'Energy': return const Color(0xFFFDD835);
      case 'Financial': return const Color(0xFF1565C0);
      default: return AppColors.secondary;
    }
  }

  IconData get _categoryIcon {
    switch (scheme.category) {
      case 'Education': return Icons.school_rounded;
      case 'Agriculture': return Icons.grass_rounded;
      case 'Health': return Icons.local_hospital_rounded;
      case 'Employment': return Icons.work_rounded;
      case 'Startup': return Icons.rocket_launch_rounded;
      case 'Housing': return Icons.home_rounded;
      case 'Women & Child': return Icons.family_restroom_rounded;
      case 'Pension': return Icons.elderly_rounded;
      case 'Energy': return Icons.bolt_rounded;
      case 'Financial': return Icons.account_balance_rounded;
      default: return Icons.description_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final daysLeft = scheme.deadline != null ? scheme.deadline!.difference(DateTime.now()).inDays : null;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [AppShadow.medium],
        border: Border.all(color: AppColors.border.withOpacity(0.5)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Colored Strip Indicator on left? Let's do a top header instead
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: _categoryColor.withOpacity(0.1),
                  border: Border(bottom: BorderSide(color: _categoryColor.withOpacity(0.2))),
                ),
                child: Row(
                  children: [
                    Icon(_categoryIcon, size: 20, color: _categoryColor),
                    const SizedBox(width: 8),
                    Text(
                      scheme.category.toUpperCase(),
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: _categoryColor, letterSpacing: 0.5),
                    ),
                    const Spacer(),
                    if (isBookmarked)
                      Icon(Icons.bookmark_rounded, size: 18, color: AppColors.primary),
                  ],
                ),
              ),
              
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      scheme.name,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      scheme.description,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        if (daysLeft != null) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.lightBackground,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.schedule_rounded, size: 14, color: AppColors.mediumText),
                                const SizedBox(width: 4),
                                Text(
                                  '$daysLeft days left',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: daysLeft <= 7 ? AppColors.error : AppColors.mediumText,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        if (scheme.benefitAmount != null && scheme.benefitAmount! > 0) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.success.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.currency_rupee_rounded, size: 14, color: AppColors.success),
                                const SizedBox(width: 2),
                                Text(
                                  _formatAmount(scheme.benefitAmount!),
                                  style: const TextStyle(fontSize: 12, color: AppColors.success, fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatAmount(double amount) {
    if (amount >= 10000000) return '₹${(amount / 10000000).toStringAsFixed(0)} Cr';
    if (amount >= 100000) return '₹${(amount / 100000).toStringAsFixed(0)} L';
    if (amount >= 1000) return '₹${(amount / 1000).toStringAsFixed(0)}K';
    return '₹${amount.toStringAsFixed(0)}';
  }
}
