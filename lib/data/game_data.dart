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
  Chapter(number: 2, title: 'The Whispering Forest', subtitle: 'Positive and negative statements • forest trail.', level: 'BEGINNER', questions: 8, icon: Icons.park_outlined, color: Color(0xFF4C9B78)),
  Chapter(number: 3, title: 'The Lost Kingdom', subtitle: 'Auxiliary verbs • explore the forgotten halls.', level: 'INTERMEDIATE', questions: 8, icon: Icons.account_balance_outlined, color: Color(0xFFB98A4C)),
  Chapter(number: 4, title: 'The Hidden Cave', subtitle: 'Modal verbs • uncover the cave mystery.', level: 'INTERMEDIATE', questions: 8, icon: Icons.landscape_outlined, color: Color(0xFF8B78C5)),
  Chapter(number: 5, title: 'The Ancient Temple', subtitle: 'Imperatives and special tags • face the temple trials.', level: 'ADVANCED', questions: 8, icon: Icons.temple_buddhist_outlined, color: Color(0xFFC17B59)),
  Chapter(number: 6, title: 'The Final Kingdom', subtitle: 'Mixed Tag Questions • face the Guardian and restore the kingdom.', level: 'FINAL BOSS', questions: 8, icon: Icons.castle_outlined, color: Color(0xFFD2A84E)),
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


// Chapter-specific question banks. Each chapter has a distinct Tag Questions focus.
const chapterTwoQuestions = <Question>[
  Question(statement: 'The forest is beautiful, ...?', options: ['is it?', 'isn’t it?', 'does it?'], correctIndex: 1, explanation: 'A positive statement with “is” takes the negative tag “isn’t it?”.'),
  Question(statement: 'The trees are not dangerous, ...?', options: ['are they?', 'aren’t they?', 'do they?'], correctIndex: 0, explanation: 'The statement is negative, so the tag is positive: “are they?”.'),
  Question(statement: 'Mira likes this path, ...?', options: ['does she?', 'doesn’t she?', 'isn’t she?'], correctIndex: 1, explanation: '“Likes” is present simple with she. Use “doesn’t” in the tag.'),
  Question(statement: 'The birds sing every morning, ...?', options: ['don’t they?', 'aren’t they?', 'do they?'], correctIndex: 0, explanation: 'The subject “birds” is plural and the positive verb is present simple: “don’t they?”.'),
  Question(statement: 'You do not hear the whisper, ...?', options: ['don’t you?', 'do you?', 'are you?'], correctIndex: 1, explanation: 'A negative clause with “do not” takes the positive tag “do you?”.'),
  Question(statement: 'He walks through the forest, ...?', options: ['does he?', 'isn’t he?', 'doesn’t he?'], correctIndex: 2, explanation: 'Positive present simple with he uses “doesn’t he?”.'),
  Question(statement: 'They found the old path, ...?', options: ['didn’t they?', 'don’t they?', 'weren’t they?'], correctIndex: 0, explanation: '“Found” is past simple. The tag uses “didn’t”.'),
  Question(statement: 'The guide did not get lost, ...?', options: ['didn’t he?', 'did he?', 'does he?'], correctIndex: 1, explanation: 'A negative past simple statement takes the positive tag “did he?”.'),
];

const chapterThreeQuestions = <Question>[
  Question(statement: 'The castle is very old, ...?', options: ['does it?', 'isn’t it?', 'wasn’t it?'], correctIndex: 1, explanation: 'The auxiliary “is” is repeated in its negative form: “isn’t it?”.'),
  Question(statement: 'The guards were sleeping, ...?', options: ['weren’t they?', 'didn’t they?', 'were they?'], correctIndex: 0, explanation: 'Past continuous uses “were”; the positive clause takes “weren’t they?”.'),
  Question(statement: 'The queen has arrived, ...?', options: ['has she?', 'hasn’t she?', 'doesn’t she?'], correctIndex: 1, explanation: 'Present perfect uses “has”. A positive clause takes “hasn’t she?”.'),
  Question(statement: 'The doors have not opened, ...?', options: ['haven’t they?', 'have they?', 'do they?'], correctIndex: 1, explanation: 'The main clause is negative, so use the positive tag “have they?”.'),
  Question(statement: 'The knight was brave, ...?', options: ['wasn’t he?', 'didn’t he?', 'was he?'], correctIndex: 0, explanation: 'A positive past statement with “was” takes “wasn’t he?”.'),
  Question(statement: 'The servants are waiting, ...?', options: ['do they?', 'aren’t they?', 'are they?'], correctIndex: 1, explanation: 'Present continuous uses “are”; the tag is “aren’t they?”.'),
  Question(statement: 'Mira did not see the symbol, ...?', options: ['didn’t she?', 'does she?', 'did she?'], correctIndex: 2, explanation: 'A negative past simple clause takes a positive tag: “did she?”.'),
  Question(statement: 'The king has a secret, ...?', options: ['hasn’t he?', 'doesn’t he?', 'isn’t he?'], correctIndex: 1, explanation: 'Here “has” expresses possession in the present simple, so use “doesn’t he?”.'),
];

const chapterFourQuestions = <Question>[
  Question(statement: 'You can solve this puzzle, ...?', options: ['can you?', 'can’t you?', 'don’t you?'], correctIndex: 1, explanation: 'The positive clause uses modal “can”; its negative tag is “can’t you?”.'),
  Question(statement: 'She will join our journey, ...?', options: ['won’t she?', 'will she?', 'doesn’t she?'], correctIndex: 0, explanation: 'A positive clause with “will” takes “won’t she?”.'),
  Question(statement: 'They should not enter the room, ...?', options: ['shouldn’t they?', 'should they?', 'do they?'], correctIndex: 1, explanation: 'A negative clause with “should not” takes the positive tag “should they?”.'),
  Question(statement: 'We must protect the library, ...?', options: ['mustn’t we?', 'must we?', 'don’t we?'], correctIndex: 0, explanation: 'The positive clause with “must” takes the negative tag “mustn’t we?”.'),
  Question(statement: 'He could not open the gate, ...?', options: ['couldn’t he?', 'could he?', 'did he?'], correctIndex: 1, explanation: 'The negative modal clause takes the positive tag “could he?”.'),
  Question(statement: 'You would help Mira, ...?', options: ['would you?', 'wouldn’t you?', 'won’t you?'], correctIndex: 1, explanation: 'A positive clause with “would” takes “wouldn’t you?”.'),
  Question(statement: 'The spell might work, ...?', options: ['might it?', 'mightn’t it?', 'doesn’t it?'], correctIndex: 1, explanation: 'A positive clause with modal “might” takes the negative tag “mightn’t it?”.'),
  Question(statement: 'We ought to be careful, ...?', options: ['oughtn’t we?', 'ought we?', 'should we?'], correctIndex: 0, explanation: '“Ought to” is echoed by “oughtn’t” in the negative tag.'),
];

const chapterFiveQuestions = <Question>[
  Question(statement: 'Open the ancient book, ...?', options: ['do you?', 'will you?', 'shall we?'], correctIndex: 1, explanation: 'Imperative requests commonly take the tag “will you?”.'),
  Question(statement: 'Please do not touch the crystal, ...?', options: ['will you?', 'do you?', 'won’t you?'], correctIndex: 0, explanation: 'A negative imperative commonly takes “will you?”.'),
  Question(statement: 'Let’s explore the temple, ...?', options: ['will we?', 'shall we?', 'do we?'], correctIndex: 1, explanation: 'The usual tag after “Let’s” is “shall we?”.'),
  Question(statement: 'Don’t be afraid, ...?', options: ['do you?', 'will you?', 'shall we?'], correctIndex: 1, explanation: 'A negative imperative takes “will you?”.'),
  Question(statement: 'Nobody entered the temple, ...?', options: ['did they?', 'didn’t they?', 'did he?'], correctIndex: 0, explanation: '“Nobody” has a negative meaning, so use a positive tag. The pronoun is usually “they”.'),
  Question(statement: 'Everyone is ready, ...?', options: ['is he?', 'aren’t they?', 'isn’t everyone?'], correctIndex: 1, explanation: '“Everyone” takes the pronoun “they” in the tag: “aren’t they?”.'),
  Question(statement: 'Nothing happened here, ...?', options: ['did it?', 'didn’t it?', 'does it?'], correctIndex: 0, explanation: '“Nothing” is negative in meaning, so the tag is positive: “did it?”.'),
  Question(statement: 'I am late, ...?', options: ['am I?', 'aren’t I?', 'isn’t I?'], correctIndex: 1, explanation: 'The conventional tag for “I am” is “aren’t I?”.'),
];

const chapterSixQuestions = <Question>[
  Question(statement: 'The heroes have returned, ...?', options: ['haven’t they?', 'have they?', 'didn’t they?'], correctIndex: 0, explanation: 'Present perfect “have returned” takes “haven’t they?”.'),
  Question(statement: 'Mira cannot see the tower, ...?', options: ['can’t she?', 'can she?', 'does she?'], correctIndex: 1, explanation: 'A negative modal clause takes a positive tag: “can she?”.'),
  Question(statement: 'The dragon flies at night, ...?', options: ['doesn’t it?', 'isn’t it?', 'does it?'], correctIndex: 0, explanation: 'Present simple with “flies” uses “doesn’t it?”.'),
  Question(statement: 'Let’s protect the kingdom, ...?', options: ['will we?', 'shall we?', 'do we?'], correctIndex: 1, explanation: '“Let’s” is followed by “shall we?”.'),
  Question(statement: 'There is a secret passage, ...?', options: ['isn’t there?', 'is there?', 'doesn’t it?'], correctIndex: 0, explanation: 'With “there is”, repeat “there” in the tag: “isn’t there?”.'),
  Question(statement: 'Nobody can defeat the guardian, ...?', options: ['can’t they?', 'can they?', 'can he?'], correctIndex: 1, explanation: '“Nobody” is negative in meaning, so use a positive tag “can they?”.'),
  Question(statement: 'You remember the prophecy, ...?', options: ['do you?', 'don’t you?', 'aren’t you?'], correctIndex: 1, explanation: 'A positive present simple clause with “you” takes “don’t you?”.'),
  Question(statement: 'The kingdom was never forgotten, ...?', options: ['was it?', 'wasn’t it?', 'did it?'], correctIndex: 0, explanation: '“Never” makes the clause negative, so use the positive tag “was it?”.', dialogue: 'This is the final grammar trial. Remember: a negative meaning takes a positive tag!'),
];

const Map<int, List<Question>> chapterQuestionSets = {
  1: chapterOneQuestions,
  2: chapterTwoQuestions,
  3: chapterThreeQuestions,
  4: chapterFourQuestions,
  5: chapterFiveQuestions,
  6: chapterSixQuestions,
};
