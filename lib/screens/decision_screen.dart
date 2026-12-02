import 'package:flutter/material.dart';
import 'result_screen.dart';

class DecisionScreen extends StatefulWidget {
  const DecisionScreen({
    super.key,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.knowledge,
    required this.trust,
    required this.energy,
    required this.chapterNumber,
  });

  final int correctAnswers;
  final int totalQuestions;
  final int knowledge;
  final int trust;
  final int energy;
  final int chapterNumber;

  @override
  State<DecisionScreen> createState() => _DecisionScreenState();
}

class _DecisionScreenState extends State<DecisionScreen> {
  int _step = 0;
  late int _knowledge;
  late int _trust;
  late int _energy;
  double _dragX = 0;
  String? _lastChoice;

  final List<_StoryDecision> _decisions = const [
    _StoryDecision(
      title: 'A STRANGER IN THE FOG',
      story: 'A traveler asks Mira for help. He says he knows a shortcut through the forest, but his story sounds uncertain.',
      leftTitle: 'TRUST THE STRANGER',
      rightTitle: 'ASK FOR PROOF',
      leftDetail: 'Trust +15 • Energy -5',
      rightDetail: 'Knowledge +10 • Trust -5',
      leftKnowledge: 0, leftTrust: 15, leftEnergy: -5,
      rightKnowledge: 10, rightTrust: -5, rightEnergy: 0,
    ),
    _StoryDecision(
      title: 'THE BROKEN BRIDGE',
      story: 'The old bridge is unstable. Mira notices a safer but longer path beside the river.',
      leftTitle: 'TAKE THE SHORTCUT',
      rightTitle: 'FOLLOW THE SAFE PATH',
      leftDetail: 'Knowledge -5 • Energy +10',
      rightDetail: 'Knowledge +5 • Trust +5',
      leftKnowledge: -5, leftTrust: 0, leftEnergy: 10,
      rightKnowledge: 5, rightTrust: 5, rightEnergy: 0,
    ),
    _StoryDecision(
      title: 'THE ANCIENT INSCRIPTION',
      story: 'A stone door is covered with an English inscription. Mira waits for your decision.',
      leftTitle: 'SOLVE THE RIDDLE',
      rightTitle: 'FORCE THE DOOR',
      leftDetail: 'Knowledge +15 • Energy -5',
      rightDetail: 'Trust -10 • Energy -10',
      leftKnowledge: 15, leftTrust: 0, leftEnergy: -5,
      rightKnowledge: 0, rightTrust: -10, rightEnergy: -10,
    ),
  ];


  final List<_StoryDecision> _finalKingdomDecisions = const [
    _StoryDecision(
      title: 'THE GUARDIAN AWAKENS',
      story: 'The Guardian blocks the golden gate. It speaks: “You have crossed every land, but can you prove your wisdom?” Mira looks to you for the final plan.',
      leftTitle: 'ANSWER THE RIDDLE',
      rightTitle: 'CHALLENGE THE GUARDIAN',
      leftDetail: 'Knowledge +15 • Trust +5',
      rightDetail: 'Energy -10 • Trust +10',
      leftKnowledge: 15, leftTrust: 5, leftEnergy: 0,
      rightKnowledge: 0, rightTrust: 10, rightEnergy: -10,
    ),
    _StoryDecision(
      title: 'THE KINGDOM IN DANGER',
      story: 'The Guardian reveals that a dark spell is draining the kingdom. You can use the ancient grammar scroll or ask the people to stand together.',
      leftTitle: 'USE THE ANCIENT SCROLL',
      rightTitle: 'UNITE THE PEOPLE',
      leftDetail: 'Knowledge +10 • Energy -5',
      rightDetail: 'Trust +15 • Energy +5',
      leftKnowledge: 10, leftTrust: 0, leftEnergy: -5,
      rightKnowledge: 0, rightTrust: 15, rightEnergy: 5,
    ),
    _StoryDecision(
      title: 'THE FINAL CHOICE',
      story: 'The golden crown appears. The Guardian asks who should protect the kingdom. Mira waits for your final decision.',
      leftTitle: 'MIRA WILL LEAD',
      rightTitle: 'SHARE THE CROWN',
      leftDetail: 'Knowledge +10 • Trust +5',
      rightDetail: 'Trust +15 • Energy +5',
      leftKnowledge: 10, leftTrust: 5, leftEnergy: 0,
      rightKnowledge: 0, rightTrust: 15, rightEnergy: 5,
    ),
  ];

  List<_StoryDecision> get _activeDecisions =>
      widget.chapterNumber == 6 ? _finalKingdomDecisions : _decisions;

  @override
  void initState() {
    super.initState();
    _knowledge = widget.knowledge;
    _trust = widget.trust;
    _energy = widget.energy;
  }

  void _choose(bool left) {
    if (_lastChoice != null) return;
    final decision = _activeDecisions[_step];
    setState(() {
      _lastChoice = left ? 'LEFT' : 'RIGHT';
      _knowledge = (_knowledge + (left ? decision.leftKnowledge : decision.rightKnowledge)).clamp(0, 100).toInt();
      _trust = (_trust + (left ? decision.leftTrust : decision.rightTrust)).clamp(0, 100).toInt();
      _energy = (_energy + (left ? decision.leftEnergy : decision.rightEnergy)).clamp(0, 100).toInt();
    });
  }

  void _continue() {
    if (_energy <= 0 || _trust <= 0 || _step == _activeDecisions.length - 1) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ResultScreen(
        correctAnswers: widget.correctAnswers,
        totalQuestions: widget.totalQuestions,
        knowledge: _knowledge,
        trust: _trust,
        energy: _energy,
        chapterNumber: widget.chapterNumber,
      )));
      return;
    }
    setState(() {
      _step++;
      _lastChoice = null;
      _dragX = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final decision = _activeDecisions[_step];
    return Scaffold(
      appBar: AppBar(title: Text(widget.chapterNumber == 6 ? 'THE FINAL KINGDOM' : 'YOUR DESTINY', style: TextStyle(fontSize: 13, letterSpacing: 1.5)), backgroundColor: const Color(0xFF101827)),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF263D58), Color(0xFF101827)])),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                Text(widget.chapterNumber == 6 ? 'FINAL KINGDOM TRIAL ${_step + 1}/${_activeDecisions.length}' : 'STORY DECISION ${_step + 1}/${_activeDecisions.length}', style: const TextStyle(color: Color(0xFFE5B65C), fontSize: 10, letterSpacing: 2, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                _StatusStrip(knowledge: _knowledge, trust: _trust, energy: _energy),
                const SizedBox(height: 20),
                GestureDetector(
                  onHorizontalDragUpdate: _lastChoice == null ? (details) => setState(() => _dragX = (_dragX + details.delta.dx).clamp(-130, 130)) : null,
                  onHorizontalDragEnd: _lastChoice == null ? (_) {
                    if (_dragX < -55) _choose(true);
                    if (_dragX > 55) _choose(false);
                    setState(() => _dragX = 0);
                  } : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    transform: Matrix4.translationValues(_dragX, 0, 0)..rotateZ(_dragX / 1100),
                    padding: const EdgeInsets.all(23),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0DFBB),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: const Color(0xFFE5B65C), width: 3),
                      boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 22, offset: Offset(0, 12))],
                    ),
                    child: Column(children: [
                      const Icon(Icons.auto_stories, size: 38, color: Color(0xFF8B6633)),
                      const SizedBox(height: 12),
                      Text(decision.title, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF64451F), fontSize: 12, letterSpacing: 1.5, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 16),
                      Text(decision.story, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF2D261D), fontSize: 17, height: 1.5)),
                      const SizedBox(height: 17),
                      Text(_lastChoice == null ? 'SWIPE LEFT OR RIGHT TO CHOOSE' : 'CHOICE RECORDED: $_lastChoice', style: const TextStyle(color: Color(0xFF8B6633), fontSize: 9, letterSpacing: 1.1, fontWeight: FontWeight.bold)),
                    ]),
                  ),
                ),
                const SizedBox(height: 18),
                Row(children: [
                  Expanded(child: _ChoiceButton(label: decision.leftTitle, detail: decision.leftDetail, icon: Icons.swipe_left, color: const Color(0xFF9A594E), onTap: _lastChoice == null ? () => _choose(true) : null)),
                  const SizedBox(width: 12),
                  Expanded(child: _ChoiceButton(label: decision.rightTitle, detail: decision.rightDetail, icon: Icons.swipe_right, color: const Color(0xFF477C72), onTap: _lastChoice == null ? () => _choose(false) : null)),
                ]),
                if (_lastChoice != null) ...[
                  const SizedBox(height: 17),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: const Color(0xFF17243B), borderRadius: BorderRadius.circular(13), border: Border.all(color: const Color(0x66E5B65C))),
                    child: Text(_energy <= 0 || _trust <= 0 ? 'Your condition is critical. The journey may end here.' : 'Mira remembers your decision. The journey changes because of you.', textAlign: TextAlign.center, style: const TextStyle(height: 1.4, color: Color(0xFFE7D5B2))),
                  ),
                  const SizedBox(height: 13),
                  SizedBox(width: double.infinity, height: 49, child: FilledButton(onPressed: _continue, style: FilledButton.styleFrom(backgroundColor: const Color(0xFFE5B65C), foregroundColor: const Color(0xFF17243B)), child: Text(_energy <= 0 || _trust <= 0 || _step == _activeDecisions.length - 1 ? 'FINISH CHAPTER' : 'NEXT DECISION'))),
                ],
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

class _StoryDecision {
  const _StoryDecision({required this.title, required this.story, required this.leftTitle, required this.rightTitle, required this.leftDetail, required this.rightDetail, required this.leftKnowledge, required this.leftTrust, required this.leftEnergy, required this.rightKnowledge, required this.rightTrust, required this.rightEnergy});
  final String title, story, leftTitle, rightTitle, leftDetail, rightDetail;
  final int leftKnowledge, leftTrust, leftEnergy, rightKnowledge, rightTrust, rightEnergy;
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({required this.label, required this.detail, required this.icon, required this.color, required this.onTap});
  final String label, detail;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: onTap == null ? .55 : 1,
    child: Material(
      color: color,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
          child: Column(children: [
            Icon(icon, color: Colors.white),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(detail, textAlign: TextAlign.center, style: const TextStyle(fontSize: 9, color: Colors.white70)),
          ]),
        ),
      ),
    ),
  );
}

class _StatusStrip extends StatelessWidget {
  const _StatusStrip({required this.knowledge, required this.trust, required this.energy});
  final int knowledge, trust, energy;
  @override
  Widget build(BuildContext context) => Row(children: [
    _MiniStatus(label: 'KNOWLEDGE', value: knowledge, color: const Color(0xFF55A5F2)),
    const SizedBox(width: 8),
    _MiniStatus(label: 'TRUST', value: trust, color: const Color(0xFF52C49A)),
    const SizedBox(width: 8),
    _MiniStatus(label: 'ENERGY', value: energy, color: const Color(0xFFE5B65C)),
  ]);
}

class _MiniStatus extends StatelessWidget {
  const _MiniStatus({required this.label, required this.value, required this.color});
  final String label;
  final int value;
  final Color color;
  @override
  Widget build(BuildContext context) => Expanded(child: Container(
    padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 7),
    decoration: BoxDecoration(color: const Color(0xFF17243B), borderRadius: BorderRadius.circular(11), border: Border.all(color: color.withOpacity(.5))),
    child: Column(children: [
      Text(label, style: const TextStyle(fontSize: 8, letterSpacing: .5, color: Colors.white60)),
      const SizedBox(height: 4),
      Text('$value', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: color)),
    ]),
  ));
}
