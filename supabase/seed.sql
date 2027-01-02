-- Graflow: Milestone 3A Seed Data (30 English Modules + Quiz Items)
-- Idempotent: safe to re-run in the Supabase SQL Editor.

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
    "body": "In English, adjectives come before the noun they describe, never after it like in many other languages.",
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
    "explanation": "\"Read\" is irregular. It is spelled the same in past tense (pronounced \"red\")."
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
    "body": "The verb must agree with the true head subject, not a plural noun tucked inside a prepositional phrase between the subject and the verb.",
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
        "note": "When naming the doer in passive voice, include \"by\" (\"by the team\"), or stay active for clarity."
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
        "note": "Use \"had + past participle\" inside the if-clause, never \"would have\"."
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
    "body": "Items in a list or comparison must share the exact same grammatical form: all gerunds (-ing), all infinitives, or all nouns.",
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
-- Reading section modules
insert into public.courses (
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'read-1', 14, 'reading', 'Reading for Main Ideas',
  'Find the topic sentence, main idea, and supporting details in short passages.',
  'Beginner', 1.0, 'A1–A2', 6,
  ARRAY['MAIN IDEA', 'SKIMMING']::text[],
  $json$
[
  {
    "heading": "Find the Topic Sentence",
    "body": "A strong paragraph usually states its main idea at the start. The topic sentence tells the reader what the whole paragraph is about. Supporting sentences then explain or prove it.",
    "tag": "MAIN IDEA",
    "passage": "Many students study in short bursts between classes. They review ten flashcards while waiting for a bus, read one page during lunch, and finish a quiz before dinner. These small sessions add up to steady progress.",
    "keyPoints": [
      "Look at the first sentence for the main idea.",
      "Ask: what is the whole paragraph about?",
      "Supporting sentences give examples, reasons, or facts."
    ],
    "examples": []
  },
  {
    "heading": "Separate Main Ideas from Details",
    "body": "A detail is only part of the picture. The main idea covers every detail in the paragraph. If one detail does not support the sentence you chose, look for a broader idea.",
    "tag": "DETAILS",
    "passage": "The campus library opens early on weekdays. Students use the quiet desks for group projects, the computers for research, and the front desk for printing. It has become a central place for study on campus.",
    "keyPoints": [
      "Details answer who, what, when, or where.",
      "The main idea is a general statement.",
      "Cross out details that are too narrow or off-topic."
    ],
    "examples": []
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "read-1-q1",
    "prompt": "What is the main idea of the first passage?",
    "options": [
      "Students should stop using flashcards.",
      "Small study sessions between classes add up to steady progress.",
      "Buses are always late on campus.",
      "Lunch is the best time to study."
    ],
    "correctIndex": 1,
    "explanation": "Every detail in the passage supports the idea that short study sessions create steady progress."
  },
  {
    "id": "read-1-q2",
    "prompt": "Which sentence is a supporting detail in the second passage?",
    "options": [
      "The campus library opens early on weekdays.",
      "It has become a central place for study on campus.",
      "The library is the main subject of the paragraph.",
      "Students use the quiet desks for group projects."
    ],
    "correctIndex": 3,
    "explanation": "The quiet desks are one specific detail that supports the main idea about the library as a study place."
  },
  {
    "id": "read-1-q3",
    "prompt": "Where is the topic sentence usually found in a paragraph?",
    "options": [
      "At the start of the paragraph",
      "Only in the last sentence",
      "Inside every supporting sentence",
      "Nowhere in the paragraph"
    ],
    "correctIndex": 0,
    "explanation": "A topic sentence commonly opens the paragraph and states its main idea."
  },
  {
    "id": "read-1-q4",
    "prompt": "What should you do first when you skim a paragraph?",
    "options": [
      "Memorize every number in the text",
      "Read the first sentence and look for the main idea",
      "Translate every word into your language",
      "Copy all examples into your notes"
    ],
    "correctIndex": 1,
    "explanation": "Skimming starts with the topic sentence, which gives the overall idea quickly."
  },
  {
    "id": "read-1-q5",
    "prompt": "Which is the best main idea for the second passage?",
    "options": [
      "Printing costs money at the library.",
      "Group projects are difficult.",
      "The library is a central study place for campus students.",
      "The library opens only on weekdays."
    ],
    "correctIndex": 2,
    "explanation": "The last sentence states the general idea that covers all the supporting details."
  }
]
$json$::jsonb
),
(
  'read-2', 15, 'reading', 'Finding Details & Evidence',
  'Scan for facts, examples, and evidence that support the writer’s point.',
  'Intermediate', 1.5, 'B1–B2', 7,
  ARRAY['DETAILS', 'EVIDENCE']::text[],
  $json$
[
  {
    "heading": "Scan for Specific Information",
    "body": "Scanning means moving your eyes quickly over a text to find a specific fact, name, number, or example. You do not read every word. You look for the shape of the answer you need.",
    "tag": "SCANNING",
    "passage": "A 2024 review of online courses found that students who took short quizzes after each lesson remembered 30 percent more material two weeks later. The effect was strongest when quizzes asked students to explain answers in their own words.",
    "keyPoints": [
      "Identify the keyword in the question first.",
      "Look for numbers, names, or dates in the passage.",
      "Check the sentence around the match for exact meaning."
    ],
    "examples": []
  },
  {
    "heading": "Use Evidence to Support a Claim",
    "body": "Good reading also checks whether a claim is supported. A writer may state an opinion, then give a study, example, or statistic as evidence. Ask whether the evidence really proves the claim.",
    "tag": "EVIDENCE",
    "passage": "Some teachers worry that online lessons reduce interaction. However, a study of 1,200 college students showed that weekly discussion posts increased participation compared with large lectures. The study did not measure spoken participation, so its result supports only written interaction.",
    "keyPoints": [
      "Find the writer’s claim first.",
      "Identify the evidence: facts, examples, or statistics.",
      "Notice what the evidence does not prove."
    ],
    "examples": []
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "read-2-q1",
    "prompt": "According to the first passage, how much more material did students remember after taking short quizzes?",
    "options": ["10 percent", "20 percent", "30 percent", "50 percent"],
    "correctIndex": 2,
    "explanation": "The passage states that students remembered 30 percent more material two weeks later."
  },
  {
    "id": "read-2-q2",
    "prompt": "What kind of quiz had the strongest effect in the first passage?",
    "options": [
      "Quizzes that asked students to explain answers in their own words",
      "Quizzes with only true or false answers",
      "Quizzes taken before the lesson started",
      "Quizzes with no feedback"
    ],
    "correctIndex": 0,
    "explanation": "The passage says the effect was strongest when students explained answers in their own words."
  },
  {
    "id": "read-2-q3",
    "prompt": "What limitation of the study does the second passage mention?",
    "options": [
      "The study included only 12 students.",
      "The study did not measure spoken participation.",
      "The study lasted only one day.",
      "The study was not about college students."
    ],
    "correctIndex": 1,
    "explanation": "The passage notes the study measured written interaction, not spoken participation."
  },
  {
    "id": "read-2-q4",
    "prompt": "Which is the best example of scanning?",
    "options": [
      "Reading a whole article slowly from start to finish",
      "Looking for the number 2024 in a text",
      "Memorizing the conclusion of every paragraph",
      "Translating each sentence word by word"
    ],
    "correctIndex": 1,
    "explanation": "Scanning is searching quickly for a specific fact or keyword, such as a year."
  },
  {
    "id": "read-2-q5",
    "prompt": "What does the evidence in the second passage support?",
    "options": [
      "Online lessons always improve spoken English.",
      "Written participation increased compared with large lectures.",
      "Teachers should stop using discussions.",
      "Large lectures have no advantages."
    ],
    "correctIndex": 1,
    "explanation": "The discussion-post result supports written interaction only, as the passage explains."
  }
]
$json$::jsonb
),
(
  'read-3', 16, 'reading', 'Inference & Author’s Purpose',
  'Read between the lines and identify why the writer chose each detail.',
  'Advanced', 2.0, 'C1–C2', 8,
  ARRAY['INFERENCE', 'PURPOSE']::text[],
  $json$
[
  {
    "heading": "Make Careful Inferences",
    "body": "An inference is a conclusion you reach from clues in the text, not from guessing. Strong inferences stay close to the evidence. If the text does not support a conclusion, do not choose it.",
    "tag": "INFERENCE",
    "passage": "When the city opened the new reading room on Saturdays, local students did not need to reserve a seat by 7 a.m. anymore. By September, the quiet room stayed full until closing time, and the nearby cafe reported more afternoon customers.",
    "keyPoints": [
      "Look for clues about cause and effect.",
      "Choose the most reasonable explanation, not the most exciting one.",
      "Eliminate options that add facts not in the text."
    ],
    "examples": []
  },
  {
    "heading": "Identify the Author’s Purpose",
    "body": "Writers usually have a main purpose: to inform, to persuade, or to explain how to do something. The structure and tone give clues. A balanced set of facts often signals informing, while strong repeated opinions signal persuasion.",
    "tag": "PURPOSE",
    "passage": "Our city must protect its public libraries. Libraries provide free internet, quiet study space, and help for people who cannot afford private courses. Cutting library hours would save a small amount of money but would take away opportunities from the people who need them most.",
    "keyPoints": [
      "Ask what the writer wants the reader to think or do.",
      "Notice whether facts are balanced or chosen to persuade.",
      "Tone words reveal the writer’s attitude."
    ],
    "examples": []
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "read-3-q1",
    "prompt": "What can be inferred from the first passage?",
    "options": [
      "Students stopped using the library.",
      "The new reading room made studying easier to access.",
      "The cafe closed in September.",
      "The reading room was only open in the morning."
    ],
    "correctIndex": 1,
    "explanation": "Students no longer needed to reserve seats early, and the room stayed full, which suggests easier access."
  },
  {
    "id": "read-3-q2",
    "prompt": "What is the author’s main purpose in the second passage?",
    "options": [
      "To entertain readers with a story about libraries",
      "To persuade readers to protect library hours",
      "To teach readers how to build a library",
      "To criticize students for studying in cafes"
    ],
    "correctIndex": 1,
    "explanation": "The repeated call to protect libraries and the closing warning show a persuasive purpose."
  },
  {
    "id": "read-3-q3",
    "prompt": "Which detail from the first passage is a clue that the reading room was popular?",
    "options": [
      "The city opened the room on Saturdays.",
      "The room stayed full until closing time.",
      "The cafe reported more afternoon customers.",
      "Students needed to reserve seats before."
    ],
    "correctIndex": 1,
    "explanation": "A room that stays full until closing is direct evidence of popularity."
  },
  {
    "id": "read-3-q4",
    "prompt": "Which inference is NOT supported by the second passage?",
    "options": [
      "Libraries help people who cannot afford private courses.",
      "The writer believes saving a small amount of money is not worth losing opportunities.",
      "The writer wants library hours to be extended to evenings.",
      "Libraries provide free internet access."
    ],
    "correctIndex": 2,
    "explanation": "The passage does not mention extending hours to evenings; that fact is not in the text."
  },
  {
    "id": "read-3-q5",
    "prompt": "What is the best approach to a reading inference question?",
    "options": [
      "Pick the most dramatic answer.",
      "Use only clues from the passage and stay close to them.",
      "Ignore the passage and use personal opinion.",
      "Choose the longest option."
    ],
    "correctIndex": 1,
    "explanation": "A strong inference is based on textual clues, not guesswork or outside opinion."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;
-- Vocabulary section modules
insert into public.courses (
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'vocab-1', 17, 'vocabulary', 'Everyday Academic Words',
  'Use high-frequency words like improve, require, provide, avoid, and benefit.',
  'Beginner', 1.0, 'A1–A2', 6,
  ARRAY['WORDS', 'CONTEXT']::text[],
  $json$
[
  {
    "heading": "High-Use Campus Words",
    "body": "These five words appear often in lessons, emails, and assignments. Learn the meaning in a full sentence, not as a single translated word.",
    "tag": "CORE WORDS",
    "keyPoints": [
      "Improve means to make something better.",
      "Require means to need something.",
      "Provide means to give or supply something.",
      "Avoid means to stay away from something.",
      "Benefit means a helpful result or advantage."
    ],
    "vocabulary": [
      { "term": "improve", "meaning": "to make something better" },
      { "term": "require", "meaning": "to need something" },
      { "term": "provide", "meaning": "to give or supply something" },
      { "term": "avoid", "meaning": "to stay away from something" },
      { "term": "benefit", "meaning": "a helpful result or advantage" }
    ],
    "examples": []
  },
  {
    "heading": "Use Words in Context",
    "body": "A word can have a different partner in every sentence. Read the words around the blank and choose the word that fits both the grammar and the meaning.",
    "tag": "CONTEXT",
    "examples": [
      {
        "correct": "Daily reading can improve your vocabulary.",
        "incorrect": "Daily reading can avoid your vocabulary.",
        "note": "Improve means to make better, which fits vocabulary growth."
      },
      {
        "correct": "The course requires two short essays.",
        "incorrect": "The course benefits two short essays.",
        "note": "Require means to need; a course needs assignments."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "vocab-1-q1",
    "prompt": "Choose the best word: \"Regular practice will ___ your grammar.\"",
    "options": ["avoid", "improve", "require", "provide"],
    "correctIndex": 1,
    "explanation": "Improve means to make something better, which fits grammar growth."
  },
  {
    "id": "vocab-1-q2",
    "prompt": "What does \"require\" mean?",
    "options": ["to make better", "to need", "to avoid", "to give"],
    "correctIndex": 1,
    "explanation": "Require means to need something."
  },
  {
    "id": "vocab-1-q3",
    "prompt": "Choose the best word: \"The library can ___ free internet access.\"",
    "options": ["avoid", "require", "provide", "improve"],
    "correctIndex": 2,
    "explanation": "Provide means to give or supply something."
  },
  {
    "id": "vocab-1-q4",
    "prompt": "Choose the best word: \"Try to ___ too much screen time before bed.\"",
    "options": ["benefit", "avoid", "provide", "require"],
    "correctIndex": 1,
    "explanation": "Avoid means to stay away from something, which fits reducing screen time."
  },
  {
    "id": "vocab-1-q5",
    "prompt": "What is a \"benefit\"?",
    "options": [
      "A helpful result or advantage",
      "A strict rule",
      "A short break",
      "A difficult question"
    ],
    "correctIndex": 0,
    "explanation": "Benefit means a helpful result or advantage."
  }
]
$json$::jsonb
),
(
  'vocab-2', 18, 'vocabulary', 'Word Forms & Collocations',
  'Choose the right noun, verb, or adjective form and natural word pairs.',
  'Intermediate', 1.5, 'B1–B2', 7,
  ARRAY['WORD FORMS', 'COLLOCATION']::text[],
  $json$
[
  {
    "heading": "Word Families",
    "body": "English words often change form by adding endings. A noun may become a verb, and an adjective may become an adverb. Check the word’s role in the sentence before you choose its form.",
    "tag": "WORD FORMS",
    "vocabulary": [
      { "term": "decide (verb) / decision (noun)", "meaning": "choose / a choice" },
      { "term": "analyze (verb) / analysis (noun)", "meaning": "study closely / a close study" },
      { "term": "significant (adjective) / significance (noun)", "meaning": "important / importance" },
      { "term": "reliable (adjective) / rely (verb)", "meaning": "trustworthy / depend on" }
    ],
    "examples": [
      {
        "correct": "The team analyzed the results carefully.",
        "incorrect": "The team decision the results carefully.",
        "note": "The sentence needs a verb, so use analyzed, not the noun decision."
      },
      {
        "correct": "Her explanation was clear and reliable.",
        "incorrect": "Her explanation was clear and rely.",
        "note": "After was, use an adjective such as reliable."
      }
    ]
  },
  {
    "heading": "Natural Word Pairs",
    "body": "Some words go together in fixed or common pairs. These collocations sound natural to English readers, while a direct translation may sound strange.",
    "tag": "COLLOCATIONS",
    "keyPoints": [
      "make a decision, not do a decision",
      "conduct research, not make research",
      "make progress, not do progress",
      "take an exam, not give an exam (student sense)"
    ],
    "examples": [
      {
        "correct": "We need to make a decision before Friday.",
        "incorrect": "We need to do a decision before Friday.",
        "note": "Decision pairs with make."
      },
      {
        "correct": "The students conducted research for their project.",
        "incorrect": "The students made research for their project.",
        "note": "Research pairs with conduct in formal writing."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "vocab-2-q1",
    "prompt": "Choose the correct form: \"The ___ of the data took two hours.\"",
    "options": ["analyze", "analysis", "analytical", "analyzed"],
    "correctIndex": 1,
    "explanation": "The sentence needs a noun after \"the\", so analysis is correct."
  },
  {
    "id": "vocab-2-q2",
    "prompt": "Which word pairs naturally with \"decision\"?",
    "options": ["do", "make", "take off", "put"],
    "correctIndex": 1,
    "explanation": "In English, you make a decision."
  },
  {
    "id": "vocab-2-q3",
    "prompt": "Choose the correct sentence.",
    "options": [
      "She made research about online learning.",
      "She conducted research about online learning.",
      "She did research about online learning plans.",
      "She gave research about online learning."
    ],
    "correctIndex": 1,
    "explanation": "Conducted research is the natural formal collocation."
  },
  {
    "id": "vocab-2-q4",
    "prompt": "Choose the correct form: \"The results were ___ better than last year.\"",
    "options": ["significance", "significant", "significantly", "signify"],
    "correctIndex": 2,
    "explanation": "An adverb describes the comparative adjective better, so significantly is correct."
  },
  {
    "id": "vocab-2-q5",
    "prompt": "Choose the best collocation: \"You should ___ progress every week.\"",
    "options": ["do", "make", "take", "have"],
    "correctIndex": 1,
    "explanation": "Progress pairs with make: make progress."
  }
]
$json$::jsonb
),
(
  'vocab-3', 19, 'vocabulary', 'Precise Verbs & Academic Tone',
  'Replace vague verbs with precise academic choices and control tone.',
  'Advanced', 2.0, 'C1–C2', 8,
  ARRAY['ACADEMIC', 'PRECISION']::text[],
  $json$
[
  {
    "heading": "Choose Precise Verbs",
    "body": "Vague verbs like \"show\" or \"say\" carry little information in academic writing. Precise verbs tell the reader exactly what the evidence does: demonstrates a pattern, indicates a trend, evaluates a method, or establishes a link.",
    "tag": "PRECISION",
    "vocabulary": [
      { "term": "demonstrate", "meaning": "show clearly with evidence" },
      { "term": "indicate", "meaning": "point to or suggest" },
      { "term": "evaluate", "meaning": "judge the quality or value of something" },
      { "term": "establish", "meaning": "prove or create something firmly" },
      { "term": "mitigate", "meaning": "make something less harmful or severe" }
    ],
    "examples": [
      {
        "correct": "The survey indicates a clear preference for short lessons.",
        "incorrect": "The survey says a clear preference for short lessons.",
        "note": "Indicates is more precise than says when describing what data suggests."
      },
      {
        "correct": "The report evaluates three possible solutions.",
        "incorrect": "The report looks at three possible solutions.",
        "note": "Evaluates states that the report judges the solutions."
      }
    ]
  },
  {
    "heading": "Control Tone",
    "body": "Academic tone is calm and factual. Avoid exaggerated words such as \"huge\" or \"totally\" when a measured word is more accurate. Also avoid informal phrases like \"a lot of\" in formal writing.",
    "tag": "TONE",
    "examples": [
      {
        "correct": "The new policy significantly reduced waiting times.",
        "incorrect": "The new policy totally crushed waiting times.",
        "note": "Significantly reduced is measured and factual; crushed is too informal."
      },
      {
        "correct": "Many students reported better focus.",
        "incorrect": "A lot of students said they were way more focused.",
        "note": "Many and reported sound more formal than a lot of and said."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "vocab-3-q1",
    "prompt": "Choose the most precise verb: \"The data ___ a steady rise in quiz scores.\"",
    "options": ["indicates", "talks", "goes", "says"],
    "correctIndex": 0,
    "explanation": "Indicates points to a trend in data and fits academic style."
  },
  {
    "id": "vocab-3-q2",
    "prompt": "What does \"mitigate\" mean?",
    "options": [
      "To make something worse",
      "To make something less harmful or severe",
      "To measure something exactly",
      "To repeat something for clarity"
    ],
    "correctIndex": 1,
    "explanation": "Mitigate means to reduce harm or severity."
  },
  {
    "id": "vocab-3-q3",
    "prompt": "Which sentence has the most academic tone?",
    "options": [
      "The results were totally awesome and huge.",
      "The results showed a big improvement.",
      "The results demonstrated a significant improvement.",
      "The results were kind of better."
    ],
    "correctIndex": 2,
    "explanation": "Demonstrated and significant are precise, formal choices."
  },
  {
    "id": "vocab-3-q4",
    "prompt": "Choose the best verb: \"The committee will ___ each proposal before voting.\"",
    "options": ["evaluate", "look at", "check out", "guess"],
    "correctIndex": 0,
    "explanation": "Evaluate means to judge the quality or value of something formally."
  },
  {
    "id": "vocab-3-q5",
    "prompt": "Which phrase best replaces \"a lot of students\" in formal writing?",
    "options": ["tons of students", "many students", "loads of students", "students and stuff"],
    "correctIndex": 1,
    "explanation": "Many students is a neutral, formal quantifier."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;
-- Writing section modules
insert into public.courses (
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'write-1', 20, 'writing', 'Building Clear Paragraphs',
  'Write a strong topic sentence, supporting sentences, and a closing sentence.',
  'Intermediate', 1.5, 'B1–B2', 7,
  ARRAY['PARAGRAPH', 'TOPIC SENTENCE']::text[],
  $json$
[
  {
    "heading": "Topic, Support, Close",
    "body": "A clear paragraph has three jobs: state one main idea, support it with details, and close the idea. The topic sentence opens the paragraph. Supporting sentences give reasons, examples, or facts. The final sentence wraps up the point.",
    "tag": "PARAGRAPH",
    "keyPoints": [
      "Topic sentence: one clear main idea.",
      "Supporting sentences: examples, reasons, or facts.",
      "Closing sentence: restate the point without adding a new topic."
    ],
    "examples": [
      {
        "correct": "Short daily review helps students remember grammar. Reviewing ten minutes after class keeps the rule fresh, and a quick quiz shows which mistakes remain. Together, these small steps build lasting accuracy.",
        "incorrect": "Short daily review helps students. I also like coffee. My friend studies at night. Grammar is important.",
        "note": "The correct paragraph keeps every sentence focused on one main idea."
      },
      {
        "correct": "The campus writing center offers free feedback on drafts. Students can book a thirty-minute session and bring any assignment. This support helps them submit clearer work.",
        "incorrect": "The campus writing center is free. I went there once. It was Tuesday. Writing is hard for everyone.",
        "note": "Avoid unrelated personal details; each sentence should support the topic."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "write-1-q1",
    "prompt": "What is the job of a topic sentence?",
    "options": [
      "It lists every detail in the paragraph.",
      "It states the paragraph’s main idea.",
      "It ends the paragraph with a new topic.",
      "It gives only the writer’s opinion without a point."
    ],
    "correctIndex": 1,
    "explanation": "A topic sentence states the main idea that the rest of the paragraph supports."
  },
  {
    "id": "write-1-q2",
    "prompt": "Which sentence is the best topic sentence?",
    "options": [
      "I have a blue backpack.",
      "The campus library is a useful place for studying.",
      "My class starts at 8 a.m.",
      "Yesterday I ate noodles."
    ],
    "correctIndex": 1,
    "explanation": "This sentence gives a clear main idea that can be supported with details."
  },
  {
    "id": "write-1-q3",
    "prompt": "What does a supporting sentence do?",
    "options": [
      "Introduces a completely new idea.",
      "Gives an example, reason, or fact for the main idea.",
      "Replaces the topic sentence.",
      "Always asks the reader a question."
    ],
    "correctIndex": 1,
    "explanation": "Supporting sentences develop the main idea with details."
  },
  {
    "id": "write-1-q4",
    "prompt": "Which sentence is off-topic in: \"Online libraries help students. They offer articles at any hour. I prefer coffee in the morning. They save travel time.\"?",
    "options": [
      "Online libraries help students.",
      "They offer articles at any hour.",
      "I prefer coffee in the morning.",
      "They save travel time."
    ],
    "correctIndex": 2,
    "explanation": "Coffee is unrelated to the main idea about online libraries."
  },
  {
    "id": "write-1-q5",
    "prompt": "What should a closing sentence do?",
    "options": [
      "Add a new main idea.",
      "Repeat the title of the essay.",
      "Wrap up the paragraph’s point without adding a new topic.",
      "List unrelated details."
    ],
    "correctIndex": 2,
    "explanation": "A closing sentence reinforces the paragraph’s main point."
  }
]
$json$::jsonb
),
(
  'write-2', 21, 'writing', 'Linking Ideas with Transitions',
  'Connect sentences with contrast, cause, and addition transitions.',
  'Intermediate', 1.5, 'B1–B2', 7,
  ARRAY['TRANSITIONS', 'COHESION']::text[],
  $json$
[
  {
    "heading": "Choose the Right Link",
    "body": "Transitions show how ideas connect. Use addition words for extra points, contrast words for differences, and cause words for reasons or results. A wrong transition can change the meaning of a sentence.",
    "tag": "TRANSITIONS",
    "keyPoints": [
      "Addition: also, in addition, moreover.",
      "Contrast: however, on the other hand, yet.",
      "Cause: because, since, therefore, as a result.",
      "Avoid using \"but\" and \"however\" together in the same link."
    ],
    "examples": [
      {
        "correct": "The lesson was short. However, the quiz was challenging.",
        "incorrect": "The lesson was short. In addition, the quiz was challenging.",
        "note": "The ideas contrast, so however fits better than in addition."
      },
      {
        "correct": "She reviewed her notes daily; therefore, she felt ready for the test.",
        "incorrect": "She reviewed her notes daily; however, she felt ready for the test.",
        "note": "The second sentence states a result, so therefore is correct."
      }
    ]
  },
  {
    "heading": "Punctuation with Transitions",
    "body": "Connecting words have punctuation rules. A transition at the start of a sentence is often followed by a comma. A transition inside a sentence is often set off by commas. Linking words like because connect two clauses without a period.",
    "tag": "PUNCTUATION",
    "examples": [
      {
        "correct": "I studied early, so I had time to review my mistakes.",
        "incorrect": "I studied early. So I had time to review my mistakes.",
        "note": "So joins the result naturally inside one sentence in informal writing."
      },
      {
        "correct": "The course is free; however, it still requires weekly practice.",
        "incorrect": "The course is free, however it still requires weekly practice.",
        "note": "Use a semicolon before however when it joins two full sentences."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "write-2-q1",
    "prompt": "Choose the best transition: \"The module is short. ___, it covers many examples.\"",
    "options": ["For example", "However", "Therefore", "Because"],
    "correctIndex": 1,
    "explanation": "The sentences contrast length with content, so however is the best fit."
  },
  {
    "id": "write-2-q2",
    "prompt": "Which transition shows a result?",
    "options": ["In addition", "On the other hand", "Therefore", "For instance"],
    "correctIndex": 2,
    "explanation": "Therefore signals a result or conclusion."
  },
  {
    "id": "write-2-q3",
    "prompt": "Choose the best transition: \"He practices daily. ___, his grammar is improving.\"",
    "options": ["As a result", "For example", "In contrast", "Meanwhile"],
    "correctIndex": 0,
    "explanation": "Improving grammar is a result of daily practice."
  },
  {
    "id": "write-2-q4",
    "prompt": "Which sentence is punctuated correctly?",
    "options": [
      "The class is online, however it meets live.",
      "The class is online; however, it meets live.",
      "The class is online however; it meets live.",
      "The class is online, however; it meets live."
    ],
    "correctIndex": 1,
    "explanation": "Use a semicolon before however and a comma after it when joining two full sentences."
  },
  {
    "id": "write-2-q5",
    "prompt": "Which transition adds another supporting point?",
    "options": ["However", "In addition", "Because", "Yet"],
    "correctIndex": 1,
    "explanation": "In addition signals another point on the same side."
  }
]
$json$::jsonb
),
(
  'write-3', 22, 'writing', 'Editing for Clarity & Conciseness',
  'Cut wordiness, fix ambiguity, and tighten formal sentences.',
  'Advanced', 2.0, 'C1–C2', 8,
  ARRAY['EDITING', 'STYLE']::text[],
  $json$
[
  {
    "heading": "Cut Extra Words",
    "body": "Clear writing uses the shortest wording that keeps the full meaning. Remove repeated ideas, empty phrases, and unnecessary modifiers. Strong verbs often do the work of several weak words.",
    "tag": "CONCISENESS",
    "examples": [
      {
        "correct": "We decided to postpone the meeting.",
        "incorrect": "We made a decision to postpone the meeting at this point in time.",
        "note": "Decided replaces made a decision; at this point in time adds no meaning."
      },
      {
        "correct": "The results show a clear trend.",
        "incorrect": "The results show a very clear and obvious trend that can be seen.",
        "note": "A clear trend already implies it can be seen."
      }
    ]
  },
  {
    "heading": "Fix Ambiguity",
    "body": "An ambiguous sentence has more than one reasonable meaning. Check pronouns, modifier placement, and missing subjects. When a reader could ask \"who?\" or \"which one?\", rewrite for clarity.",
    "tag": "CLARITY",
    "examples": [
      {
        "correct": "After the workshop, the students shared their notes with the tutor.",
        "incorrect": "After the workshop, they shared notes with the tutor because they were helpful.",
        "note": "They was ambiguous; naming the students removes the unclear reference."
      },
      {
        "correct": "Only advanced modules require a long project.",
        "incorrect": "Advanced modules only require a long project.",
        "note": "Misplaced only changes the meaning; place it next to the word it limits."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "write-3-q1",
    "prompt": "Which sentence is the most concise?",
    "options": [
      "We made a decision to start a new plan for the future.",
      "We decided to start a new plan.",
      "We made a decision at this point in time to start.",
      "At the present time, we have decided on a plan for the future."
    ],
    "correctIndex": 1,
    "explanation": "Decided replaces made a decision, and the extra time phrases are removed."
  },
  {
    "id": "write-3-q2",
    "prompt": "What makes a sentence ambiguous?",
    "options": [
      "It has more than one reasonable meaning.",
      "It uses a strong verb.",
      "It has a clear subject.",
      "It uses a short transition."
    ],
    "correctIndex": 0,
    "explanation": "Ambiguity means a reader could understand the sentence in more than one way."
  },
  {
    "id": "write-3-q3",
    "prompt": "Which sentence fixes the unclear pronoun?",
    "options": [
      "They said the library would close early because it was being repaired.",
      "The librarian said the library would close early because the roof was being repaired.",
      "The librarian said they would close early.",
      "They said it was closing."
    ],
    "correctIndex": 1,
    "explanation": "Naming the librarian and the roof removes the unclear references."
  },
  {
    "id": "write-3-q4",
    "prompt": "Choose the clearest version.",
    "options": [
      "The student only reviewed the notes on the bus.",
      "Only the student reviewed the notes on the bus.",
      "The student reviewed only the notes on the bus.",
      "The only student the notes on the bus reviewed."
    ],
    "correctIndex": 2,
    "explanation": "Only placed before the notes limits the object clearly."
  },
  {
    "id": "write-3-q5",
    "prompt": "Which phrase can be removed without losing meaning in: \"The results show a very clear and obvious trend\"?",
    "options": [
      "The results show",
      "a clear",
      "and obvious",
      "trend"
    ],
    "correctIndex": 2,
    "explanation": "And obvious repeats the idea already expressed by clear."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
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
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'grammar-everyday-1', 23, 'grammar', 'Everyday Grammar: Ordering Food & Drinks',
  'Order meals and drinks politely with would like, countable nouns, and simple requests.',
  'Beginner', 1.0, 'A1–A2', 6,
  ARRAY['ORDERING', 'WOULD LIKE', 'NOUNS']::text[],
  $json$
[
  {
    "heading": "Ordering at a Café",
    "body": "Use \"I would like\" or the short form \"I’d like\" to order politely. Put the item after the phrase, then add the size or extras. Use \"Can I have\" for simple requests.",
    "tag": "WOULD LIKE",
    "examples": [
      {
        "correct": "I’d like a large iced tea, please.",
        "incorrect": "I like a large iced tea, please.",
        "note": "Use would like to make an order now. Like shows a general preference."
      },
      {
        "correct": "Can I have the chicken rice without chili?",
        "incorrect": "Can I having the chicken rice without chili?",
        "note": "After can, use the base verb have, not having."
      },
      {
        "correct": "Could we get two glasses of water?",
        "incorrect": "Could we get two glass of water?",
        "note": "Use the plural glasses after two."
      }
    ]
  },
  {
    "heading": "Countable and Uncountable Orders",
    "body": "Some menu items are countable (one sandwich, two sandwiches). Some are uncountable (rice, water, coffee). Use a cup of, a bowl of, or a bottle of to count uncountable items.",
    "tag": "COUNTABLE NOUNS",
    "examples": [
      {
        "correct": "I’d like a bowl of soup and two sandwiches.",
        "incorrect": "I’d like a bowl of soup and two sandwichs.",
        "note": "The plural of sandwich is sandwiches."
      },
      {
        "correct": "We need three cups of coffee.",
        "incorrect": "We need three coffees cup.",
        "note": "Count coffee through the container: cups of coffee."
      },
      {
        "correct": "She ordered a slice of chocolate cake.",
        "incorrect": "She ordered a chocolate cake slice of.",
        "note": "Use a slice of before the dessert."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "grammar-everyday-1-q1",
    "prompt": "Which sentence orders politely?",
    "options": [
      "I’d like a bowl of noodles, please.",
      "I like a bowl of noodles now.",
      "I am like a bowl of noodles.",
      "I’d liking a bowl of noodles."
    ],
    "correctIndex": 0,
    "explanation": "Use would like (I’d like) to make a polite order."
  },
  {
    "id": "grammar-everyday-1-q2",
    "prompt": "Choose the correct question: \"___ I have a glass of orange juice?\"",
    "options": [
      "Can",
      "Am",
      "Do",
      "Have"
    ],
    "correctIndex": 0,
    "explanation": "Can I have ... is a simple, polite way to ask for something."
  },
  {
    "id": "grammar-everyday-1-q3",
    "prompt": "Which sentence uses the correct plural?",
    "options": [
      "I’d like two sandwiches.",
      "I’d like two sandwichs.",
      "I’d like two sandwich.",
      "I’d like two of sandwiches."
    ],
    "correctIndex": 0,
    "explanation": "The plural of sandwich is sandwiches."
  },
  {
    "id": "grammar-everyday-1-q4",
    "prompt": "Which phrase counts uncountable coffee correctly?",
    "options": [
      "two cups of coffee",
      "two coffee cups",
      "two cup of coffee",
      "two of coffees"
    ],
    "correctIndex": 0,
    "explanation": "Count coffee through its container: cups of coffee."
  },
  {
    "id": "grammar-everyday-1-q5",
    "prompt": "You do not want onion in your meal. What is the most polite request?",
    "options": [
      "Could I have the fried rice without onion?",
      "No onion!",
      "I don’t want onion in it.",
      "Take the onion out."
    ],
    "correctIndex": 0,
    "explanation": "Could I have ... without ... is polite and clear."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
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
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'grammar-everyday-2', 24, 'grammar', 'Everyday Grammar: Making Plans & Invitations',
  'Talk about weekend plans, invite friends, and reschedule politely with clear time phrases.',
  'Intermediate', 1.5, 'B1–B2', 7,
  ARRAY['FUTURE PLANS', 'INVITATIONS', 'RESCHEDULE']::text[],
  $json$
[
  {
    "heading": "Fixed Plans with Present Continuous",
    "body": "Use the present continuous (am/is/are + verb-ing) for plans you already arranged, with a time. It sounds firmer than will. Pair it with \"on Saturday\" or \"at seven\".",
    "tag": "FUTURE PLANS",
    "examples": [
      {
        "correct": "We are meeting at the station at six.",
        "incorrect": "We meet at the station at six.",
        "note": "Use present continuous for an arranged plan with a set time, not present simple."
      },
      {
        "correct": "She is having dinner with her sister tonight.",
        "incorrect": "She is have dinner with her sister tonight.",
        "note": "Use verb-ing after is."
      },
      {
        "correct": "Are you coming to the study group tomorrow?",
        "incorrect": "You are come to the study group tomorrow?",
        "note": "Question form: Are + subject + verb-ing."
      }
    ]
  },
  {
    "heading": "Invite, Accept, and Reschedule",
    "body": "Invite with \"Would you like to...\" or \"Do you want to...\". Accept with \"I’d love to\". To reschedule, say you are sorry and offer a new time.",
    "tag": "INVITATIONS",
    "examples": [
      {
        "correct": "Would you like to join us for lunch on Friday?",
        "incorrect": "Would you liking join us lunch on Friday?",
        "note": "Use to + base verb after would you like."
      },
      {
        "correct": "I’m sorry, I can’t make it. Could we move it to Sunday?",
        "incorrect": "I no come. Move to Sunday.",
        "note": "Name the problem politely and suggest a new time with could we."
      },
      {
        "correct": "Let’s meet in front of the library at five.",
        "incorrect": "Let’s meet library five.",
        "note": "Use in front of for a meeting point and at for a clock time."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "grammar-everyday-2-q1",
    "prompt": "Your friend asks about a plan that is already arranged. Which sentence is best?",
    "options": [
      "I’m flying to Jakarta on Monday morning.",
      "I fly to Jakarta on Monday morning.",
      "I will fly to Jakarta yesterday.",
      "I am fly to Jakarta on Monday morning."
    ],
    "correctIndex": 0,
    "explanation": "Present continuous describes a fixed plan with a set time."
  },
  {
    "id": "grammar-everyday-2-q2",
    "prompt": "Which sentence is a polite invitation?",
    "options": [
      "Would you like to study together this evening?",
      "You study with me now.",
      "You will study together.",
      "Do you studied this evening?"
    ],
    "correctIndex": 0,
    "explanation": "Would you like to ... is a polite way to invite someone."
  },
  {
    "id": "grammar-everyday-2-q3",
    "prompt": "You cannot attend a dinner. What is the best reply?",
    "options": [
      "I’m sorry, I can’t make it. Could we meet on Sunday instead?",
      "No.",
      "I can’t. Why Sunday?",
      "Sorry I am busy so no."
    ],
    "correctIndex": 0,
    "explanation": "Apologize briefly and offer a new time."
  },
  {
    "id": "grammar-everyday-2-q4",
    "prompt": "Choose the correct question form.",
    "options": [
      "Are you coming to the meeting at four?",
      "Do you coming to the meeting at four?",
      "You are coming to the meeting at four?",
      "Are you come to the meeting at four?"
    ],
    "correctIndex": 0,
    "explanation": "Question form: Are + subject + verb-ing?"
  },
  {
    "id": "grammar-everyday-2-q5",
    "prompt": "Which sentence uses the time phrase correctly?",
    "options": [
      "Let’s meet at seven o’clock.",
      "Let’s meet on seven o’clock.",
      "Let’s meet in seven o’clock.",
      "Let’s meet seven o’clock on."
    ],
    "correctIndex": 0,
    "explanation": "Use at for a clock time."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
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
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'reading-everyday-1', 25, 'reading', 'Everyday Reading: Signs, Notices & Messages',
  'Read campus signs, short notices, and chat messages to find times, places, and rules.',
  'Beginner', 1.0, 'A1–A2', 6,
  ARRAY['NOTICES', 'SIGNS', 'DETAILS']::text[],
  $json$
[
  {
    "heading": "Read a Campus Notice",
    "body": "A short notice tells you what, where, and when. Read the title first, then look for a time, a place, and one action you must take.",
    "tag": "NOTICE",
    "passage": "LIBRARY NOTICE\nThe main library closes at 8 p.m. on Friday for cleaning. Students can return books at the drop box near the front door. The study rooms on the second floor stay open until 10 p.m.",
    "keyPoints": [
      "The main library closes at 8 p.m. on Friday.",
      "Students can return books at the drop box near the front door.",
      "The study rooms on the second floor stay open until 10 p.m."
    ],
    "examples": []
  },
  {
    "heading": "Read a Chat Message",
    "body": "Messages often use short forms. Look for the request and the time. Do not stop at the first line; the key detail often sits in the second line.",
    "tag": "MESSAGES",
    "passage": "Dina: Are you still on campus? I left my notebook in room 204. Can you keep it until 5? I will come to the café at 5 to pick it up.",
    "keyPoints": [
      "Dina left her notebook in room 204.",
      "She needs someone to keep it until 5.",
      "She will pick it up at the café at 5."
    ],
    "examples": []
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "reading-everyday-1-q1",
    "prompt": "When does the main library close on Friday?",
    "options": [
      "At 8 p.m.",
      "At 10 p.m.",
      "At 5 p.m.",
      "It stays open all night."
    ],
    "correctIndex": 0,
    "explanation": "The notice says the main library closes at 8 p.m. on Friday."
  },
  {
    "id": "reading-everyday-1-q2",
    "prompt": "Where can students return library books on Friday?",
    "options": [
      "At the drop box near the front door.",
      "At the second floor study rooms.",
      "At the café.",
      "In room 204."
    ],
    "correctIndex": 0,
    "explanation": "The notice names the drop box near the front door."
  },
  {
    "id": "reading-everyday-1-q3",
    "prompt": "Where did Dina leave her notebook?",
    "options": [
      "In room 204.",
      "At the café.",
      "On the campus bus.",
      "In the library."
    ],
    "correctIndex": 0,
    "explanation": "Dina writes that she left it in room 204."
  },
  {
    "id": "reading-everyday-1-q4",
    "prompt": "Why does Dina send the message?",
    "options": [
      "She needs someone to keep her notebook until 5.",
      "She wants to borrow a notebook.",
      "She asks for the café address.",
      "She plans to leave campus at 4."
    ],
    "correctIndex": 0,
    "explanation": "She asks if someone can keep the notebook until 5."
  },
  {
    "id": "reading-everyday-1-q5",
    "prompt": "What time will Dina come to the café?",
    "options": [
      "At 5.",
      "At 8.",
      "At 10.",
      "At 2."
    ],
    "correctIndex": 0,
    "explanation": "She says she will come to the café at 5."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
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
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'reading-everyday-2', 26, 'reading', 'Everyday Reading: Travel Bookings & Confirmations',
  'Find departure times, seat numbers, prices, and refund rules in travel confirmations.',
  'Intermediate', 1.5, 'B1–B2', 7,
  ARRAY['BOOKING', 'SCHEDULE', 'DETAILS']::text[],
  $json$
[
  {
    "heading": "Scan a Booking Confirmation",
    "body": "Confirmations use labels like Date, Time, Seat, and Status. Scan for the label you need first, then read the value beside it. Do not read every line in order.",
    "tag": "BOOKING DETAILS",
    "passage": "BUS BOOKING CONFIRMATION\nTrip: Bandung to Yogyakarta\nDeparture: Saturday, 18 May, 07:30\nGate: Terminal 3, Gate B2\nSeat: 14C\nStatus: Confirmed\nPlease arrive 30 minutes before departure. Tickets cannot be refunded less than 12 hours before the trip.",
    "keyPoints": [
      "The bus leaves at 07:30 on Saturday, 18 May.",
      "Arrive at the gate 30 minutes early, by 07:00.",
      "A refund is possible only more than 12 hours before departure."
    ],
    "examples": []
  },
  {
    "heading": "Compare Two Options",
    "body": "When you compare options, find the field that matters most: price, time, or rules. Two messages can look similar but change the cost or the deadline.",
    "tag": "COMPARE",
    "passage": "HOTEL A: A single room costs Rp350,000 per night. Free cancellation until 24 hours before arrival. Breakfast is not included.\nHOTEL B: A single room costs Rp300,000 per night. Free cancellation until 48 hours before arrival. Breakfast is included.",
    "keyPoints": [
      "Hotel A costs more per night and has a shorter free cancellation window.",
      "Hotel B is cheaper and includes breakfast.",
      "Hotel B needs 48 hours of notice for free cancellation."
    ],
    "examples": []
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "reading-everyday-2-q1",
    "prompt": "What time does the bus leave?",
    "options": [
      "07:30",
      "07:00",
      "12:00",
      "18:00"
    ],
    "correctIndex": 0,
    "explanation": "The confirmation lists the departure time as 07:30."
  },
  {
    "id": "reading-everyday-2-q2",
    "prompt": "What is the passenger’s seat number?",
    "options": [
      "14C",
      "B2",
      "3",
      "18"
    ],
    "correctIndex": 0,
    "explanation": "The booking shows Seat: 14C."
  },
  {
    "id": "reading-everyday-2-q3",
    "prompt": "When should the passenger arrive at the gate?",
    "options": [
      "By 07:00",
      "By 07:30",
      "By 08:00",
      "By 06:00"
    ],
    "correctIndex": 0,
    "explanation": "Arrive 30 minutes before 07:30, which is 07:00."
  },
  {
    "id": "reading-everyday-2-q4",
    "prompt": "Which statement about refunds is true?",
    "options": [
      "A refund is allowed more than 12 hours before departure.",
      "The ticket is never refundable.",
      "A refund is allowed at any time.",
      "A refund is allowed only on Saturday."
    ],
    "correctIndex": 0,
    "explanation": "Tickets cannot be refunded less than 12 hours before the trip, so more than 12 hours is allowed."
  },
  {
    "id": "reading-everyday-2-q5",
    "prompt": "Which hotel gives free breakfast and a longer free cancellation window?",
    "options": [
      "Hotel B",
      "Hotel A",
      "Both hotels",
      "Neither hotel"
    ],
    "correctIndex": 0,
    "explanation": "Hotel B includes breakfast and offers free cancellation until 48 hours before arrival."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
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
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'vocabulary-everyday-1', 27, 'vocabulary', 'Everyday Words: Food, Shopping & Prices',
  'Use everyday words for meals, groceries, receipts, and paying at the counter.',
  'Beginner', 1.0, 'A1–A2', 6,
  ARRAY['FOOD', 'SHOPPING', 'PRICES']::text[],
  $json$
[
  {
    "heading": "At the Café and Food Stall",
    "body": "Learn five words you hear every day when you buy food or drinks. Practice each word inside a short sentence.",
    "tag": "FOOD WORDS",
    "keyPoints": [
      "A menu lists the food and drinks a shop sells.",
      "A receipt is the paper proof that you paid.",
      "Change is the money you get back when you pay more than the price.",
      "Takeaway is food you buy and carry away to eat somewhere else."
    ],
    "vocabulary": [
      {
        "term": "menu",
        "meaning": "the list of food and drinks a shop or café sells"
      },
      {
        "term": "order",
        "meaning": "to ask for food or drinks; also the food you asked for"
      },
      {
        "term": "receipt",
        "meaning": "a small paper that shows you paid"
      },
      {
        "term": "change",
        "meaning": "the money you get back when you pay more than the price"
      },
      {
        "term": "takeaway",
        "meaning": "food you buy and carry away to eat somewhere else"
      }
    ],
    "examples": []
  },
  {
    "heading": "Use the Words in Daily Sentences",
    "body": "Choose the word that fits both the sentence and the situation. Read the words around the blank for clues about money or food.",
    "tag": "IN CONTEXT",
    "examples": [
      {
        "correct": "Can I see the menu, please?",
        "incorrect": "Can I see the receipt for the food list, please?",
        "note": "The menu shows the food list; you read it before you order."
      },
      {
        "correct": "Keep the receipt in case you need to return the item.",
        "incorrect": "Keep the change in case you need to return the item.",
        "note": "The receipt is the proof of purchase; change is only the money returned."
      },
      {
        "correct": "The cashier gave me the wrong change.",
        "incorrect": "The cashier gave me the wrong menu.",
        "note": "Change is the money returned after you pay."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "vocabulary-everyday-1-q1",
    "prompt": "What is a receipt?",
    "options": [
      "A paper that shows you paid",
      "A list of food and drinks",
      "Money returned after paying",
      "Food you take home"
    ],
    "correctIndex": 0,
    "explanation": "A receipt is the paper proof that you paid."
  },
  {
    "id": "vocabulary-everyday-1-q2",
    "prompt": "Choose the best word: \"Can I see the ___, please? I want to check the prices.\"",
    "options": [
      "menu",
      "change",
      "takeaway",
      "receipt"
    ],
    "correctIndex": 0,
    "explanation": "You read the menu to check food prices before ordering."
  },
  {
    "id": "vocabulary-everyday-1-q3",
    "prompt": "What is the money you get back called?",
    "options": [
      "Change",
      "Receipt",
      "Menu",
      "Takeaway"
    ],
    "correctIndex": 0,
    "explanation": "Change is the money returned when you pay more than the price."
  },
  {
    "id": "vocabulary-everyday-1-q4",
    "prompt": "Which sentence uses \"takeaway\" naturally?",
    "options": [
      "I asked for takeaway so I could eat it on the bus.",
      "I asked for takeaway so I could cook the menu.",
      "The receipt gave me takeaway.",
      "Please takeaway the change."
    ],
    "correctIndex": 0,
    "explanation": "Takeaway is food you carry away to eat somewhere else."
  },
  {
    "id": "vocabulary-everyday-1-q5",
    "prompt": "Choose the best word: \"The ___ gave me my change.\"",
    "options": [
      "cashier",
      "menu",
      "receipt",
      "takeaway"
    ],
    "correctIndex": 0,
    "explanation": "The cashier handles payment and returns your change."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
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
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'vocabulary-everyday-2', 28, 'vocabulary', 'Everyday Words: Appointments, Email & Office Talk',
  'Learn words for schedules, rescheduling, deadlines, and polite follow-ups at work and campus.',
  'Intermediate', 1.5, 'B1–B2', 7,
  ARRAY['APPOINTMENTS', 'EMAIL', 'OFFICE']::text[],
  $json$
[
  {
    "heading": "Word Bank for Busy Days",
    "body": "These words appear in emails, group chats, and appointment forms. Read each meaning and the example sentence.",
    "tag": "WORK WORDS",
    "keyPoints": [
      "An appointment is an agreed time to meet someone.",
      "To reschedule means to change a meeting to a new time.",
      "A deadline is the last day or time to finish a task.",
      "To follow up means to check again after a first message."
    ],
    "vocabulary": [
      {
        "term": "appointment",
        "meaning": "an agreed time and place to meet someone"
      },
      {
        "term": "reschedule",
        "meaning": "to change a planned time to a new one"
      },
      {
        "term": "deadline",
        "meaning": "the last time or day to finish something"
      },
      {
        "term": "follow up",
        "meaning": "to check again after an earlier message"
      },
      {
        "term": "confirmation",
        "meaning": "a message that says a booking or request is accepted"
      }
    ],
    "examples": []
  },
  {
    "heading": "Choose the Accurate Word",
    "body": "Several work words look similar but do different jobs. Match the word to the situation: a time you must meet, a time you must finish, or a reply you still need.",
    "tag": "WORD CHOICE",
    "examples": [
      {
        "correct": "I have a dentist appointment at four.",
        "incorrect": "I have a dentist deadline at four.",
        "note": "An appointment is a meeting time, not a task deadline."
      },
      {
        "correct": "Can we reschedule the meeting to Friday?",
        "incorrect": "Can we follow up the meeting to Friday?",
        "note": "Reschedule means move a meeting to a new time."
      },
      {
        "correct": "Please send a confirmation after you receive my payment.",
        "incorrect": "Please send a deadline after you receive my payment.",
        "note": "A confirmation states that a booking or payment is accepted."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "vocabulary-everyday-2-q1",
    "prompt": "Which word means the last day or time to finish a task?",
    "options": [
      "deadline",
      "appointment",
      "confirmation",
      "follow up"
    ],
    "correctIndex": 0,
    "explanation": "A deadline is the last time or day to finish something."
  },
  {
    "id": "vocabulary-everyday-2-q2",
    "prompt": "Choose the best word: \"I need to ___ our lunch to Monday because I have class.\"",
    "options": [
      "reschedule",
      "confirm",
      "follow up",
      "deadline"
    ],
    "correctIndex": 0,
    "explanation": "Reschedule means change a planned time to a new one."
  },
  {
    "id": "vocabulary-everyday-2-q3",
    "prompt": "Your lecturer has not replied to your email. What should you do?",
    "options": [
      "Follow up politely after a day.",
      "Send ten messages on the same hour.",
      "Reschedule the deadline yourself.",
      "Stop checking your inbox forever."
    ],
    "correctIndex": 0,
    "explanation": "Follow up means check again politely after an earlier message."
  },
  {
    "id": "vocabulary-everyday-2-q4",
    "prompt": "What is an appointment?",
    "options": [
      "An agreed time to meet someone",
      "A message that confirms payment",
      "The last day to finish work",
      "A short holiday from work"
    ],
    "correctIndex": 0,
    "explanation": "An appointment is an agreed time and place to meet someone."
  },
  {
    "id": "vocabulary-everyday-2-q5",
    "prompt": "Choose the best word: \"The hotel sent a ___ to show my booking was accepted.\"",
    "options": [
      "confirmation",
      "deadline",
      "appointment",
      "reschedule"
    ],
    "correctIndex": 0,
    "explanation": "A confirmation says a booking or request is accepted."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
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
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'writing-everyday-1', 29, 'writing', 'Everyday Writing: Chats & Short Notes',
  'Write clear short messages, reminders, and notes that friends and classmates understand fast.',
  'Beginner', 1.0, 'A1–A2', 6,
  ARRAY['MESSAGES', 'NOTES', 'CLARITY']::text[],
  $json$
[
  {
    "heading": "A Short Message Needs One Idea",
    "body": "A good short message says who, what, and when in two or three lines. Put the request in the first sentence so the reader does not need to search.",
    "tag": "SHORT MESSAGES",
    "keyPoints": [
      "Start with the request or the news.",
      "Add one clear time or place.",
      "End with a simple question or thank-you."
    ],
    "examples": [
      {
        "correct": "Hi Rani, I will be 15 minutes late. Please start the group meeting without me.",
        "incorrect": "Hi Rani, I have many things today and the bus is slow and class was long and also maybe I will be late?",
        "note": "The correct message gives the key fact and the action Rani should take."
      },
      {
        "correct": "Reminder: bring your student card to the library at 3.",
        "incorrect": "Reminder bring card library 3 maybe important.",
        "note": "A clear reminder names the item, the place, and the time."
      }
    ]
  },
  {
    "heading": "Write a Note That Says What to Do",
    "body": "A note left on a table or door should tell the reader exactly what happened and what to do next. Use short sentences and one action.",
    "tag": "NOTES",
    "examples": [
      {
        "correct": "The water is finished. Please buy two bottles on your way home.",
        "incorrect": "Water finished maybe buy something?",
        "note": "The second sentence names the item and the amount."
      },
      {
        "correct": "I borrowed your calculator for the quiz. You can take it back from my desk.",
        "incorrect": "Your calculator is gone because of me.",
        "note": "State the fact and how the reader can get the item back."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "writing-everyday-1-q1",
    "prompt": "Which message is the clearest?",
    "options": [
      "Hi Dina, I will be 15 minutes late. Please start without me.",
      "Hi Dina, bus late class long and also maybe.",
      "Hi Dina, everything is confusing today.",
      "Hi Dina, I am late because of many reasons you know."
    ],
    "correctIndex": 0,
    "explanation": "It gives the key fact and the action the reader should take."
  },
  {
    "id": "writing-everyday-1-q2",
    "prompt": "What should come first in a short reminder?",
    "options": [
      "The main request or key fact",
      "A long story about your day",
      "A list of unrelated news",
      "An apology in three paragraphs"
    ],
    "correctIndex": 0,
    "explanation": "Put the request or key fact first so the reader sees it at once."
  },
  {
    "id": "writing-everyday-1-q3",
    "prompt": "Which note tells the reader what to do next?",
    "options": [
      "The water is finished. Please buy two bottles on your way home.",
      "The water finished somehow.",
      "Please water two?",
      "Water is gone and I am confused."
    ],
    "correctIndex": 0,
    "explanation": "It names the item and asks for a clear action."
  },
  {
    "id": "writing-everyday-1-q4",
    "prompt": "Which reminder names the item, place, and time?",
    "options": [
      "Reminder: bring your student card to the library at 3.",
      "Reminder bring card maybe.",
      "Bring something to the library on some day.",
      "Reminder at 3, you know the thing."
    ],
    "correctIndex": 0,
    "explanation": "It names the student card, the library, and 3 o’clock."
  },
  {
    "id": "writing-everyday-1-q5",
    "prompt": "You borrowed a friend’s umbrella. Which message is clearest?",
    "options": [
      "I borrowed your umbrella. I will return it after lunch.",
      "Your umbrella was borrowed by a person.",
      "Umbrella story is long.",
      "I took it and forgot everything."
    ],
    "correctIndex": 0,
    "explanation": "It states the fact and when the friend will get the umbrella back."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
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
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'writing-everyday-2', 30, 'writing', 'Everyday Writing: Emails & Requests',
  'Write polite emails to ask for help, book a room, or change a plan with a clear subject line.',
  'Intermediate', 1.5, 'B1–B2', 7,
  ARRAY['EMAIL', 'REQUESTS', 'POLITE TONE']::text[],
  $json$
[
  {
    "heading": "Subject Line, Greeting, Request",
    "body": "A clear email has a short subject line, a polite greeting, and one clear request. State the reason briefly, then say what you need and when. Close with a thank-you.",
    "tag": "EMAIL STRUCTURE",
    "keyPoints": [
      "Subject: name the topic in a few words.",
      "Greeting: use Dear Ms. Putri or Hello Professor, then the name.",
      "Request: one clear action with a deadline.",
      "Closing: thank the reader and sign your name."
    ],
    "examples": [
      {
        "correct": "Subject: Request to move Friday consultation\nDear Ms. Putri,\nI have a class conflict this Friday. Could I move our consultation to Monday at 10 a.m.? Thank you for your understanding.\nBest regards,\nAlya",
        "incorrect": "subject: thing\nhi,\ncan u change my time because i have problem?\nthx",
        "note": "The correct email gives a clear topic, the reason, and a new time in a polite tone."
      },
      {
        "correct": "Subject: Booking a study room on Saturday\nHello Library Desk,\nCould we book room 3 for four students on Saturday from 9 to 11 a.m.? Please confirm if the room is free.\nThank you,\nBima",
        "incorrect": "Subject: room\nGive me a room Saturday morning thanks.",
        "note": "Use could we and please to make a request polite and easy to accept."
      }
    ]
  },
  {
    "heading": "Make a Request Polite and Clear",
    "body": "Choose polite phrases like Could you please... or Would it be possible to.... Avoid direct commands. Always include the date, time, and what you need the reader to do.",
    "tag": "POLITE REQUESTS",
    "examples": [
      {
        "correct": "Would it be possible to extend the deadline to Wednesday?",
        "incorrect": "Give me more time for the assignment.",
        "note": "Asking with would it be possible sounds polite and leaves room for a reply."
      },
      {
        "correct": "Could you please confirm my booking for two seats on 18 May?",
        "incorrect": "Confirm my booking now.",
        "note": "Name the exact booking and add please to keep the tone polite."
      }
    ]
  }
]
$json$::jsonb,
  $json$
[
  {
    "id": "writing-everyday-2-q1",
    "prompt": "What is the best subject line for an email asking to move a consultation?",
    "options": [
      "Request to move Friday consultation",
      "Hi",
      "Problem",
      "Important"
    ],
    "correctIndex": 0,
    "explanation": "A subject line should name the topic in a few clear words."
  },
  {
    "id": "writing-everyday-2-q2",
    "prompt": "Which request is the most polite?",
    "options": [
      "Could you please confirm my booking for two seats?",
      "Confirm my booking now.",
      "You must confirm my booking.",
      "I want confirmation and fast."
    ],
    "correctIndex": 0,
    "explanation": "Could you please ... makes the request polite."
  },
  {
    "id": "writing-everyday-2-q3",
    "prompt": "Which email is clearest for a lecturer?",
    "options": [
      "Could I move our consultation to Monday at 10 a.m.? I have a class conflict on Friday.",
      "Move my time because I am busy.",
      "I have a problem, you know.",
      "Can I change? thx."
    ],
    "correctIndex": 0,
    "explanation": "It states the request, a specific new time, and the reason."
  },
  {
    "id": "writing-everyday-2-q4",
    "prompt": "Which phrase makes a request polite?",
    "options": [
      "Would it be possible to...",
      "Do this right now.",
      "Give me...",
      "You have to..."
    ],
    "correctIndex": 0,
    "explanation": "Would it be possible to ... is a polite way to ask."
  },
  {
    "id": "writing-everyday-2-q5",
    "prompt": "What detail must a booking email include?",
    "options": [
      "Date, time, and what you need the reader to do",
      "Only your name",
      "A long story about your week",
      "The reader’s personal details"
    ],
    "correctIndex": 0,
    "explanation": "A booking request needs a date, a time, and a clear action."
  }
]
$json$::jsonb
)
on conflict (slug) do update set
  sort_order = excluded.sort_order,
  section = excluded.section,
  title = excluded.title,
  description = excluded.description,
  difficulty_level = excluded.difficulty_level,
  difficulty_weight = excluded.difficulty_weight,
  cefr_band = excluded.cefr_band,
  estimated_minutes = excluded.estimated_minutes,
  grammar_tags = excluded.grammar_tags,
  content_body = excluded.content_body,
  quiz_data = excluded.quiz_data;
