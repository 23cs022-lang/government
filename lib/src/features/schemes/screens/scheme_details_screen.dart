import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../config/theme.dart';
import '../../../services/schemes_repository.dart';
import '../../../services/local_bookmarks_service.dart';
import '../../../services/local_application_tracker.dart';
import '../../../models/models.dart';

/// 📄 Scheme Details Screen — Premium Government Style
class SchemeDetailsScreen extends ConsumerStatefulWidget {
  final String schemeId;
  const SchemeDetailsScreen({Key? key, required this.schemeId}) : super(key: key);

  @override
  ConsumerState<SchemeDetailsScreen> createState() => _SchemeDetailsScreenState();
}

class _SchemeDetailsScreenState extends ConsumerState<SchemeDetailsScreen> {
  Color _catColor(String category) {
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
    return map[category] ?? AppColors.secondary;
  }

  IconData _catIcon(String category) {
    const map = {
      'Education': Icons.school_rounded,
      'Agriculture': Icons.grass_rounded,
      'Health': Icons.local_hospital_rounded,
      'Employment': Icons.work_rounded,
      'Startup': Icons.rocket_launch_rounded,
      'Housing': Icons.home_rounded,
      'Women & Child': Icons.family_restroom_rounded,
      'Pension': Icons.elderly_rounded,
      'Energy': Icons.bolt_rounded,
      'Financial': Icons.account_balance_rounded,
    };
    return map[category] ?? Icons.description_rounded;
  }

  String _formatAmount(double amount) {
    if (amount >= 10000000) return '₹${(amount / 10000000).toStringAsFixed(0)} Cr';
    if (amount >= 100000) return '₹${(amount / 100000).toStringAsFixed(1)} L';
    if (amount >= 1000) return '₹${(amount / 1000).toStringAsFixed(0)}K';
    return '₹${amount.toStringAsFixed(0)}';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = ref.read(schemesRepositoryProvider).getSchemeById(widget.schemeId);
    if (scheme == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Not Found')),
        body: const Center(child: Text('Scheme not found')),
      );
    }

    final isBookmarked = ref.watch(bookmarkedIdsProvider).contains(scheme.id);
    final color = _catColor(scheme.category);
    final icon = _catIcon(scheme.category);
    final daysLeft = scheme.deadline != null ? scheme.deadline!.difference(DateTime.now()).inDays : null;
    final tracker = ref.read(applicationTrackerProvider);
    final progress = tracker.getProgress(scheme.id);
    final currentStep = progress?.stepIndex ?? 0;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: Stack(
        children: [
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ━━━ Advanced Header ━━━
              SliverAppBar(
                expandedHeight: 280,
                pinned: true,
                elevation: 0,
                actions: [
                  Container(
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_outline_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                      onPressed: () async {
                        final svc = ref.read(bookmarksServiceProvider);
                        await svc.toggle(scheme.id);
                        ref.read(bookmarkedIdsProvider.notifier).state = List.from(svc.bookmarkedIds);
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text(svc.isBookmarked(scheme.id) ? 'Scheme bookmarked!' : 'Bookmark removed'),
                            duration: const Duration(seconds: 1),
                            backgroundColor: AppColors.secondary,
                          ));
                        }
                      },
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [color.withOpacity(0.8), color],
                          ),
                        ),
                      ),
                      // Background pattern
                      Positioned(
                        right: -40,
                        bottom: -40,
                        child: Icon(icon, size: 250, color: Colors.white.withOpacity(0.1)),
                      ),
                      SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.xxl),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.white.withOpacity(0.3)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(icon, size: 14, color: Colors.white),
                                    const SizedBox(width: 6),
                                    Text(
                                      scheme.category.toUpperCase(),
                                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.5),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpacing.lg),
                              Text(
                                scheme.name,
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ━━━ Quick Stats ━━━
              SliverToBoxAdapter(
                child: Transform.translate(
                  offset: const Offset(0, -20),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [AppShadow.large],
                      ),
                      child: Row(
                        children: [
                          if (scheme.benefitAmount != null && scheme.benefitAmount! > 0)
                            _StatCard(icon: Icons.currency_rupee_rounded, label: 'Benefit', value: _formatAmount(scheme.benefitAmount!), color: AppColors.success),
                          if (daysLeft != null) ...[
                            if (scheme.benefitAmount != null && scheme.benefitAmount! > 0)
                              Container(height: 40, width: 1, color: AppColors.border, margin: const EdgeInsets.symmetric(horizontal: 8)),
                            _StatCard(icon: Icons.calendar_today_rounded, label: 'Deadline', value: '$daysLeft Days', color: daysLeft <= 7 ? AppColors.error : AppColors.warning),
                          ],
                          if (scheme.totalBeneficiaries != null) ...[
                            if (daysLeft != null)
                              Container(height: 40, width: 1, color: AppColors.border, margin: const EdgeInsets.symmetric(horizontal: 8)),
                            _StatCard(icon: Icons.people_rounded, label: 'Helped', value: _formatNumber(scheme.totalBeneficiaries!), color: AppColors.secondary),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // ━━━ Overview ━━━
              _SectionSliver(
                title: 'Overview',
                icon: Icons.info_outline_rounded,
                child: Text(scheme.description, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5, color: AppColors.mediumText)),
              ),

              // ━━━ Ministry ━━━
              _SectionSliver(
                title: 'Sponsoring Ministry',
                icon: Icons.account_balance_rounded,
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.1), shape: BoxShape.circle),
                        child: const Icon(Icons.assured_workload_rounded, color: AppColors.secondary),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(scheme.ministry, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: AppColors.darkText)),
                      ),
                    ],
                  ),
                ),
              ),

              // ━━━ Eligibility ━━━
              _SectionSliver(
                title: 'Eligibility Criteria',
                icon: Icons.verified_user_outlined,
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.accent.withOpacity(0.3)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.check_circle_rounded, color: AppColors.accent, size: 24),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(child: Text(scheme.eligibility, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5, color: AppColors.darkText))),
                    ],
                  ),
                ),
              ),

              // ━━━ Required Documents ━━━
              _SectionSliver(
                title: 'Required Documents',
                icon: Icons.folder_open_rounded,
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
                  child: Column(
                    children: scheme.requiredDocuments.map((doc) => _DocumentItem(document: doc)).toList(),
                  ),
                ),
              ),

              // ━━━ Application Steps ━━━
              _SectionSliver(
                title: 'Application Process',
                icon: Icons.format_list_numbered_rounded,
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
                  child: Column(
                    children: scheme.applicationSteps.asMap().entries.map((entry) {
                      final stepNum = entry.key + 1;
                      final isCompleted = entry.key < currentStep;
                      final isActive = entry.key == currentStep;
                      return _ApplicationStep(
                        stepNumber: stepNum,
                        title: entry.value,
                        isCompleted: isCompleted,
                        isActive: isActive,
                        isLast: stepNum == scheme.applicationSteps.length,
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 120)),
            ],
          ),

          // ━━━ Sticky Apply Bottom Bar ━━━
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(AppSpacing.xl, AppSpacing.lg, AppSpacing.xl, 30), // Account for iOS home bar
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, -10))],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: SafeArea(
                top: false,
                child: ElevatedButton.icon(
                  onPressed: () => _showApplyDialog(context, scheme),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: const Text('Apply Now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(int n) {
    if (n >= 10000000) return '${(n / 10000000).toStringAsFixed(0)}Cr+';
    if (n >= 100000) return '${(n / 100000).toStringAsFixed(0)}L+';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(0)}K+';
    return n.toString();
  }

  void _showApplyDialog(BuildContext context, GovernmentScheme scheme) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(width: 50, height: 5, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(10))),
              ),
              const SizedBox(height: AppSpacing.xl),
              const Icon(Icons.outbound_rounded, size: 50, color: AppColors.secondary),
              const SizedBox(height: AppSpacing.md),
              Text('Ready to Apply?', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: AppColors.secondary), textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'You will be redirected to the official government portal to securely complete your application for:',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                scheme.name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppColors.darkText),
                textAlign: TextAlign.center,
              ),
              if (scheme.officialWebsiteUrl != null) ...[
                const SizedBox(height: AppSpacing.lg),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.lightBackground, borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      const Icon(Icons.link_rounded, size: 16, color: AppColors.mediumText),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(scheme.officialWebsiteUrl!, style: const TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w500)),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy_rounded, size: 18, color: AppColors.mediumText),
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: scheme.officialWebsiteUrl!));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Link copied to clipboard!')),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.xxl),
              ElevatedButton(
                onPressed: () async {
                  Navigator.pop(ctx);
                  final tracker = ref.read(applicationTrackerProvider);
                  if (!tracker.hasApplied(scheme.id)) {
                    await tracker.updateStatus(scheme.id, ApplicationStatus.documentsReady);
                  }
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('✅ Application marked as started. Check your Tracker.'),
                      backgroundColor: AppColors.success,
                    ));
                  }
                  
                  // Open the URL with better error handling
                  if (scheme.officialWebsiteUrl != null && scheme.officialWebsiteUrl!.isNotEmpty) {
                    try {
                      String urlString = scheme.officialWebsiteUrl!.trim();
                      
                      // Ensure URL has proper protocol
                      if (!urlString.startsWith('http://') && !urlString.startsWith('https://')) {
                        urlString = 'https://$urlString';
                      }
                      
                      final uri = Uri.parse(urlString);
                      
                      // Try to launch the URL
                      if (await canLaunchUrl(uri)) {
                        await launchUrl(uri, mode: LaunchMode.externalApplication);
                      } else {
                        // Fallback: try with inAppWebView mode
                        try {
                          await launchUrl(uri, mode: LaunchMode.inAppWebView);
                        } catch (e) {
                          debugPrint('❌ Failed to launch URL: $e');
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Could not open link: $urlString\n\nPlease copy and paste it in your browser.'),
                                backgroundColor: AppColors.error,
                                duration: const Duration(seconds: 4),
                              ),
                            );
                          }
                        }
                      }
                    } catch (e) {
                      debugPrint('❌ Error launching URL: $e');
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('Error opening link. Please try again.'),
                            backgroundColor: AppColors.error,
                            action: SnackBarAction(
                              label: 'Copy Link',
                              onPressed: () {
                                Clipboard.setData(ClipboardData(text: scheme.officialWebsiteUrl!));
                              },
                            ),
                          ),
                        );
                      }
                    }
                  }
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.secondary, padding: const EdgeInsets.symmetric(vertical: 16)),
                child: const Text('Proceed to Official Portal'),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            ],
          ),
        ),
      ),
    );
  }
}

// ━━━ HELPER WIDGETS ━━━

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _StatCard({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(color: AppColors.darkText, fontWeight: FontWeight.w800, fontSize: 16)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: AppColors.mediumText, fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

class _SectionSliver extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;
  const _SectionSliver({required this.title, required this.icon, required this.child});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: AppColors.secondary),
                const SizedBox(width: 8),
                Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18, fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            child,
          ],
        ),
      ),
    );
  }
}

class _DocumentItem extends StatelessWidget {
  final String document;
  const _DocumentItem({required this.document});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.description_rounded, size: 16, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(document, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.darkText, fontWeight: FontWeight.w500)),
            ),
          ),
        ],
      ),
    );
  }
}

class _ApplicationStep extends StatelessWidget {
  final int stepNumber;
  final String title;
  final bool isCompleted;
  final bool isActive;
  final bool isLast;

  const _ApplicationStep({
    required this.stepNumber,
    required this.title,
    required this.isCompleted,
    required this.isActive,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isCompleted ? AppColors.success : (isActive ? AppColors.primary : AppColors.lightBackground),
                  border: Border.all(color: isActive || isCompleted ? Colors.transparent : AppColors.border),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: isCompleted
                      ? const Icon(Icons.check_rounded, color: Colors.white, size: 16)
                      : Text('$stepNumber', style: TextStyle(color: isActive ? Colors.white : AppColors.mediumText, fontWeight: FontWeight.bold, fontSize: 13)),
                ),
              ),
              if (!isLast) Expanded(child: Container(width: 2, color: isCompleted ? AppColors.success.withOpacity(0.5) : AppColors.border, margin: const EdgeInsets.symmetric(vertical: 4))),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isActive ? AppColors.darkText : AppColors.mediumText,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                      height: 1.5,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
