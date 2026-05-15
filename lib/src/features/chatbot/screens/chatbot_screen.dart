import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../config/theme.dart';
import '../../../services/schemes_repository.dart';

/// 🤖 AI Chatbot Screen — Context-aware with scheme data
class ChatbotScreen extends ConsumerStatefulWidget {
  const ChatbotScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends ConsumerState<ChatbotScreen> {
  late TextEditingController _msgCtrl;
  late ScrollController _scrollCtrl;
  bool _isTyping = false;

  final List<_Msg> _messages = [
    _Msg(
      text:
          'Hi! 👋 I\'m your GovConnect assistant. Ask me about any government scheme, eligibility, documents, or how to apply!',
      isUser: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _msgCtrl = TextEditingController();
    _scrollCtrl = ScrollController();
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _send() {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_Msg(text: text, isUser: true));
      _isTyping = true;
    });
    _msgCtrl.clear();
    _scrollDown();

    Future.delayed(const Duration(milliseconds: 800), () {
      final response = _generateResponse(text);
      setState(() {
        _messages.add(_Msg(text: response, isUser: false));
        _isTyping = false;
      });
      _scrollDown();
    });
  }

  void _scrollDown() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _generateResponse(String input) {
    final lc = input.toLowerCase();
    final repo = ref.read(schemesRepositoryProvider);

    // Category-based queries
    if (lc.contains('education') || lc.contains('student') || lc.contains('scholarship')) {
      final schemes = repo.getSchemesByCategory('Education');
      return '🎓 Education Schemes:\n\n${schemes.map((s) => '• ${s.name}').join('\n')}\n\nTap any scheme in the Schemes tab for full details!';
    }
    if (lc.contains('farmer') || lc.contains('agriculture') || lc.contains('kisan')) {
      final schemes = repo.getSchemesByCategory('Agriculture');
      return '🌾 Agriculture Schemes:\n\n${schemes.map((s) => '• ${s.name}').join('\n')}\n\nThese schemes support farmers with income, insurance, and credit.';
    }
    if (lc.contains('job') || lc.contains('employment') || lc.contains('skill')) {
      final schemes = repo.getSchemesByCategory('Employment');
      return '💼 Employment & Skills:\n\n${schemes.map((s) => '• ${s.name}').join('\n')}\n\nThese include free training, loans, and placement assistance.';
    }
    if (lc.contains('health') || lc.contains('hospital') || lc.contains('medical')) {
      final schemes = repo.getSchemesByCategory('Health');
      return '🏥 Health Schemes:\n\n${schemes.map((s) => '• ${s.name}').join('\n')}\n\nAyushman Bharat provides ₹5 lakh free coverage per family!';
    }
    if (lc.contains('house') || lc.contains('housing') || lc.contains('home') || lc.contains('awas')) {
      final schemes = repo.getSchemesByCategory('Housing');
      return '🏠 Housing Schemes:\n\n${schemes.map((s) => '• ${s.name}').join('\n')}\n\nPM Awas provides subsidized housing for economically weaker sections.';
    }
    if (lc.contains('startup') || lc.contains('business')) {
      final schemes = repo.getSchemesByCategory('Startup');
      return '🚀 Startup Schemes:\n\n${schemes.map((s) => '• ${s.name}').join('\n')}\n\nIncludes tax exemptions, funding, and mentorship support!';
    }

    // Specific scheme queries
    if (lc.contains('mudra')) {
      final s = repo.getSchemeById('pm-mudra');
      if (s != null) return '💰 ${s.name}\n\n${s.description}\n\n✅ Eligibility: ${s.eligibility}';
    }
    if (lc.contains('ayushman')) {
      final s = repo.getSchemeById('ayushman-bharat');
      if (s != null) return '🏥 ${s.name}\n\n${s.description}\n\n✅ Eligibility: ${s.eligibility}';
    }

    // General queries
    if (lc.contains('document') || lc.contains('required')) {
      return '📄 Common documents needed:\n\n• Aadhar Card\n• PAN Card\n• Bank Account Details\n• Income Certificate\n• Educational Certificates\n• Passport Size Photos\n\nSpecific documents vary by scheme. Check the scheme details page for exact requirements.';
    }
    if (lc.contains('eligible') || lc.contains('eligibility')) {
      return '✅ Use the "Check Eligibility" tab to answer a few questions and find schemes matching your profile!\n\nIt takes less than 2 minutes.';
    }
    if (lc.contains('apply') || lc.contains('how to')) {
      return '📝 How to apply:\n\n1. Browse schemes in the Schemes tab\n2. Open a scheme and read requirements\n3. Gather required documents\n4. Tap "Apply Now" to visit the official website\n5. Track your progress in the dashboard';
    }
    if (lc.contains('deadline')) {
      final deadlines = repo.getSchemesWithDeadlines();
      if (deadlines.isEmpty) return 'No upcoming deadlines at the moment.';
      return '⏰ Upcoming Deadlines:\n\n${deadlines.take(5).map((s) {
        final days = s.deadline!.difference(DateTime.now()).inDays;
        return '• ${s.name} — $days days left';
      }).join('\n')}';
    }
    if (lc.contains('hello') || lc.contains('hi') || lc.contains('hey')) {
      return 'Hello! 😊 How can I help you today? You can ask me about:\n\n• Government schemes by category\n• Eligibility criteria\n• Required documents\n• Application process\n• Upcoming deadlines';
    }

    return 'I can help with government schemes! Try asking about:\n\n📚 "Student schemes"\n🌾 "Farmer schemes"\n💼 "Job schemes"\n🏥 "Health schemes"\n📄 "What documents do I need?"\n✅ "Am I eligible?"\n⏰ "Upcoming deadlines"';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(40),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.smart_toy_rounded, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('GovConnect AI', style: TextStyle(fontSize: 16)),
                Text(_isTyping ? 'typing...' : '● Online',
                    style: TextStyle(
                        fontSize: 11,
                        color: _isTyping ? Colors.white60 : Colors.white70)),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (ctx, i) {
                if (i == _messages.length && _isTyping) {
                  return _TypingIndicator();
                }
                return _ChatBubble(msg: _messages[i]);
              },
            ),
          ),

          // Quick suggestions
          if (_messages.length < 3)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  'Student schemes',
                  'Farmer schemes',
                  'How to apply?',
                  'Deadlines',
                ].map((q) => ActionChip(
                      label: Text(q, style: const TextStyle(fontSize: 12)),
                      onPressed: () {
                        _msgCtrl.text = q;
                        _send();
                      },
                    )).toList(),
              ),
            ),

          // Input
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _msgCtrl,
                    decoration: InputDecoration(
                      hintText: 'Ask me anything...',
                      prefixIcon: const Icon(Icons.chat_bubble_outline_rounded),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                    ),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                const SizedBox(width: 8),
                FloatingActionButton.small(
                  onPressed: _send,
                  backgroundColor: AppColors.primary,
                  child: const Icon(Icons.send_rounded, size: 20),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Msg {
  final String text;
  final bool isUser;
  _Msg({required this.text, required this.isUser});
}

class _ChatBubble extends StatelessWidget {
  final _Msg msg;
  const _ChatBubble({required this.msg});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Row(
        mainAxisAlignment:
            msg.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!msg.isUser)
            Container(
              width: 28,
              height: 28,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: AppColors.primary.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.smart_toy_rounded,
                  size: 14, color: AppColors.primary),
            ),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: msg.isUser ? AppColors.primary : AppColors.lightBackground,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                msg.text,
                style: TextStyle(
                  color: msg.isUser ? Colors.white : AppColors.darkText,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: AppColors.primary.withAlpha(20),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.smart_toy_rounded,
                size: 14, color: AppColors.primary),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.lightBackground,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text('●  ●  ●',
                style: TextStyle(color: AppColors.mediumText, letterSpacing: 2)),
          ),
        ],
      ),
    );
  }
}
