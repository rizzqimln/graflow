import { readFile, writeFile } from 'node:fs/promises';

const expansionPath = new URL('../src/lib/curriculumExpansion.json', import.meta.url);
const seedPath = new URL('../supabase/seed.sql', import.meta.url);
const marker = '-- Generated CEFR expansion. Source: src/lib/curriculumExpansion.json.';
const sections = ['grammar', 'reading', 'vocabulary', 'writing'];
const levels = ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'];
const levelDetails = {
  A1: { difficulty: 'Beginner', weight: 1.0, minutes: 6 },
  A2: { difficulty: 'Beginner', weight: 1.0, minutes: 7 },
  B1: { difficulty: 'Intermediate', weight: 1.5, minutes: 8 },
  B2: { difficulty: 'Intermediate', weight: 1.5, minutes: 9 },
  C1: { difficulty: 'Advanced', weight: 2.0, minutes: 10 },
  C2: { difficulty: 'Advanced', weight: 2.0, minutes: 12 },
};
const legacyLevels = [
  ['beg-1', 'A1'], ['beg-2', 'A1'], ['beg-3', 'A1'],
  ['beg-4', 'A2'], ['beg-5', 'A2'], ['grammar-everyday-1', 'A2'],
  ['int-1', 'B1'], ['int-2', 'B1'], ['int-3', 'B1'],
  ['int-4', 'B2'], ['int-5', 'B2'], ['grammar-everyday-2', 'B2'],
  ['adv-1', 'C1'], ['adv-2', 'C1'], ['adv-3', 'C2'],
  ['read-1', 'A1'], ['read-2', 'A2'], ['read-3', 'B1'],
  ['reading-everyday-1', 'B2'], ['reading-everyday-2', 'C1'],
  ['vocab-1', 'A1'], ['vocab-2', 'A2'], ['vocab-3', 'B1'],
  ['vocabulary-everyday-1', 'B2'], ['vocabulary-everyday-2', 'C1'],
  ['write-1', 'A1'], ['write-2', 'A2'], ['write-3', 'B1'],
  ['writing-everyday-1', 'B2'], ['writing-everyday-2', 'C1'],
];

const distractionRules = {
  grammar: [
    'Every English sentence uses the same word order and verb form.',
    'Grammar choices can be ignored whenever the general meaning is clear.',
    'Longer sentences are always more accurate than shorter sentences.',
  ],
  reading: [
    'One detail can replace evidence from the whole passage.',
    'A reader may add facts that the text does not state or support.',
    'The writer’s purpose never affects how details should be read.',
  ],
  vocabulary: [
    'Every synonym fits the same sentence equally well.',
    'A word should always be translated directly without checking context.',
    'A dictionary gives only one meaning for each word.',
  ],
  writing: [
    'Readers should infer the intended order without clear connections.',
    'Every claim is stronger when it has no limits or qualifications.',
    'Longer sentences are always clearer than concise ones.',
  ],
};

function sqlString(value) {
  return "'" + String(value).replaceAll("'", "''") + "'";
}

function jsonb(value) {
  return '$json$' + JSON.stringify(value) + '$json$::jsonb';
}

function buildQuestions(topic, slug, section) {
  const ruleChoices = [topic.summary, ...distractionRules[section]];
  return [
    {
      id: slug + '-q1',
      prompt: 'Which sentence best applies ' + topic.title + '?',
      options: [topic.correct, topic.incorrect],
      correctIndex: 0,
      explanation: topic.summary,
    },
    {
      id: slug + '-q2',
      prompt: 'Which statement describes the focus of ' + topic.title + '?',
      options: ruleChoices,
      correctIndex: 0,
      explanation: topic.summary,
    },
    {
      id: slug + '-q3',
      prompt: 'The sentence “' + topic.incorrect + '” needs a correction. Which option is best?',
      options: [topic.incorrect, topic.correct],
      correctIndex: 1,
      explanation: topic.summary,
    },
    {
      id: slug + '-q4',
      prompt: 'Which example follows the lesson guidance?',
      options: [topic.correct, topic.incorrect],
      correctIndex: 0,
      explanation: topic.summary,
    },
    {
      id: slug + '-q5',
      prompt: 'What should you check when using ' + topic.title + '?',
      options: ruleChoices,
      correctIndex: 0,
      explanation: topic.summary,
    },
  ];
}

const expansion = JSON.parse(await readFile(expansionPath, 'utf8'));
const coverage = Object.fromEntries(levels.map((level) => [level, 0]));
const rows = [];
let sortOrder = 31;

for (const section of sections) {
  for (const level of levels) {
    const topics = expansion[section]?.[level];
    if (!Array.isArray(topics)) throw new Error('Missing ' + section + '/' + level + ' curriculum entries.');
    for (const [index, topic] of topics.entries()) {
      const slug = 'cefr-' + level.toLowerCase() + '-' + section + '-' + String(index + 1).padStart(2, '0');
      const details = levelDetails[level];
      const lesson = [
        {
          heading: topic.title,
          body: topic.summary,
          tag: level + ' ' + section,
          examples: [{ correct: topic.correct, incorrect: topic.incorrect, note: topic.summary }],
          keyPoints: [topic.summary],
          ...(section === 'reading' ? { passage: topic.correct } : {}),
        },
      ];
      const quizzes = buildQuestions(topic, slug, section);
      if (quizzes.length < 5) throw new Error(slug + ' has fewer than five questions.');
      coverage[level] += 1;
      rows.push([
        '(',
        '  ' + sqlString(slug) + ', ' + sortOrder + ', ' + sqlString(section) + ', ' + sqlString(topic.title) + ',',
        '  ' + sqlString(topic.summary) + ', ' + sqlString(details.difficulty) + ', ' + details.weight + ', ' + sqlString(level) + ',',
        '  ' + details.minutes + ', ARRAY[' + sqlString(level) + ', ' + sqlString(section) + ']::text[],',
        '  ' + jsonb(lesson) + ', ' + jsonb(quizzes),
        ')',
      ].join('\n'));
      sortOrder += 1;
    }
  }
}

if (rows.length !== 90) throw new Error('Expected 90 added modules, found ' + rows.length + '.');
for (const level of levels) {
  const existingByLevel = { A1: 6, A2: 6, B1: 6, B2: 6, C1: 5, C2: 1 }[level];
  if (coverage[level] + existingByLevel !== 20) {
    throw new Error(level + ' would have ' + (coverage[level] + existingByLevel) + ' modules instead of 20.');
  }
}

const legacyUpdate = legacyLevels
  .map(([slug, level]) => {
    const details = levelDetails[level];
    return '    (' + sqlString(slug) + ', ' + sqlString(level) + ', ' + sqlString(details.difficulty) + ', ' + details.weight + ')';
  })
  .join(',\n');

const generatedBlock = [
  marker,
  'update public.courses as course',
  'set cefr_band = levels.cefr_band,',
  '    difficulty_level = levels.difficulty_level,',
  '    difficulty_weight = levels.difficulty_weight',
  'from (values',
  legacyUpdate,
  ') as levels(slug, cefr_band, difficulty_level, difficulty_weight)',
  'where course.slug = levels.slug;',
  '',
  'insert into public.courses (',
  '  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,',
  '  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data',
  ') values',
  rows.join(',\n'),
  'on conflict (slug) do update set',
  '  sort_order = excluded.sort_order,',
  '  section = excluded.section,',
  '  title = excluded.title,',
  '  description = excluded.description,',
  '  difficulty_level = excluded.difficulty_level,',
  '  difficulty_weight = excluded.difficulty_weight,',
  '  cefr_band = excluded.cefr_band,',
  '  estimated_minutes = excluded.estimated_minutes,',
  '  grammar_tags = excluded.grammar_tags,',
  '  content_body = excluded.content_body,',
  '  quiz_data = excluded.quiz_data;',
].join('\n');

const currentSeed = await readFile(seedPath, 'utf8');
const existingMarker = currentSeed.indexOf(marker);
const seedBase = (existingMarker >= 0 ? currentSeed.slice(0, existingMarker) : currentSeed).trimEnd();
await writeFile(seedPath, seedBase + '\n\n' + generatedBlock + '\n');
console.log('Generated ' + rows.length + ' modules. Per-level additions: ' + levels.map((level) => level + ' ' + coverage[level]).join(', ') + '.');
