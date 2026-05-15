import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../config/theme.dart';
import '../../../services/local_application_tracker.dart';
import '../../../services/schemes_repository.dart';

/// 📋 Application Tracker Screen — Visual step-by-step progress
class ApplicationTrackerScreen extends ConsumerWidget {
  const ApplicationTrackerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tracker = ref.read(applicationTrackerProvider);
    final repo = ref.read(schemesRepositoryProvider);
    final apps = tracker.getAllApplications();

    return Scaffold(
      appBar: AppBar(title: const Text('My Applications')),
      body: apps.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox_rounded, size: 80, color: AppColors.mediumText.withAlpha(100)),
                  const SizedBox(height: 16),
                  Text('No applications yet',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.mediumText)),
                  const SizedBox(height: 8),
                  Text('Start by applying to a scheme!',
                      style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => context.pop(),
                    child: const Text('Browse Schemes'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: apps.length,
              itemBuilder: (ctx, i) {
                final app = apps[i];
                final scheme = repo.getSchemeById(app.schemeId);
                if (scheme == null) return const SizedBox.shrink();
                return _ApplicationCard(
                  scheme: scheme,
                  progress: app,
                  onAdvance: () async {
                    await tracker.advanceStep(app.schemeId);
                    (context as Element).markNeedsBuild();
                  },
                  onTap: () => context.push('/scheme-detail/${scheme.id}'),
                );
              },
            ),
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  final dynamic scheme;
  final ApplicationProgress progress;
  final VoidCallback onAdvance;
  final VoidCallback onTap;

  const _ApplicationCard({
    required this.scheme,
    required this.progress,
    required this.onAdvance,
    required this.onTap,
  });

  static const _steps = [
    'Not Started',
    'Documents Ready',
    'Applied',
    'Under Review',
    'Approved',
    'Rejected',
  ];

  static const _stepIcons = [
    Icons.hourglass_empty_rounded,
    Icons.folder_open_rounded,
    Icons.send_rounded,
    Icons.visibility_rounded,
    Icons.check_circle_rounded,
    Icons.cancel_rounded,
  ];

  Color _stepColor(int idx, int current) {
    if (idx < current) return AppColors.success;
    if (idx == current) return AppColors.primary;
    return AppColors.lightBackground;
  }

  @override
  Widget build(BuildContext context) {
    final stepIdx = progress.stepIndex;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Expanded(
                    child: Text(scheme.name,
                        style: Theme.of(context).textTheme.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: stepIdx >= 4
                          ? AppColors.success.withAlpha(20)
                          : AppColors.primary.withAlpha(20),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      progress.statusLabel,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: stepIdx >= 4 ? AppColors.success : AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Progress steps
              Row(
                children: List.generate(5, (i) {
                  final isCompleted = i < stepIdx;
                  final isActive = i == stepIdx;
                  return Expanded(
                    child: Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: _stepColor(i, stepIdx),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isCompleted ? Icons.check_rounded : _stepIcons[i],
                            size: 14,
                            color: (isCompleted || isActive)
                                ? Colors.white
                                : AppColors.mediumText,
                          ),
                        ),
                        if (i < 4)
                          Expanded(
                            child: Container(
                              height: 2,
                              color: i < stepIdx
                                  ? AppColors.success
                                  : AppColors.lightBackground,
                            ),
                          ),
                      ],
                    ),
                  );
                }),
              ),
              const SizedBox(height: 8),
              // Step labels
              Row(
                children: List.generate(5, (i) {
                  return Expanded(
                    child: Text(
                      _steps[i].split(' ').first,
                      style: TextStyle(
                        fontSize: 9,
                        color: i <= stepIdx ? AppColors.darkText : AppColors.mediumText,
                        fontWeight: i == stepIdx ? FontWeight.w700 : FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                }),
              ),

              // Advance button (for demo)
              if (stepIdx < 4) ...[
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onAdvance,
                    icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                    label: const Text('Advance to Next Step'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
