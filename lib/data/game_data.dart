import 'package:flutter/material.dart';

class Chapter {
  const Chapter({
    required this.number,
    required this.title,
    required this.regionName,
    required this.subtitle,
    required this.goal,
    required this.princessClue,
    required this.nextHook,
    required this.allyName,
    required this.allyRole,
    required this.allyJoinReason,
    required this.decisionPrompt,
    required this.safeChoiceLabel,
    required this.safeChoiceOutcome,
    required this.riskyChoiceLabel,
    required this.riskyChoiceOutcome,
    required this.level,
    required this.icon,
    required this.color,
    this.unlocked = false,
  });

  final int number;
  final String title;
  final String regionName;
  final String subtitle;
  final String goal;
  final String princessClue;
  final String nextHook;
  final String allyName;
  final String allyRole;
  final String allyJoinReason;
  final String decisionPrompt;
  final String safeChoiceLabel;
  final String safeChoiceOutcome;
  final String riskyChoiceLabel;
  final String riskyChoiceOutcome;
  final String level;
  final IconData icon;
  final Color color;
  final bool unlocked;
}

const chapters = <Chapter>[
  Chapter(
    number: 1,
    title: 'The Muted Harbor',
    regionName: 'Region I • The Muted Harbor',
    subtitle: 'Break the fog seal & earn Captain Bram’s trust.',
    goal: 'Stabilize the harbor wind-seals and uncover where Princess Elara sailed.',
    princessClue: 'A royal skiff bearing Princess Elara’s crest docked here three nights ago before heading toward the Whispering Woods.',
    nextHook: 'With the fog lifted, Captain Bram boards your expedition toward the Whispering Woods.',
    allyName: 'Captain Bram',
    allyRole: 'Harbor Master',
    allyJoinReason: 'Owes you a debt for saving his stranded crew and wants to ensure the Princess is safe.',
    decisionPrompt: 'The fog clears, revealing both a drifting supply barge and a fast royal scout trail. How do you proceed with Bram?',
    safeChoiceLabel: 'Secure the crew barge first, then track the royal crest',
    safeChoiceOutcome: 'Bram’s crew cheers! Trust rises and Bram hands you the Princess’s harbor log.',
    riskyChoiceLabel: 'Abandon the harbor logs and rush blindly into the dark marsh',
    riskyChoiceOutcome: 'You lose the trail in the blinding marsh fog and fall into a sunken trench.',
    level: 'REGION 1 • BASIC',
    icon: Icons.sailing_outlined,
    color: Color(0xFF4C8FCB),
    unlocked: true,
  ),
  Chapter(
    number: 2,
    title: 'The Whispering Woods',
    regionName: 'Region II • The Whispering Woods',
    subtitle: 'Calm the forest echoes with Bram & meet Lyra.',
    goal: 'Unravel the forest illusions and find the sanctuary where the Princess hid.',
    princessClue: 'Lyra confirms Princess Elara passed through the canopy sanctuary, carrying a broken royal seal toward the Iron Bastion.',
    nextHook: 'Guided by Lyra’s forest compass, your party marches toward the smoking towers of the Iron Bastion.',
    allyName: 'Lyra',
    allyRole: 'Forest Seer',
    allyJoinReason: 'Shares your goal of protecting the realm and knows the secret paths the Princess used.',
    decisionPrompt: 'Two forest paths appear: a quiet lantern trail marked by Lyra, or a shortcut echoing with royal voices.',
    safeChoiceLabel: 'Follow Lyra’s lantern markers through the ancient roots',
    safeChoiceOutcome: 'The whispers fade. Lyra joins your party and reveals the Princess’s hidden cloak.',
    riskyChoiceLabel: 'Chase the phantom voices off the marked trail',
    riskyChoiceOutcome: 'The shifting woods close behind you, trapping the party in an endless illusion loop.',
    level: 'REGION 2 • PRESENT & PAST',
    icon: Icons.park_outlined,
    color: Color(0xFF4C9B78),
  ),
  Chapter(
    number: 3,
    title: 'The Iron Bastion',
    regionName: 'Region III • The Iron Bastion',
    subtitle: 'Prevent a core meltdown & unite with Commander Kael.',
    goal: 'Lock the fortress pressure-seals and learn why the Princess fled the capital.',
    princessClue: 'Commander Kael reveals the Princess discovered a fractured oath inside the Sunken Archive and went there to mend it alone.',
    nextHook: 'With Bram, Lyra, and Kael at your side, the sealed gates of the Sunken Archive finally open.',
    allyName: 'Commander Kael',
    allyRole: 'Bastion Engineer',
    allyJoinReason: 'Owes you his life and his workers’ safety after you stabilized the bastion core.',
    decisionPrompt: 'The bastion core is stable, but one valve still hisses near the workers’ hall while the upper gate opens.',
    safeChoiceLabel: 'Vent the pressure safely with Kael before ascending',
    safeChoiceOutcome: 'The workers are saved! Kael pledges his hammer and joins your quest for the Princess.',
    riskyChoiceLabel: 'Force the upper gate open while pressure is still critical',
    riskyChoiceOutcome: 'A steam blast collapses the bridge, cutting off your route to the Archive.',
    level: 'REGION 3 • MODALS & PERFECT',
    icon: Icons.shield_outlined,
    color: Color(0xFFB98A4C),
  ),
  Chapter(
    number: 4,
    title: 'The Sunken Archive',
    regionName: 'Region IV • The Sunken Archive',
    subtitle: 'Unite all allies, find Princess Elara & restore the Empire.',
    goal: 'Complete the Grand Oath Seals with your allies to rescue Princess Elara and save the Empire.',
    princessClue: 'Standing beside the Grand Seal, Princess Elara greets you and Mira—ready to bind the Empire’s future together.',
    nextHook: 'With every seal locked and the heir restored, light returns across all four regions of the Empire.',
    allyName: 'Princess Elara',
    allyRole: 'Heir to the Throne',
    allyJoinReason: 'Unites with your party to rebuild the fragile Empire through truth and trust.',
    decisionPrompt: 'The Grand Seal trembles before Princess Elara. How will you anchor the Empire’s final tag-spell?',
    safeChoiceLabel: 'Channel the spell together with Mira, Bram, Lyra, and Kael',
    safeChoiceOutcome: 'Your combined trust stabilizes the Grand Seal and restores the Empire!',
    riskyChoiceLabel: 'Try to absorb the unstable Grand Seal alone without your allies',
    riskyChoiceOutcome: 'The ancient magic overwhelms you, shattering the floor beneath the Archive.',
    level: 'REGION 4 • GRAND FINALE',
    icon: Icons.castle_outlined,
    color: Color(0xFFD2A84E),
  ),
];

class Question {
  const Question({
    required this.speaker,
    required this.speakerRole,
    required this.dialogue,
    required this.statement,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.clue,
    this.isRouteChoice = false,
    this.wrongRouteReason,
  });

  final String speaker;
  final String speakerRole;
  final String dialogue;
  final String statement;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String clue;
  final bool isRouteChoice;
  final String? wrongRouteReason;
}

const chapterOneQuestions = <Question>[
  Question(
    speaker: 'Mira',
    speakerRole: 'Your Guide',
    dialogue: 'Welcome to the Empire’s edge, traveler. Our Princess has vanished, and the seals are breaking. You are ready to cast tag-magic, ...?',
    statement: 'You are ready, ...?',
    options: ['Are you?', 'Aren’t you?'],
    correctIndex: 1,
    explanation: 'Positive statement with “are” uses the negative tag “aren’t you?”.',
    clue: 'Your first tag-seal glows blue, steady and warm.',
  ),
  Question(
    speaker: 'Captain Bram',
    speakerRole: 'Harbor Master',
    dialogue: 'Halt! Thick magic-fog blocks every ship here. Mira says you can read the wind-seals—she is your guide, ...?',
    statement: 'She is your guide, ...?',
    options: ['Doesn’t she?', 'Isn’t she?'],
    correctIndex: 1,
    explanation: 'Positive “is” takes the negative tag “isn’t she?”.',
    clue: 'Bram lowers his spear and gestures toward the pier.',
  ),
  Question(
    speaker: 'Captain Bram',
    speakerRole: 'Harbor Master',
    dialogue: 'Three nights ago, a royal boat slipped past in the dark. My sailors are not lying about the royal crest, ...?',
    statement: 'They are not lying, ...?',
    options: ['Are they?', 'Aren’t they?'],
    correctIndex: 0,
    explanation: 'Negative statement (“are not”) takes the positive tag “are they?”.',
    clue: 'You find a damp ribbon with Princess Elara’s emblem.',
  ),
  Question(
    speaker: 'Mira',
    speakerRole: 'Your Guide',
    dialogue: 'Watch the pier! Two buoys flash in the mist. Choose the true seal to keep us on the safe dock—the left buoy is not safe, ...?',
    statement: 'The left buoy is not safe, ...?',
    options: ['Is it?', 'Isn’t it?'],
    correctIndex: 0,
    explanation: 'Negative “is not” requires the positive tag “is it?”.',
    clue: 'You step onto the sturdy pier while the left dock sinks into the fog!',
    isRouteChoice: true,
    wrongRouteReason: 'Wrong path! You stepped onto the rotted dock and plunged into the freezing harbor fog.',
  ),
  Question(
    speaker: 'Mira',
    speakerRole: 'Your Guide',
    dialogue: 'Bram is starting to believe us! He is a loyal captain, ...?',
    statement: 'He is a loyal captain, ...?',
    options: ['Does he?', 'Isn’t he?'],
    correctIndex: 1,
    explanation: 'Positive “is” takes “isn’t he?”.',
    clue: 'Bram nods proudly and unlocks the harbor lighthouse.',
  ),
  Question(
    speaker: 'Captain Bram',
    speakerRole: 'Harbor Master',
    dialogue: 'If we work together, we can break the main fog barrier. We are allies now, ...?',
    statement: 'We are allies now, ...?',
    options: ['Aren’t we?', 'Are we?'],
    correctIndex: 0,
    explanation: 'Positive “are” takes “aren’t we?”.',
    clue: 'The lighthouse beam cuts straight through the dark mist.',
  ),
  Question(
    speaker: 'Mira',
    speakerRole: 'Your Guide',
    dialogue: 'One last lock on the harbor gate! Remember the special rule for “I am”—I am right beside you, ...?',
    statement: 'I am right beside you, ...?',
    options: ['Am I?', 'Aren’t I?'],
    correctIndex: 1,
    explanation: '“I am” always uses “aren’t I?” in standard tag questions.',
    clue: 'The harbor gate swings open toward the Whispering Woods!',
  ),
];

const chapterTwoQuestions = <Question>[
  Question(
    speaker: 'Captain Bram',
    speakerRole: 'Ally • Harbor Master',
    dialogue: 'Blimey, these trees talk! Stay sharp, traveler—the forest is full of tricks, ...?',
    statement: 'The forest is full of tricks, ...?',
    options: ['Is it?', 'Isn’t it?'],
    correctIndex: 1,
    explanation: 'Positive “is” takes the negative tag “isn’t it?”.',
    clue: 'Bram’s lantern wards off the creeping shadows.',
  ),
  Question(
    speaker: 'Lyra',
    speakerRole: 'Forest Seer',
    dialogue: 'Step softly, outsiders. The ancient trees do not harm pure hearts, ...?',
    statement: 'The trees do not harm pure hearts, ...?',
    options: ['Don’t they?', 'Do they?'],
    correctIndex: 1,
    explanation: 'Negative present simple (“do not”) takes the positive tag “do they?”.',
    clue: 'Lyra steps from behind a silver oak to greet your party.',
  ),
  Question(
    speaker: 'Lyra',
    speakerRole: 'Forest Seer',
    dialogue: 'A young Princess rested here two days ago. Mira knows the royal seal well, ...?',
    statement: 'Mira knows the royal seal well, ...?',
    options: ['Does she?', 'Doesn’t she?'],
    correctIndex: 1,
    explanation: 'Present simple “knows” with “she” uses “doesn’t she?”.',
    clue: 'Lyra shows you a healing balm left behind by Princess Elara.',
  ),
  Question(
    speaker: 'Mira',
    speakerRole: 'Your Guide',
    dialogue: 'The trail splits into thorns and moss! Lyra whispers: “The Princess did not take the thorny road, ...?”',
    statement: 'She did not take the thorny road, ...?',
    options: ['Didn’t she?', 'Did she?'],
    correctIndex: 1,
    explanation: 'Negative past simple (“did not”) takes the positive tag “did she?”.',
    clue: 'You take the mossy trail safely while thorns snap shut behind you!',
    isRouteChoice: true,
    wrongRouteReason: 'Wrong path! You marched into the cursed thorn maze and lost your way in the Whispering Woods.',
  ),
  Question(
    speaker: 'Captain Bram',
    speakerRole: 'Ally • Harbor Master',
    dialogue: 'Look at those tracks! Royal guards searched this clearing yesterday, ...?',
    statement: 'Royal guards searched this clearing, ...?',
    options: ['Didn’t they?', 'Don’t they?'],
    correctIndex: 0,
    explanation: 'Past simple “searched” uses “didn’t they?”.',
    clue: 'You realize someone inside the capital is chasing the Princess too.',
  ),
  Question(
    speaker: 'Lyra',
    speakerRole: 'Forest Seer',
    dialogue: 'The Princess headed toward the Iron Bastion to seek help. You will protect her from traitors, ...?',
    statement: 'You will protect her, ...?',
    options: ['Will you?', 'Won’t you?'],
    correctIndex: 1,
    explanation: 'Positive future “will” takes “won’t you?”.',
    clue: 'Lyra smiles and decides to join your expedition.',
  ),
  Question(
    speaker: 'Mira',
    speakerRole: 'Your Guide',
    dialogue: 'Seal the forest exit behind us so pursuers cannot follow! The spirits helped us today, ...?',
    statement: 'The spirits helped us today, ...?',
    options: ['Didn’t they?', 'Did they?'],
    correctIndex: 0,
    explanation: 'Positive past simple “helped” uses “didn’t they?”.',
    clue: 'Vines weave a protective wall behind your party.',
  ),
];

const chapterThreeQuestions = <Question>[
  Question(
    speaker: 'Commander Kael',
    speakerRole: 'Bastion Engineer',
    dialogue: 'Keep back from the boiler! The fortress core is overheating, ...?',
    statement: 'The fortress core is overheating, ...?',
    options: ['Is it?', 'Isn’t it?'],
    correctIndex: 1,
    explanation: 'Positive “is” takes “isn’t it?”.',
    clue: 'Kael notices your tag-magic cooling the outer pipes.',
  ),
  Question(
    speaker: 'Lyra',
    speakerRole: 'Ally • Forest Seer',
    dialogue: 'The workers look exhausted, Kael. They have worked all night without rest, ...?',
    statement: 'They have worked all night, ...?',
    options: ['Have they?', 'Haven’t they?'],
    correctIndex: 1,
    explanation: 'Present perfect “have worked” takes “haven’t they?”.',
    clue: 'The workers step back to safety as you take over the seal.',
  ),
  Question(
    speaker: 'Commander Kael',
    speakerRole: 'Bastion Engineer',
    dialogue: 'Princess Elara was here this morning! She said we must not open the lower vault to the corrupt council, ...?',
    statement: 'We must not open the vault, ...?',
    options: ['Mustn’t we?', 'Must we?'],
    correctIndex: 1,
    explanation: 'Negative modal “must not” takes the positive tag “must we?”.',
    clue: 'Kael realizes you are truly on the Princess’s side.',
  ),
  Question(
    speaker: 'Captain Bram',
    speakerRole: 'Ally • Harbor Master',
    dialogue: 'Two tunnels lead to the main valve! Kael shouts: “You shouldn’t pull the red lever, ...?”',
    statement: 'You shouldn’t pull the red lever, ...?',
    options: ['Shouldn’t you?', 'Should you?'],
    correctIndex: 1,
    explanation: 'Negative “shouldn’t” requires the positive tag “should you?”.',
    clue: 'You pull the brass lever instead, releasing pressure safely!',
    isRouteChoice: true,
    wrongRouteReason: 'Wrong path! Pulling the red lever triggered an emergency lockdown and trapped your party in steam.',
  ),
  Question(
    speaker: 'Mira',
    speakerRole: 'Your Guide',
    dialogue: 'Almost steady! You can lock the main turbine seal now, ...?',
    statement: 'You can lock the main seal, ...?',
    options: ['Can you?', 'Can’t you?'],
    correctIndex: 1,
    explanation: 'Positive modal “can” takes “can’t you?”.',
    clue: 'The roaring turbine settles into a calm, steady hum.',
  ),
  Question(
    speaker: 'Commander Kael',
    speakerRole: 'Bastion Engineer',
    dialogue: 'You saved my crew and my fortress. A man of iron never forgets a debt—you would let me join you, ...?',
    statement: 'You would let me join you, ...?',
    options: ['Would you?', 'Wouldn’t you?'],
    correctIndex: 1,
    explanation: 'Positive “would” takes “wouldn’t you?”.',
    clue: 'Commander Kael joins your party with heavy siege keys.',
  ),
  Question(
    speaker: 'Lyra',
    speakerRole: 'Ally • Forest Seer',
    dialogue: 'The secret lift to the Sunken Archive is unlocked! Let’s descend together, ...?',
    statement: 'Let’s descend together, ...?',
    options: ['Will we?', 'Shall we?'],
    correctIndex: 1,
    explanation: 'Suggestions starting with “Let’s” use “shall we?”.',
    clue: 'Your four-person party descends toward the heart of the Empire.',
  ),
];

const chapterFourQuestions = <Question>[
  Question(
    speaker: 'Princess Elara',
    speakerRole: 'Heir to the Throne',
    dialogue: 'Mira! And brave travelers! You came all this way across the Empire—nobody abandoned the throne, ...?',
    statement: 'Nobody abandoned the throne, ...?',
    options: ['Did they?', 'Didn’t they?'],
    correctIndex: 0,
    explanation: '“Nobody” carries a negative meaning, so use the positive tag “did they?”.',
    clue: 'Princess Elara stands beside the cracked Grand Seal of the Empire.',
  ),
  Question(
    speaker: 'Commander Kael',
    speakerRole: 'Ally • Bastion Engineer',
    dialogue: 'Look at the pillars! Everyone is ready to hold the chamber walls, ...?',
    statement: 'Everyone is ready, ...?',
    options: ['Isn’t he?', 'Aren’t they?'],
    correctIndex: 1,
    explanation: '“Everyone” refers to people in general and takes “aren’t they?”.',
    clue: 'Bram, Lyra, and Kael brace the trembling stone pillars.',
  ),
  Question(
    speaker: 'Princess Elara',
    speakerRole: 'Heir to the Throne',
    dialogue: 'The Empire grew weak because rulers broke their promises. Nothing can heal a realm without trust, ...?',
    statement: 'Nothing can heal a realm without trust, ...?',
    options: ['Can it?', 'Can’t it?'],
    correctIndex: 0,
    explanation: '“Nothing” is negative in meaning, so use the positive tag “can it?”.',
    clue: 'The Grand Seal resonates with your party’s shared bond.',
  ),
  Question(
    speaker: 'Mira',
    speakerRole: 'Your Guide',
    dialogue: 'Careful! Two rune circles appear beneath the altar. Step only on the true oath—do not step on the shadow rune, ...?',
    statement: 'Do not step on the shadow rune, ...?',
    options: ['Won’t you?', 'Will you?'],
    correctIndex: 1,
    explanation: 'Negative imperatives use “will you?”.',
    clue: 'You step onto the golden oath circle right beside Princess Elara!',
    isRouteChoice: true,
    wrongRouteReason: 'Wrong path! Stepping onto the shadow rune reversed the Grand Seal and cast the party out of the Archive.',
  ),
  Question(
    speaker: 'Lyra',
    speakerRole: 'Ally • Forest Seer',
    dialogue: 'The four regional seals are answering! There is hope for the Empire again, ...?',
    statement: 'There is hope for the Empire, ...?',
    options: ['Isn’t there?', 'Is there?'],
    correctIndex: 0,
    explanation: 'With “there is”, repeat “there” in the negative tag: “isn’t there?”.',
    clue: 'Beams of light from all four regions converge on the altar.',
  ),
  Question(
    speaker: 'Captain Bram',
    speakerRole: 'Ally • Harbor Master',
    dialogue: 'Cast the final word, friend! The Empire was never truly lost, ...?',
    statement: 'The Empire was never truly lost, ...?',
    options: ['Was it?', 'Wasn’t it?'],
    correctIndex: 0,
    explanation: '“Never” makes the clause negative, so use the positive tag “was it?”.',
    clue: 'The Grand Seal locks whole! Now make your final pledge with the Princess.',
  ),
];

const Map<int, List<Question>> chapterQuestionSets = {
  1: chapterOneQuestions,
  2: chapterTwoQuestions,
  3: chapterThreeQuestions,
  4: chapterFourQuestions,
};