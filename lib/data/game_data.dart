import 'package:flutter/material.dart';

class Chapter {
  const Chapter({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.level,
    required this.questions,
    required this.icon,
    required this.color,
    this.unlocked = false,
  });

  final int number;
  final String title;
  final String subtitle;
  final String level;
  final int questions;
  final IconData icon;
  final Color color;
  final bool unlocked;
}

const chapters = <Chapter>[
  Chapter(number: 1, title: 'The Forgotten Map', subtitle: 'A mysterious map starts your journey.', level: 'BEGINNER', questions: 8, icon: Icons.map_outlined, color: Color(0xFF4C8FCB), unlocked: true),
  Chapter(number: 2, title: 'The Whispering Forest', subtitle: 'Follow the voices hidden between the trees.', level: 'BEGINNER', questions: 10, icon: Icons.park_outlined, color: Color(0xFF4C9B78)),
  Chapter(number: 3, title: 'The Lost Kingdom', subtitle: 'Discover the ruins of an ancient kingdom.', level: 'INTERMEDIATE', questions: 10, icon: Icons.account_balance_outlined, color: Color(0xFFB98A4C)),
  Chapter(number: 4, title: 'The Hidden Cave', subtitle: 'A dangerous secret waits underground.', level: 'INTERMEDIATE', questions: 12, icon: Icons.landscape_outlined, color: Color(0xFF8B78C5)),
  Chapter(number: 5, title: 'The Ancient Temple', subtitle: 'Solve the temple guardians’ riddles.', level: 'ADVANCED', questions: 12, icon: Icons.temple_buddhist_outlined, color: Color(0xFFC17B59)),
  Chapter(number: 6, title: 'The Final Destiny', subtitle: 'Face the final test of your knowledge.', level: 'EXPERT', questions: 15, icon: Icons.auto_awesome, color: Color(0xFFD2A84E)),
];

class Question {
  const Question({
    required this.statement,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.dialogue = 'Let’s see if you can solve this, explorer.',
  });

  final String statement;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String dialogue;
}

const chapterOneQuestions = <Question>[
  Question(statement: 'You are ready, ...?', options: ['Are you?', 'Aren’t you?', 'Don’t you?'], correctIndex: 1, explanation: 'The main clause is positive and uses “are”, so the tag is negative: “aren’t you?”.'),
  Question(statement: 'She is your sister, ...?', options: ['is she?', 'doesn’t she?', 'isn’t she?'], correctIndex: 2, explanation: 'The sentence uses “is” in a positive statement. The tag uses its negative form, “isn’t”.', dialogue: 'Look at the sentence carefully. Which helping verb does it use?'),
  Question(statement: 'They are not late, ...?', options: ['are they?', 'aren’t they?', 'do they?'], correctIndex: 0, explanation: 'The main clause is negative (“are not”), so the tag is positive: “are they?”.'),
  Question(statement: 'He is a brave explorer, ...?', options: ['does he?', 'isn’t he?', 'is he?'], correctIndex: 1, explanation: 'A positive statement with “is” takes the negative tag “isn’t he?”.'),
  Question(statement: 'We are friends, ...?', options: ['aren’t we?', 'are we?', 'don’t we?'], correctIndex: 0, explanation: 'The positive statement uses “are”; the negative tag is “aren’t we?”.'),
  Question(statement: 'I am your guide, ...?', options: ['am I?', 'aren’t I?', 'isn’t I?'], correctIndex: 1, explanation: 'The conventional tag question for “I am” is “aren’t I?”.'),
  Question(statement: 'The map is not old, ...?', options: ['is it?', 'isn’t it?', 'does it?'], correctIndex: 0, explanation: 'The main clause is negative, so use a positive tag: “is it?”.'),
  Question(statement: 'Mira is helpful, ...?', options: ['doesn’t she?', 'is she?', 'isn’t she?'], correctIndex: 2, explanation: 'The positive statement uses “is”, so the tag is “isn’t she?”.'),
];
