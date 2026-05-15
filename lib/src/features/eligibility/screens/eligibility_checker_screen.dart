import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../config/theme.dart';
import '../../../services/schemes_repository.dart';
import '../../../models/models.dart';

/// ✅ Eligibility Checker — Multi-scheme smart matcher
class EligibilityCheckerScreen extends ConsumerStatefulWidget {
  const EligibilityCheckerScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<EligibilityCheckerScreen> createState() =>
      _EligibilityCheckerScreenState();
}

class _EligibilityCheckerScreenState
    extends ConsumerState<EligibilityCheckerScreen> {
  int _currentQ = 0;
  final Map<int, String> _answers = {};
  bool _showResult = false;

  final List<_EQ> _questions = [
    _EQ(
      question: 'What is your age group?',
      options: ['Below 18', '18-25', '26-35', '36-50', 'Above 50'],
    ),
    _EQ(
      question: 'Are you an Indian citizen?',
      options: ['Yes', 'No'],
    ),
    _EQ(
      question: 'What is your gender?',
      options: ['Male', 'Female', 'Other'],
    ),
    _EQ(
      question: 'What is your occupation?',
      options: ['Student', 'Farmer', 'Job Seeker', 'Self-Employed', 'Salaried', 'Homemaker'],
    ),
    _EQ(
      question: 'What is your highest education?',
      options: ['Below 10th', '10th Pass', '12th Pass', 'Graduate', 'Post Graduate'],
    ),
    _EQ(
      question: 'What is your annual family income?',
      options: ['Below ₹1 Lakh', '₹1-2.5 Lakh', '₹2.5-5 Lakh', '₹5-8 Lakh', 'Above ₹8 Lakh'],
    ),
    _EQ(
      question: 'Do you have a bank account?',
      options: ['Yes', 'No'],
    ),
  ];

  List<_MatchedScheme> _getMatchingSchemes() {
    final repo = ref.read(schemesRepositoryProvider);
    final allSchemes = repo.getAllSchemes();
    final occupation = _answers[3] ?? '';
    final income = _answers[5] ?? '';
    final gender = _answers[2] ?? '';
    final age = _answers[0] ?? '';
    final citizen = _answers[1] ?? '';

    if (citizen == 'No') return [];

    List<_MatchedScheme> results = [];

    for (final scheme in allSchemes) {
      int score = 0;
      int maxScore = 5;
      final text = '${scheme.name} ${scheme.description} ${scheme.category} ${scheme.eligibility}'.toLowerCase();

      // Occupation match
      if (occupation == 'Student' && text.contains(RegExp(r'student|education|scholarship'))) score += 2;
      else if (occupation == 'Farmer' && text.contains(RegExp(r'farmer|agriculture|kisan|crop'))) score += 2;
      else if (occupation == 'Job Seeker' && text.contains(RegExp(r'employment|job|skill|training'))) score += 2;
      else if (occupation == 'Self-Employed' && text.contains(RegExp(r'startup|msme|mudra|business|entrepreneur'))) score += 2;
      else if (occupation == 'Homemaker' && text.contains(RegExp(r'women|girl|mahila|behna'))) score += 2;
      else score += 1; // Partial match for general schemes

      // Income match
      if (income.contains('Below') || income.contains('1-2.5') || income.contains('2.5-5')) score += 1;

      // Gender match
      if (gender == 'Female' && text.contains(RegExp(r'women|girl|mahila|sukanya|ladli|janani'))) score += 1;
      else score += 1;

      // Age match
      if (age == '18-25' || age == '26-35') score += 1;
      else if (age == 'Above 50' && text.contains(RegExp(r'pension|elderly'))) score += 1;

      // Bank account (most schemes require it)
      if (_answers[6] == 'Yes') score += 1;

      final pct = ((score / maxScore) * 100).clamp(0, 100).toInt();
      if (pct >= 40) {
        results.add(_MatchedScheme(scheme: scheme, matchPct: pct));
      }
    }

    results.sort((a, b) => b.matchPct.compareTo(a.matchPct));
    return results.take(8).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (_showResult) return _buildResults();

    final q = _questions[_currentQ];
    final progress = (_currentQ + 1) / _questions.length;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 130,
            pinned: true,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.secondary, AppColors.primary],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('Am I Eligible?',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(color: Colors.white)),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 5,
                            backgroundColor: Colors.white.withAlpha(70),
                            valueColor: const AlwaysStoppedAnimation(Colors.white),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Question ${_currentQ + 1} of ${_questions.length}',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withAlpha(20),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text('Question ${_currentQ + 1}',
                        style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                            fontSize: 12)),
                  ),
                  const SizedBox(height: 16),
                  Text(q.question,
                      style: Theme.of(context).textTheme.displaySmall),
                  const SizedBox(height: 24),
                  ...q.options.map((opt) {
                    final sel = _answers[_currentQ] == opt;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Material(
                        color: sel ? AppColors.primary.withAlpha(20) : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => setState(() => _answers[_currentQ] = opt),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: sel ? AppColors.primary : AppColors.lightBackground,
                                width: sel ? 2 : 1,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    color: sel ? AppColors.primary : Colors.white,
                                    border: Border.all(
                                        color: sel
                                            ? AppColors.primary
                                            : AppColors.mediumText),
                                    shape: BoxShape.circle,
                                  ),
                                  child: sel
                                      ? const Icon(Icons.check_rounded,
                                          size: 14, color: Colors.white)
                                      : null,
                                ),
                                const SizedBox(width: 14),
                                Text(opt,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                          color: sel
                                              ? AppColors.primary
                                              : AppColors.darkText,
                                          fontWeight: sel
                                              ? FontWeight.w700
                                              : FontWeight.w400,
                                        )),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [AppShadow.large],
        ),
        child: Row(
          children: [
            if (_currentQ > 0)
              OutlinedButton(
                onPressed: () => setState(() => _currentQ--),
                child: const Icon(Icons.arrow_back_rounded),
              ),
            const Spacer(),
            ElevatedButton(
              onPressed: _answers[_currentQ] != null
                  ? () {
                      if (_currentQ == _questions.length - 1) {
                        setState(() => _showResult = true);
                      } else {
                        setState(() => _currentQ++);
                      }
                    }
                  : null,
              child: Text(_currentQ == _questions.length - 1
                  ? 'Check Eligibility'
                  : 'Next'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResults() {
    final matches = _getMatchingSchemes();
    final hasMatches = matches.isNotEmpty;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: (hasMatches ? AppColors.success : AppColors.error)
                      .withAlpha(25),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  hasMatches ? Icons.check_circle_rounded : Icons.close_rounded,
                  size: 50,
                  color: hasMatches ? AppColors.success : AppColors.error,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                hasMatches ? 'Great News! ✨' : 'No Matches Found',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: hasMatches ? AppColors.success : AppColors.error),
              ),
              const SizedBox(height: 8),
              Text(
                hasMatches
                    ? 'We found ${matches.length} schemes matching your profile!'
                    : 'Try changing your answers to find eligible schemes.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),

              // Matching schemes
              ...matches.map((m) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      elevation: 1,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () =>
                            context.push('/scheme-detail/${m.scheme.id}'),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            children: [
                              // Match circle
                              SizedBox(
                                width: 48,
                                height: 48,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CircularProgressIndicator(
                                      value: m.matchPct / 100,
                                      strokeWidth: 4,
                                      backgroundColor:
                                          AppColors.lightBackground,
                                      valueColor:
                                          AlwaysStoppedAnimation(
                                              m.matchPct >= 80
                                                  ? AppColors.success
                                                  : m.matchPct >= 60
                                                      ? AppColors
                                                          .warning
                                                      : AppColors
                                                          .primary),
                                    ),
                                    Text('${m.matchPct}%',
                                        style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight:
                                                FontWeight.w700)),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(m.scheme.name,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall,
                                        maxLines: 1,
                                        overflow:
                                            TextOverflow.ellipsis),
                                    const SizedBox(height: 2),
                                    Text(m.scheme.category,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall),
                                  ],
                                ),
                              ),
                              const Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 14,
                                  color: AppColors.mediumText),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )),

              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () => setState(() {
                  _showResult = false;
                  _currentQ = 0;
                  _answers.clear();
                }),
                child: const Text('Retake Quiz'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EQ {
  final String question;
  final List<String> options;
  _EQ({required this.question, required this.options});
}

class _MatchedScheme {
  final GovernmentScheme scheme;
  final int matchPct;
  _MatchedScheme({required this.scheme, required this.matchPct});
}
