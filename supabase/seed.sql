-- =============================================================================
-- Graflow — Milestone 3A Seed Data (13 MVP Grammar Modules + Quiz Items)
-- Idempotent: safe to re-run in the Supabase SQL Editor.
-- =============================================================================

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'beg-1',
  1,
  'Parts of Speech & Basic Word Order',
  'Nouns, verbs, adjectives, and building clear Subject–Verb–Object (SVO) sentences.',
  'Beginner',
  1.0,
  'A1–A2',
  6,
  ARRAY['SVO', 'NOUN', 'VERB']::text[],
  $json$
[
  {
    "heading": "The Core SVO Pattern",
    "body": "Most English statements follow a strict Subject → Verb → Object order. Keeping the verb right after the subject prevents confusion.",
    "tag": "SVO ORDER",
    "examples": [
      {
        "correct": "Rahma reads a grammar book every morning.",
        "incorrect": "Reads Rahma every morning a grammar book.",
        "note": "Place the subject (Rahma) before the verb (reads) and the object (a grammar book) right after."
      },
      {
        "correct": "The students completed the assignment quickly.",
        "incorrect": "The students quickly the assignment completed.",
        "note": "Avoid splitting the subject and object away from the verb with awkward placement."
      }
    ]
  },
  {
    "heading": "Where Adjectives Go",
    "body": "In English, adjectives come before the noun they describe—never after it like in many other languages.",
    "tag": "ADJECTIVES",
    "examples": [
      {
        "correct": "She bought a blue notebook.",
        "incorrect": "She bought a notebook blue.",
        "note": "The adjective (blue) modifies the noun (notebook) and sits directly in front of it."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "beg-1-q1",
    "prompt": "Which sentence follows correct English SVO word order?",
    "options": [
      "Fajar plays guitar on weekends.",
      "Plays Fajar guitar on weekends.",
      "Fajar guitar plays on weekends.",
      "On weekends guitar plays Fajar."
    ],
    "correctIndex": 0,
    "explanation": "Standard English statements follow Subject (Fajar) + Verb (plays) + Object (guitar)."
  },
  {
    "id": "beg-1-q2",
    "prompt": "Choose the sentence with the adjective placed correctly.",
    "options": [
      "We need a plan clear.",
      "We need a clear plan.",
      "We a clear need plan.",
      "A plan we need clear."
    ],
    "correctIndex": 1,
    "explanation": "Descriptive adjectives like \"clear\" appear before the noun \"plan\"."
  },
  {
    "id": "beg-1-q3",
    "prompt": "In \"The barista brewed fresh coffee\", what is the verb?",
    "options": [
      "barista",
      "brewed",
      "fresh",
      "coffee"
    ],
    "correctIndex": 1,
    "explanation": "\"Brewed\" is the action word (verb) linking the subject to the object."
  },
  {
    "id": "beg-1-q4",
    "prompt": "Which word is a noun in \"A quiet library helps students focus\"?",
    "options": [
      "quiet",
      "helps",
      "library",
      "focus"
    ],
    "correctIndex": 2,
    "explanation": "\"Library\" names a place, making it a noun acting as the subject."
  },
  {
    "id": "beg-1-q5",
    "prompt": "Select the cleanest arrangement of these words.",
    "options": [
      "English practices every day Maya.",
      "Every day practices Maya English.",
      "Maya practices English every day.",
      "Maya English every day practices."
    ],
    "correctIndex": 2,
    "explanation": "Start with Subject + Verb + Object (\"Maya practices English\"), then add the time phrase at the end."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'beg-2',
  2,
  'The "To Be" Verb & Pronouns',
  'Mastering am / is / are, subject vs. object pronouns, and possessive forms.',
  'Beginner',
  1.0,
  'A1–A2',
  5,
  ARRAY['TO BE', 'PRONOUN']::text[],
  $json$
[
  {
    "heading": "Matching Subject & \"To Be\"",
    "body": "Use \"am\" with I, \"is\" with singular third-person subjects (he, she, it), and \"are\" with you, we, and they.",
    "tag": "AGREEMENT",
    "examples": [
      {
        "correct": "They are ready for the quiz.",
        "incorrect": "They is ready for the quiz.",
        "note": "Plural subject \"they\" always pairs with \"are\"."
      },
      {
        "correct": "My laptop is on the desk.",
        "incorrect": "My laptop are on the desk.",
        "note": "Singular noun \"laptop\" pairs with \"is\"."
      }
    ]
  },
  {
    "heading": "Subject vs. Object Pronouns",
    "body": "Subject pronouns (I, he, she, we, they) perform the action; object pronouns (me, him, her, us, them) receive it.",
    "tag": "PRONOUNS",
    "examples": [
      {
        "correct": "The lecturer called him after class.",
        "incorrect": "The lecturer called he after class.",
        "note": "After a verb or preposition, use the object form \"him\"."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "beg-2-q1",
    "prompt": "Choose the correct form: \"My classmates ___ very supportive.\"",
    "options": [
      "am",
      "is",
      "are",
      "be"
    ],
    "correctIndex": 2,
    "explanation": "\"My classmates\" is plural, so it takes \"are\"."
  },
  {
    "id": "beg-2-q2",
    "prompt": "Fill in the blank: \"Please send the notes to ___.\"",
    "options": [
      "I",
      "me",
      "my",
      "mine"
    ],
    "correctIndex": 1,
    "explanation": "After the preposition \"to\", use the object pronoun \"me\"."
  },
  {
    "id": "beg-2-q3",
    "prompt": "Which sentence uses a possessive adjective properly?",
    "options": [
      "Her presentation was clear.",
      "She presentation was clear.",
      "Hers presentation was clear.",
      "Him presentation was clear."
    ],
    "correctIndex": 0,
    "explanation": "\"Her\" goes directly before a noun (\"presentation\") to show ownership."
  },
  {
    "id": "beg-2-q4",
    "prompt": "Pick the correct sentence.",
    "options": [
      "I are learning English every morning.",
      "I am learning English every morning.",
      "I is learning English every morning.",
      "Me am learning English every morning."
    ],
    "correctIndex": 1,
    "explanation": "Subject pronoun \"I\" always pairs with \"am\"."
  },
  {
    "id": "beg-2-q5",
    "prompt": "Fill in the blank: \"___ is the fastest route to campus.\"",
    "options": [
      "It",
      "Its",
      "Them",
      "Her"
    ],
    "correctIndex": 0,
    "explanation": "The subject position requires the subject pronoun \"It\"."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'beg-3',
  3,
  'Present Simple vs. Present Continuous',
  'Talking about daily routines vs. actions happening right now.',
  'Beginner',
  1.0,
  'A1–A2',
  6,
  ARRAY['TENSE', 'ROUTINE']::text[],
  $json$
[
  {
    "heading": "Habits vs. Right Now",
    "body": "Use Present Simple for habits, routines, and general facts. Use Present Continuous (am/is/are + -ing) for actions happening at this exact moment.",
    "tag": "ASPECT",
    "examples": [
      {
        "correct": "I study grammar every evening.",
        "incorrect": "I am studying grammar every evening.",
        "note": "Time words like \"every evening\" signal a repeated routine (Present Simple)."
      },
      {
        "correct": "Look! She is reviewing her quiz results right now.",
        "incorrect": "Look! She reviews her quiz results right now.",
        "note": "Ongoing actions happening now require \"is + verb-ing\"."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "beg-3-q1",
    "prompt": "Water ___ at 100 degrees Celsius.",
    "options": [
      "boil",
      "boils",
      "is boiling",
      "are boiling"
    ],
    "correctIndex": 1,
    "explanation": "Scientific facts use Present Simple; singular \"water\" adds -s."
  },
  {
    "id": "beg-3-q2",
    "prompt": "Please be quiet. The baby ___ in the next room.",
    "options": [
      "sleep",
      "sleeps",
      "is sleeping",
      "are sleeping"
    ],
    "correctIndex": 2,
    "explanation": "The action is happening right now, so use Present Continuous."
  },
  {
    "id": "beg-3-q3",
    "prompt": "My brother usually ___ coffee before work.",
    "options": [
      "drink",
      "drinks",
      "is drinking",
      "drinking"
    ],
    "correctIndex": 1,
    "explanation": "\"Usually\" signals a habit, so Present Simple (\"drinks\") is correct."
  },
  {
    "id": "beg-3-q4",
    "prompt": "Which sentence describes a temporary current action?",
    "options": [
      "They live in Bandung.",
      "They are staying in a hotel this week.",
      "They walk to campus daily.",
      "They enjoy dark mode apps."
    ],
    "correctIndex": 1,
    "explanation": "Present Continuous expresses temporary situations like \"this week\"."
  },
  {
    "id": "beg-3-q5",
    "prompt": "Fill in the blank: \"She ___ like spicy food.\"",
    "options": [
      "don't",
      "doesn't",
      "isn't",
      "aren't"
    ],
    "correctIndex": 1,
    "explanation": "Third-person singular negatives in Present Simple use \"doesn't + base verb\"."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'beg-4',
  4,
  'Past Simple (Regular & Irregular Verbs)',
  'Describing completed past events without mixing up verb forms.',
  'Beginner',
  1.0,
  'A1–A2',
  6,
  ARRAY['PAST', 'IRREGULAR']::text[],
  $json$
[
  {
    "heading": "One Completed Past Action",
    "body": "Regular verbs add -ed, while irregular verbs change form (go → went, write → wrote). After \"did\" or \"didn't\", always return to the base verb.",
    "tag": "PAST SIMPLE",
    "examples": [
      {
        "correct": "I didn’t finish the essay last night.",
        "incorrect": "I didn’t finished the essay last night.",
        "note": "The auxiliary \"didn’t\" already carries the past tense, so keep \"finish\" in its base form."
      },
      {
        "correct": "They went to the library yesterday.",
        "incorrect": "They goed to the library yesterday.",
        "note": "\"Go\" is irregular; its Past Simple form is \"went\"."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "beg-4-q1",
    "prompt": "Choose the correct sentence.",
    "options": [
      "Did you saw the message?",
      "Did you see the message?",
      "Did you seen the message?",
      "Do you saw the message?"
    ],
    "correctIndex": 1,
    "explanation": "With \"did\" in questions, use the base verb \"see\"."
  },
  {
    "id": "beg-4-q2",
    "prompt": "Yesterday, Andi ___ a great article on writing.",
    "options": [
      "readed",
      "reads",
      "read",
      "reading"
    ],
    "correctIndex": 2,
    "explanation": "\"Read\" is irregular—spelled the same in past tense (pronounced \"red\")."
  },
  {
    "id": "beg-4-q3",
    "prompt": "We ___ our slides two hours before class.",
    "options": [
      "prepare",
      "prepared",
      "preparing",
      "prepares"
    ],
    "correctIndex": 1,
    "explanation": "Regular verb \"prepare\" takes -ed for completed past actions."
  },
  {
    "id": "beg-4-q4",
    "prompt": "She ___ go to the meetup because she was tired.",
    "options": [
      "doesn't",
      "didn't",
      "wasn't",
      "don't"
    ],
    "correctIndex": 1,
    "explanation": "Past Simple negatives before an action verb use \"didn't\"."
  },
  {
    "id": "beg-4-q5",
    "prompt": "What is the Past Simple of \"write\"?",
    "options": [
      "writed",
      "wrote",
      "written",
      "writing"
    ],
    "correctIndex": 1,
    "explanation": "\"Write\" → \"wrote\" (Past Simple) → \"written\" (past participle)."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'beg-5',
  5,
  'Articles & Core Prepositions',
  'Knowing when to use a, an, the and in, on, at for time and place.',
  'Beginner',
  1.0,
  'A1–A2',
  6,
  ARRAY['ARTICLES', 'IN/ON/AT']::text[],
  $json$
[
  {
    "heading": "A / An vs. The",
    "body": "Use \"a\" before consonant sounds and \"an\" before vowel sounds when mentioning something for the first time. Use \"the\" when both speaker and listener know which specific item is meant.",
    "tag": "ARTICLES",
    "examples": [
      {
        "correct": "It takes an hour to finish this draft.",
        "incorrect": "It takes a hour to finish this draft.",
        "note": "The \"h\" in \"hour\" is silent, so it starts with a vowel sound (\"an hour\")."
      },
      {
        "correct": "The class starts at 8:00 AM on Monday in March.",
        "incorrect": "The class starts in 8:00 AM at Monday on March.",
        "note": "AT = exact clock time, ON = days/dates, IN = months/years."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "beg-5-q1",
    "prompt": "Choose the right article: \"She is ___ university student.\"",
    "options": [
      "a",
      "an",
      "the",
      "no article"
    ],
    "correctIndex": 0,
    "explanation": "\"University\" starts with a /y/ consonant sound, so use \"a\"."
  },
  {
    "id": "beg-5-q2",
    "prompt": "The exam is ___ Friday morning.",
    "options": [
      "in",
      "on",
      "at",
      "to"
    ],
    "correctIndex": 1,
    "explanation": "Days and specific day-parts use the preposition \"on\"."
  },
  {
    "id": "beg-5-q3",
    "prompt": "Our study session begins ___ 7:30 PM.",
    "options": [
      "in",
      "on",
      "at",
      "for"
    ],
    "correctIndex": 2,
    "explanation": "Specific clock times always take \"at\"."
  },
  {
    "id": "beg-5-q4",
    "prompt": "He was born ___ 2005.",
    "options": [
      "in",
      "on",
      "at",
      "by"
    ],
    "correctIndex": 0,
    "explanation": "Years and months take \"in\"."
  },
  {
    "id": "beg-5-q5",
    "prompt": "I saw a cat outside. ___ cat looked hungry.",
    "options": [
      "A",
      "An",
      "The",
      "Some"
    ],
    "correctIndex": 2,
    "explanation": "Once a noun has been introduced, switch to \"the\" because it is now specific."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'int-1',
  6,
  'Present Perfect vs. Past Simple',
  'Fixing the most common "it sounds right" mistake ("I have seen" vs. "I saw").',
  'Intermediate',
  1.5,
  'B1–B2',
  7,
  ARRAY['PERFECT', 'TIME']::text[],
  $json$
[
  {
    "heading": "Finished Time vs. Open Time",
    "body": "Use Past Simple whenever a finished time is stated (yesterday, in 2022, last week). Use Present Perfect (have/has + past participle) for experiences or results linked to now without a specific finished timestamp.",
    "tag": "KEY CONTRAST",
    "examples": [
      {
        "correct": "I saw that film last night.",
        "incorrect": "I have seen that film last night.",
        "note": "\"Last night\" is finished time, so Present Perfect is incorrect here."
      },
      {
        "correct": "She has completed four modules so far.",
        "incorrect": "She completed four modules so far.",
        "note": "\"So far\" connects past effort up to the present moment."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "int-1-q1",
    "prompt": "Choose the grammatically correct sentence.",
    "options": [
      "I have visited Jakarta two years ago.",
      "I visited Jakarta two years ago.",
      "I have visit Jakarta two years ago.",
      "I visiting Jakarta two years ago."
    ],
    "correctIndex": 1,
    "explanation": "\"Two years ago\" is a finished past time, requiring Past Simple."
  },
  {
    "id": "int-1-q2",
    "prompt": "We ___ each other since freshman year.",
    "options": [
      "know",
      "knew",
      "have known",
      "has known"
    ],
    "correctIndex": 2,
    "explanation": "\"Since\" + a starting point requires Present Perfect (\"have known\")."
  },
  {
    "id": "int-1-q3",
    "prompt": "___ you ever tried writing an academic abstract?",
    "options": [
      "Did",
      "Have",
      "Has",
      "Do"
    ],
    "correctIndex": 1,
    "explanation": "Life experience questions with \"ever\" use \"Have + subject + past participle\"."
  },
  {
    "id": "int-1-q4",
    "prompt": "They ___ the project yet.",
    "options": [
      "didn't finish",
      "haven't finished",
      "don't finish",
      "hasn't finished"
    ],
    "correctIndex": 1,
    "explanation": "\"Yet\" in negative sentences pairs naturally with Present Perfect."
  },
  {
    "id": "int-1-q5",
    "prompt": "When ___ you submit your application?",
    "options": [
      "have",
      "did",
      "has",
      "are"
    ],
    "correctIndex": 1,
    "explanation": "Questions asking for a specific past time (\"When\") take Past Simple (\"did\")."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'int-2',
  7,
  'Subject–Verb Agreement',
  'Handling tricky subjects, collective nouns, and long descriptive phrases.',
  'Intermediate',
  1.5,
  'B1–B2',
  7,
  ARRAY['AGREEMENT', 'FORMAL']::text[],
  $json$
[
  {
    "heading": "Ignore Intervening Phrases",
    "body": "The verb must agree with the true head subject—not a plural noun tucked inside a prepositional phrase between the subject and the verb.",
    "tag": "HEAD NOUN",
    "examples": [
      {
        "correct": "The list of grammar rules is easy to scan.",
        "incorrect": "The list of grammar rules are easy to scan.",
        "note": "The true subject is singular \"list\", not \"rules\"."
      },
      {
        "correct": "Everyone in the seminar wants clear feedback.",
        "incorrect": "Everyone in the seminar want clear feedback.",
        "note": "Indefinite pronouns like everyone, each, and nobody are always singular."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "int-2-q1",
    "prompt": "Each of the lessons ___ a short recall quiz.",
    "options": [
      "include",
      "includes",
      "are including",
      "have included"
    ],
    "correctIndex": 1,
    "explanation": "\"Each\" is singular, so the verb must be \"includes\"."
  },
  {
    "id": "int-2-q2",
    "prompt": "The results of the placement check ___ ready.",
    "options": [
      "is",
      "are",
      "was",
      "has"
    ],
    "correctIndex": 1,
    "explanation": "The head subject is plural \"results\", so use \"are\"."
  },
  {
    "id": "int-2-q3",
    "prompt": "Neither the teacher nor the students ___ late.",
    "options": [
      "was",
      "were",
      "is",
      "has been"
    ],
    "correctIndex": 1,
    "explanation": "With \"neither...nor\", the verb agrees with the closer subject (\"students\")."
  },
  {
    "id": "int-2-q4",
    "prompt": "Ten minutes ___ enough time to complete this module.",
    "options": [
      "is",
      "are",
      "were",
      "have"
    ],
    "correctIndex": 0,
    "explanation": "Amounts of time treated as a single unit take a singular verb (\"is\")."
  },
  {
    "id": "int-2-q5",
    "prompt": "The quality of these examples ___ improved greatly.",
    "options": [
      "have",
      "has",
      "are",
      "were"
    ],
    "correctIndex": 1,
    "explanation": "Singular subject \"quality\" requires \"has\", ignoring the plural \"examples\"."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'int-3',
  8,
  'Modals of Necessity, Advice & Possibility',
  'Understanding the nuances of must, have to, should, might, and could.',
  'Intermediate',
  1.5,
  'B1–B2',
  6,
  ARRAY['MODALS', 'NUANCE']::text[],
  $json$
[
  {
    "heading": "Modals Take the Base Verb",
    "body": "Modal verbs (must, should, might, could) never add -s or \"to\" before the following verb. Use \"must not\" for prohibition, and \"don’t have to\" when something is simply optional.",
    "tag": "MODALS",
    "examples": [
      {
        "correct": "You should review your notes before the quiz.",
        "incorrect": "You should to review your notes before the quiz.",
        "note": "Never place \"to\" directly after \"should\", \"must\", or \"might\"."
      },
      {
        "correct": "You don’t have to retake the quiz if you scored 100%.",
        "incorrect": "You must not retake the quiz if you scored 100%.",
        "note": "\"Don’t have to\" means optional; \"must not\" means forbidden."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "int-3-q1",
    "prompt": "Attendance is optional today, so you ___ join.",
    "options": [
      "must not",
      "don't have to",
      "shouldn't",
      "can't"
    ],
    "correctIndex": 1,
    "explanation": "Use \"don't have to\" when there is no obligation."
  },
  {
    "id": "int-3-q2",
    "prompt": "Which sentence is grammatically correct?",
    "options": [
      "He might comes later.",
      "He might come later.",
      "He might to come later.",
      "He might coming later."
    ],
    "correctIndex": 1,
    "explanation": "After a modal verb like \"might\", always use the base verb (\"come\")."
  },
  {
    "id": "int-3-q3",
    "prompt": "To express strong recommendation, which modal fits best?",
    "options": [
      "should",
      "might",
      "could",
      "may"
    ],
    "correctIndex": 0,
    "explanation": "\"Should\" is the standard modal for giving advice or recommendations."
  },
  {
    "id": "int-3-q4",
    "prompt": "You ___ share your password with anyone.",
    "options": [
      "don't have to",
      "must not",
      "might not",
      "could"
    ],
    "correctIndex": 1,
    "explanation": "\"Must not\" expresses strict prohibition."
  },
  {
    "id": "int-3-q5",
    "prompt": "She looks exhausted; she ___ have studied all night.",
    "options": [
      "must",
      "should",
      "can",
      "shall"
    ],
    "correctIndex": 0,
    "explanation": "\"Must have + past participle\" expresses a logical deduction about the past."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'int-4',
  9,
  'Conditionals (Zero, First & Second)',
  'Structuring accurate if-clauses for facts, future plans, and hypotheticals.',
  'Intermediate',
  1.5,
  'B1–B2',
  7,
  ARRAY['IF-CLAUSE', 'LOGIC']::text[],
  $json$
[
  {
    "heading": "Three Everyday Conditionals",
    "body": "Zero (If + present, present) states facts. First (If + present, will + verb) predicts likely futures. Second (If + past, would + verb) imagines unlikely or hypothetical scenarios.",
    "tag": "CONDITIONALS",
    "examples": [
      {
        "correct": "If you practice daily, your score will improve.",
        "incorrect": "If you will practice daily, your score will improve.",
        "note": "Never put \"will\" inside the if-clause of a First Conditional."
      },
      {
        "correct": "If I had more time, I would learn a third language.",
        "incorrect": "If I have more time, I would learn a third language.",
        "note": "Keep tenses matched: Past Simple in the if-clause pairs with \"would\" in the result clause."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "int-4-q1",
    "prompt": "If it rains tomorrow, we ___ the meeting indoors.",
    "options": [
      "move",
      "will move",
      "would move",
      "moved"
    ],
    "correctIndex": 1,
    "explanation": "First Conditional (real future possibility): If + Present, will + base verb."
  },
  {
    "id": "int-4-q2",
    "prompt": "If I ___ fluent in English, I would apply abroad.",
    "options": [
      "am",
      "was",
      "were",
      "will be"
    ],
    "correctIndex": 2,
    "explanation": "In formal Second Conditionals, use \"were\" for hypothetical states."
  },
  {
    "id": "int-4-q3",
    "prompt": "Zero Conditional: If you heat ice, it ___.",
    "options": [
      "melts",
      "will melt",
      "would melt",
      "melted"
    ],
    "correctIndex": 0,
    "explanation": "General truths use Present Simple in both clauses."
  },
  {
    "id": "int-4-q4",
    "prompt": "Pick the sentence with the correct if-clause.",
    "options": [
      "If she will study hard, she passes.",
      "If she studies hard, she will pass.",
      "If she studied hard, she will pass.",
      "If she studies hard, she would pass."
    ],
    "correctIndex": 1,
    "explanation": "First Conditional pairs Present Simple (\"studies\") with \"will pass\"."
  },
  {
    "id": "int-4-q5",
    "prompt": "What would you do if you ___ a typo in your final paper?",
    "options": [
      "find",
      "found",
      "will find",
      "finding"
    ],
    "correctIndex": 1,
    "explanation": "With \"would\" in the main clause, the if-clause uses Past Simple (\"found\")."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'int-5',
  10,
  'Active vs. Passive Voice',
  'Knowing when to emphasize the action rather than the doer (key for academic writing).',
  'Intermediate',
  1.5,
  'B1–B2',
  7,
  ARRAY['VOICE', 'ACADEMIC']::text[],
  $json$
[
  {
    "heading": "Forming the Passive Clearly",
    "body": "Build the passive with \"be + past participle\". Use passive voice when the action or result matters more than who performed it, common in reports and research methods.",
    "tag": "PASSIVE",
    "examples": [
      {
        "correct": "The data was collected over three weeks.",
        "incorrect": "The data was collect over three weeks.",
        "note": "Always use the past participle (\"collected\"), never the base verb after \"was\"."
      },
      {
        "correct": "The team published the report on Monday.",
        "incorrect": "The report was published the team on Monday.",
        "note": "When naming the doer in passive voice, include \"by\" (\"by the team\")—or stay active for clarity."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "int-5-q1",
    "prompt": "Which sentence is in the Passive Voice?",
    "options": [
      "The researcher analyzed the survey.",
      "The survey was analyzed carefully.",
      "The researcher carefully analyzed the survey.",
      "Analyzing the survey took two days."
    ],
    "correctIndex": 1,
    "explanation": "\"Was analyzed\" follows the be + past participle passive structure."
  },
  {
    "id": "int-5-q2",
    "prompt": "The final scores ___ automatically after submission.",
    "options": [
      "calculate",
      "are calculated",
      "calculating",
      "is calculate"
    ],
    "correctIndex": 1,
    "explanation": "Plural subject \"scores\" receives the action, so use \"are calculated\"."
  },
  {
    "id": "int-5-q3",
    "prompt": "When is Passive Voice most helpful?",
    "options": [
      "When you want to sound casual.",
      "When the result matters more than the doer.",
      "When writing very short commands.",
      "When describing daily habits."
    ],
    "correctIndex": 1,
    "explanation": "Academic and technical writing uses passive voice to spotlight results or processes."
  },
  {
    "id": "int-5-q4",
    "prompt": "Fix this sentence: \"The essay was ___ by my advisor.\"",
    "options": [
      "review",
      "reviewed",
      "reviewing",
      "reviews"
    ],
    "correctIndex": 1,
    "explanation": "Passive voice requires the past participle (\"reviewed\")."
  },
  {
    "id": "int-5-q5",
    "prompt": "Which active version is the cleanest rewrite of \"A mistake was made by us\"?",
    "options": [
      "We made a mistake.",
      "By us was made a mistake.",
      "A mistake we made.",
      "Us made a mistake."
    ],
    "correctIndex": 0,
    "explanation": "Direct active voice (\"We made a mistake.\") is shorter and clearer."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'adv-1',
  11,
  'Relative Clauses & Sentence Combining',
  'Using who, which, that, and whose to write smoother, complex sentences.',
  'Advanced',
  2.0,
  'C1–C2',
  8,
  ARRAY['CLAUSES', 'SYNTAX']::text[],
  $json$
[
  {
    "heading": "Defining vs. Non-Defining Clauses",
    "body": "Defining relative clauses are essential to identify the noun (no commas; \"that\" is allowed). Non-defining clauses add bonus information (set off with commas; never use \"that\").",
    "tag": "RELATIVE CLAUSE",
    "examples": [
      {
        "correct": "Graflow, which is free for students, focuses on grammar.",
        "incorrect": "Graflow, that is free for students, focuses on grammar.",
        "note": "Never use \"that\" inside a comma-separated non-defining clause; use \"which\"."
      },
      {
        "correct": "The student whose laptop broke finished on her phone.",
        "incorrect": "The student who laptop broke finished on her phone.",
        "note": "Show possession inside a relative clause with \"whose\"."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "adv-1-q1",
    "prompt": "My mentor, ___ lives in Singapore, reviewed my resume.",
    "options": [
      "that",
      "who",
      "which",
      "whose"
    ],
    "correctIndex": 1,
    "explanation": "Non-defining clauses referring to a person require \"who\" (never \"that\")."
  },
  {
    "id": "adv-1-q2",
    "prompt": "That is the author ___ book helped me pass TOEFL.",
    "options": [
      "who",
      "which",
      "whose",
      "that"
    ],
    "correctIndex": 2,
    "explanation": "\"Whose\" links the author to possession of the book."
  },
  {
    "id": "adv-1-q3",
    "prompt": "Which sentence punctuates the non-defining clause properly?",
    "options": [
      "This lesson which takes 8 minutes is optional.",
      "This lesson, which takes 8 minutes, is optional.",
      "This lesson, that takes 8 minutes, is optional.",
      "This lesson which takes 8 minutes, is optional."
    ],
    "correctIndex": 1,
    "explanation": "Use paired commas around non-essential \"which\" clauses."
  },
  {
    "id": "adv-1-q4",
    "prompt": "The tool ___ I use every day is fast and clean.",
    "options": [
      "who",
      "whom",
      "that",
      "whose"
    ],
    "correctIndex": 2,
    "explanation": "Defining clauses referring to things accept \"that\" or \"which\" without commas."
  },
  {
    "id": "adv-1-q5",
    "prompt": "Which relative pronoun refers strictly to things or ideas?",
    "options": [
      "who",
      "whom",
      "which",
      "whose"
    ],
    "correctIndex": 2,
    "explanation": "\"Which\" refers exclusively to objects, concepts, or whole clauses."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'adv-2',
  12,
  'Third & Mixed Conditionals',
  'Expressing past regrets and complex cause-and-effect relationships.',
  'Advanced',
  2.0,
  'C1–C2',
  8,
  ARRAY['CONDITIONAL', 'REGRET']::text[],
  $json$
[
  {
    "heading": "Imagining a Different Past",
    "body": "Third Conditional (If + had + past participle, would have + past participle) reflects on past events that cannot be changed. Mixed Conditionals link a past condition to a present result.",
    "tag": "THIRD / MIXED",
    "examples": [
      {
        "correct": "If I had reviewed modals, I would have scored higher.",
        "incorrect": "If I would have reviewed modals, I would have scored higher.",
        "note": "Use \"had + past participle\" inside the if-clause—never \"would have\"."
      },
      {
        "correct": "If she had taken the placement quiz, she would be in B2 now.",
        "incorrect": "If she had taken the placement quiz, she would have been in B2 now.",
        "note": "Because \"now\" refers to the present, the result clause switches to \"would be\"."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "adv-2-q1",
    "prompt": "If they ___ earlier, they wouldn’t have missed the bus.",
    "options": [
      "left",
      "had left",
      "would leave",
      "have left"
    ],
    "correctIndex": 1,
    "explanation": "Third Conditional requires Past Perfect (\"had left\") in the if-clause."
  },
  {
    "id": "adv-2-q2",
    "prompt": "Mixed Conditional: If I had slept enough, I ___ so tired right now.",
    "options": [
      "wouldn't be",
      "wouldn't have been",
      "won't be",
      "am not"
    ],
    "correctIndex": 0,
    "explanation": "A past cause with a present result (\"right now\") uses \"wouldn't + base verb\"."
  },
  {
    "id": "adv-2-q3",
    "prompt": "Choose the grammatically accurate sentence.",
    "options": [
      "If you would have asked, I would have helped.",
      "If you had asked, I would have helped.",
      "If you had asked, I would help yesterday.",
      "If you ask, I would have helped."
    ],
    "correctIndex": 1,
    "explanation": "Never put \"would have\" inside the if-clause."
  },
  {
    "id": "adv-2-q4",
    "prompt": "She ___ the scholarship if she had submitted on time.",
    "options": [
      "wins",
      "won",
      "would win",
      "would have won"
    ],
    "correctIndex": 3,
    "explanation": "Pure past counterfactuals pair \"had submitted\" with \"would have won\"."
  },
  {
    "id": "adv-2-q5",
    "prompt": "Which phrase signals a Mixed Conditional result clause?",
    "options": [
      "yesterday morning",
      "two years ago",
      "at this moment",
      "last semester"
    ],
    "correctIndex": 2,
    "explanation": "Present time markers like \"at this moment\" connect a past cause to a present outcome."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;

insert into public.courses (
  slug,
  sort_order,
  title,
  description,
  difficulty_level,
  difficulty_weight,
  cefr_band,
  estimated_minutes,
  grammar_tags,
  content_body,
  quiz_data
) values (
  'adv-3',
  13,
  'Parallel Structure & Modifiers',
  'Eliminating dangling modifiers and keeping formal writing crisp and balanced.',
  'Advanced',
  2.0,
  'C1–C2',
  8,
  ARRAY['PARALLEL', 'STYLE']::text[],
  $json$
[
  {
    "heading": "Keep Lists Grammatically Balanced",
    "body": "Items in a list or comparison must share the exact same grammatical form—all gerunds (-ing), all infinitives, or all nouns.",
    "tag": "PARALLELISM",
    "examples": [
      {
        "correct": "She enjoys reading essays, solving quizzes, and tracking progress.",
        "incorrect": "She enjoys reading essays, to solve quizzes, and tracking progress.",
        "note": "Every item in the series should use the -ing gerund form."
      },
      {
        "correct": "After finishing the quiz, Fajar saw his updated CEFR score.",
        "incorrect": "After finishing the quiz, the updated CEFR score appeared.",
        "note": "The subject immediately after an opening participial phrase must be the person doing the action (Fajar)."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "adv-3-q1",
    "prompt": "Choose the sentence with proper parallel structure.",
    "options": [
      "Our app aims to simplify grammar, build confidence, and tracking growth.",
      "Our app aims to simplify grammar, build confidence, and track growth.",
      "Our app aims simplifying grammar, build confidence, and to track growth.",
      "Our app aims to simplify grammar, building confidence, and track growth."
    ],
    "correctIndex": 1,
    "explanation": "All three verbs share the parallel infinitive form: (to) simplify, build, and track."
  },
  {
    "id": "adv-3-q2",
    "prompt": "Which sentence fixes the dangling modifier?",
    "options": [
      "Walking to campus, the rain started pouring.",
      "Walking to campus, Rahma got caught in the rain.",
      "Walking to campus, the umbrella broke.",
      "Walking to campus, my bag felt heavy."
    ],
    "correctIndex": 1,
    "explanation": "\"Rahma\" is the person walking to campus, so she must follow the opening phrase."
  },
  {
    "id": "adv-3-q3",
    "prompt": "Complete the parallel comparison: \"It is easier to read examples than ___ long rules.\"",
    "options": [
      "memorizing",
      "to memorize",
      "memorized",
      "memorization"
    ],
    "correctIndex": 1,
    "explanation": "Pair \"to read\" with \"to memorize\" to keep both halves balanced."
  },
  {
    "id": "adv-3-q4",
    "prompt": "Not only ___ clear, but the UI also loads quickly.",
    "options": [
      "is the layout",
      "the layout is",
      "layout is",
      "are the layout"
    ],
    "correctIndex": 0,
    "explanation": "Starting a clause with \"Not only\" triggers subject-verb inversion (\"is the layout\")."
  },
  {
    "id": "adv-3-q5",
    "prompt": "Pick the crispest, balanced sentence.",
    "options": [
      "The guide is concise, accurate, and easy to read.",
      "The guide is concise, accurate, and can be read easily.",
      "The guide is concisely, accurate, and easy reading.",
      "The guide is concise, with accuracy, and easily read."
    ],
    "correctIndex": 0,
    "explanation": "Three parallel adjectives (\"concise, accurate, and easy to read\") create rhythm and clarity."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;
