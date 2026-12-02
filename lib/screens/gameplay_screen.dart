import 'package:flutter/material.dart';
import '../data/game_data.dart';
import '../widgets/status_panel.dart';
import 'result_screen.dart';
import 'decision_screen.dart';

class GameplayScreen extends StatefulWidget {
  const GameplayScreen({super.key, this.chapterNumber = 1});
  final int chapterNumber;
  @override
  State<GameplayScreen> createState() => _GameplayScreenState();
}

class _GameplayScreenState extends State<GameplayScreen> {
  int index = 0;
  int knowledge = 0;
  int trust = 100;
  int energy = 100;
  int correctAnswers = 0;
  int? selected;
  bool answered = false;
  Offset dragStart = Offset.zero;

  List<Question> get questions => chapterQuestionSets[widget.chapterNumber] ?? chapterOneQuestions;
  Question get question => questions[index];

  void choose(int option) {
    if (answered) return;
    final correct = option == question.correctIndex;
    setState(() {
      selected = option;
      answered = true;
      if (correct) {
        correctAnswers++;
        knowledge = (knowledge + 10).clamp(0, 100).toInt();
        trust = (trust + 5).clamp(0, 100).toInt();
      } else {
        energy = (energy - 10).clamp(0, 100).toInt();
      }
    });
  }

  void next() {
    if (energy <= 0) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ResultScreen(
        correctAnswers: correctAnswers,
        totalQuestions: questions.length,
        knowledge: knowledge,
        trust: trust,
        energy: energy,
        chapterNumber: widget.chapterNumber,
      )));
      return;
    }
    if (index == questions.length - 1) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => DecisionScreen(
        correctAnswers: correctAnswers,
        totalQuestions: questions.length,
        knowledge: knowledge,
        trust: trust,
        energy: energy,
        chapterNumber: widget.chapterNumber,
      )));
      return;
    }
    setState(() {
      index++;
      selected = null;
      answered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 780;
    return Scaffold(
      appBar: AppBar(title: Text(chapters[widget.chapterNumber - 1].title.toUpperCase(), style: TextStyle(fontSize: 13, letterSpacing: 1.4, fontWeight: FontWeight.bold)), backgroundColor: const Color(0xFF101827)),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF263D58), Color(0xFF101827)])),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1050),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: wide
                  ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(flex: 3, child: _buildCard()), const SizedBox(width: 18), Expanded(flex: 2, child: StatusPanel(knowledge: knowledge, trust: trust, energy: energy))])
                  : Column(children: [_buildCard(), const SizedBox(height: 15), StatusPanel(knowledge: knowledge, trust: trust, energy: energy)]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCard() {
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        const Text('KNOWLEDGE CHALLENGE', style: TextStyle(color: Color(0xFFE5B65C), fontSize: 10, letterSpacing: 1.3, fontWeight: FontWeight.bold)),
        Text('QUESTION ${index + 1}/${questions.length}', style: const TextStyle(color: Color(0xFFB9C7DA), fontSize: 10)),
      ]),
      const SizedBox(height: 9),
      ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: (index + 1) / questions.length, minHeight: 5, backgroundColor: Colors.white12, color: const Color(0xFFE5B65C))),
      const SizedBox(height: 14),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 420),
        switchInCurve: Curves.easeOutBack,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, animation) => SlideTransition(position: Tween<Offset>(begin: const Offset(.18, 0), end: Offset.zero).animate(animation), child: FadeTransition(opacity: animation, child: child)),
        child: Container(
          key: ValueKey(index),
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: const Color(0xFF17243B).withOpacity(.97),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x99B28A46)),
            boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 20, offset: Offset(0, 9))],
          ),
          child: Column(children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Container(
                  width: 104,
                  height: 138,
                  color: const Color(0xFF33465D),
                  child: Image.asset('assets/characters/mira.png', fit: BoxFit.cover, alignment: Alignment.topCenter),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5), decoration: BoxDecoration(color: const Color(0xFF8E6A35), borderRadius: BorderRadius.circular(7)), child: const Text('MIRA • YOUR GUIDE', style: TextStyle(fontSize: 9, letterSpacing: 1, fontWeight: FontWeight.bold))),
                const SizedBox(height: 9),
                Text('“${question.dialogue}”', style: const TextStyle(color: Color(0xFFE7D5B2), height: 1.45, fontSize: 13, fontStyle: FontStyle.italic)),
              ])),
            ]),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 17),
              decoration: BoxDecoration(
                color: const Color(0xFFF0DFBB),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFC79B55), width: 2),
                boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 7, offset: Offset(0, 3))],
              ),
              child: Column(children: [
                const Text('COMPLETE THE TAG QUESTION', style: TextStyle(color: Color(0xFF6B4A24), fontSize: 9, letterSpacing: 1.3, fontWeight: FontWeight.bold)),
                const SizedBox(height: 9),
                Text(question.statement, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF241B13), fontSize: 25, fontWeight: FontWeight.bold)),
              ]),
            ),
            const SizedBox(height: 15),
            ...List.generate(question.options.length, (i) => Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: _AnswerTile(
                label: String.fromCharCode(65 + i),
                text: question.options[i],
                selected: selected == i,
                isCorrect: answered && i == question.correctIndex,
                isWrong: answered && selected == i && i != question.correctIndex,
                onTap: () => choose(i),
                enabled: !answered,
              ),
            )),
            if (answered) ...[
              const SizedBox(height: 5),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(color: selected == question.correctIndex ? const Color(0xFF21483F) : const Color(0xFF54353A), borderRadius: BorderRadius.circular(12), border: Border.all(color: selected == question.correctIndex ? const Color(0xFF52C49A) : const Color(0xFFE27B7B))),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(selected == question.correctIndex ? 'CORRECT ANSWER  •  KNOWLEDGE +10' : 'NOT QUITE  •  ENERGY -10', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: .7)),
                  const SizedBox(height: 6),
                  Text(question.explanation, style: const TextStyle(color: Colors.white, height: 1.45, fontSize: 12)),
                ]),
              ),
              const SizedBox(height: 13),
              SizedBox(width: double.infinity, height: 47, child: FilledButton(onPressed: next, style: FilledButton.styleFrom(backgroundColor: const Color(0xFFE5B65C), foregroundColor: const Color(0xFF17243B)), child: Text(index == questions.length - 1 || energy <= 0 ? 'CONTINUE STORY' : 'CONTINUE JOURNEY'))),
            ] else
              const Padding(padding: EdgeInsets.only(top: 5), child: Text('Choose your answer to continue the journey.', style: TextStyle(color: Color(0xFF91A2BA), fontSize: 10, fontStyle: FontStyle.italic))),
          ]),
        ),
      ),
    ]);
  }
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({required this.label, required this.text, required this.selected, required this.isCorrect, required this.isWrong, required this.onTap, required this.enabled});
  final String label;
  final String text;
  final bool selected;
  final bool isCorrect;
  final bool isWrong;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final border = isCorrect ? const Color(0xFF62C99F) : isWrong ? const Color(0xFFE27B7B) : selected ? const Color(0xFFE5B65C) : const Color(0xFF667B96);
    return Material(
      color: isCorrect ? const Color(0xFF21483F) : isWrong ? const Color(0xFF54353A) : const Color(0xFF263D58),
      borderRadius: BorderRadius.circular(11),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(11),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(11), border: Border.all(color: border, width: 1.3)),
          child: Row(children: [
            Container(width: 27, height: 27, alignment: Alignment.center, decoration: BoxDecoration(color: const Color(0xFF101827), borderRadius: BorderRadius.circular(7)), child: Text(label, style: const TextStyle(color: Color(0xFFE5B65C), fontWeight: FontWeight.bold))),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
            if (isCorrect) const Icon(Icons.check_circle, color: Color(0xFF62C99F), size: 19) else if (isWrong) const Icon(Icons.cancel, color: Color(0xFFE27B7B), size: 19),
          ]),
        ),
      ),
    );
  }
}
