-- Graflow: Seed Data (120 English Modules + Quiz Items)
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

-- Generated CEFR expansion. Source: src/lib/curriculumExpansion.json.
update public.courses as course
set cefr_band = levels.cefr_band,
    difficulty_level = levels.difficulty_level,
    difficulty_weight = levels.difficulty_weight
from (values
    ('beg-1', 'A1', 'Beginner', 1),
    ('beg-2', 'A1', 'Beginner', 1),
    ('beg-3', 'A1', 'Beginner', 1),
    ('beg-4', 'A2', 'Beginner', 1),
    ('beg-5', 'A2', 'Beginner', 1),
    ('grammar-everyday-1', 'A2', 'Beginner', 1),
    ('int-1', 'B1', 'Intermediate', 1.5),
    ('int-2', 'B1', 'Intermediate', 1.5),
    ('int-3', 'B1', 'Intermediate', 1.5),
    ('int-4', 'B2', 'Intermediate', 1.5),
    ('int-5', 'B2', 'Intermediate', 1.5),
    ('grammar-everyday-2', 'B2', 'Intermediate', 1.5),
    ('adv-1', 'C1', 'Advanced', 2),
    ('adv-2', 'C1', 'Advanced', 2),
    ('adv-3', 'C2', 'Advanced', 2),
    ('read-1', 'A1', 'Beginner', 1),
    ('read-2', 'A2', 'Beginner', 1),
    ('read-3', 'B1', 'Intermediate', 1.5),
    ('reading-everyday-1', 'B2', 'Intermediate', 1.5),
    ('reading-everyday-2', 'C1', 'Advanced', 2),
    ('vocab-1', 'A1', 'Beginner', 1),
    ('vocab-2', 'A2', 'Beginner', 1),
    ('vocab-3', 'B1', 'Intermediate', 1.5),
    ('vocabulary-everyday-1', 'B2', 'Intermediate', 1.5),
    ('vocabulary-everyday-2', 'C1', 'Advanced', 2),
    ('write-1', 'A1', 'Beginner', 1),
    ('write-2', 'A2', 'Beginner', 1),
    ('write-3', 'B1', 'Intermediate', 1.5),
    ('writing-everyday-1', 'B2', 'Intermediate', 1.5),
    ('writing-everyday-2', 'C1', 'Advanced', 2)
) as levels(slug, cefr_band, difficulty_level, difficulty_weight)
where course.slug = levels.slug;

insert into public.courses (
  slug, sort_order, section, title, description, difficulty_level, difficulty_weight,
  cefr_band, estimated_minutes, grammar_tags, content_body, quiz_data
) values
(
  'cefr-a1-grammar-01', 31, 'grammar', 'Plural Nouns and Quantities',
  'Add -s or -es to regular count nouns for more than one, and match them with plural verbs.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'grammar']::text[],
  $json$[{"heading":"Plural Nouns and Quantities","body":"Add -s or -es to regular count nouns for more than one, and match them with plural verbs.","tag":"A1 grammar","examples":[{"correct":"There are three notebooks on the desk.","incorrect":"There is three notebooks on the desk.","note":"Add -s or -es to regular count nouns for more than one, and match them with plural verbs."}],"keyPoints":["Add -s or -es to regular count nouns for more than one, and match them with plural verbs."]}]$json$::jsonb, $json$[{"id":"cefr-a1-grammar-01-q1","prompt":"Which sentence best applies Plural Nouns and Quantities?","options":["There are three notebooks on the desk.","There is three notebooks on the desk."],"correctIndex":0,"explanation":"Add -s or -es to regular count nouns for more than one, and match them with plural verbs."},{"id":"cefr-a1-grammar-01-q2","prompt":"Which statement describes the focus of Plural Nouns and Quantities?","options":["Add -s or -es to regular count nouns for more than one, and match them with plural verbs.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Add -s or -es to regular count nouns for more than one, and match them with plural verbs."},{"id":"cefr-a1-grammar-01-q3","prompt":"The sentence “There is three notebooks on the desk.” needs a correction. Which option is best?","options":["There is three notebooks on the desk.","There are three notebooks on the desk."],"correctIndex":1,"explanation":"Add -s or -es to regular count nouns for more than one, and match them with plural verbs."},{"id":"cefr-a1-grammar-01-q4","prompt":"Which example follows the lesson guidance?","options":["There are three notebooks on the desk.","There is three notebooks on the desk."],"correctIndex":0,"explanation":"Add -s or -es to regular count nouns for more than one, and match them with plural verbs."},{"id":"cefr-a1-grammar-01-q5","prompt":"What should you check when using Plural Nouns and Quantities?","options":["Add -s or -es to regular count nouns for more than one, and match them with plural verbs.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Add -s or -es to regular count nouns for more than one, and match them with plural verbs."}]$json$::jsonb
),
(
  'cefr-a1-grammar-02', 32, 'grammar', 'Yes/No Questions with Do and Does',
  'Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'grammar']::text[],
  $json$[{"heading":"Yes/No Questions with Do and Does","body":"Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form.","tag":"A1 grammar","examples":[{"correct":"Does your brother study English every day?","incorrect":"Does your brother studies English every day?","note":"Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form."}],"keyPoints":["Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form."]}]$json$::jsonb, $json$[{"id":"cefr-a1-grammar-02-q1","prompt":"Which sentence best applies Yes/No Questions with Do and Does?","options":["Does your brother study English every day?","Does your brother studies English every day?"],"correctIndex":0,"explanation":"Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form."},{"id":"cefr-a1-grammar-02-q2","prompt":"Which statement describes the focus of Yes/No Questions with Do and Does?","options":["Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form."},{"id":"cefr-a1-grammar-02-q3","prompt":"The sentence “Does your brother studies English every day?” needs a correction. Which option is best?","options":["Does your brother studies English every day?","Does your brother study English every day?"],"correctIndex":1,"explanation":"Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form."},{"id":"cefr-a1-grammar-02-q4","prompt":"Which example follows the lesson guidance?","options":["Does your brother study English every day?","Does your brother studies English every day?"],"correctIndex":0,"explanation":"Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form."},{"id":"cefr-a1-grammar-02-q5","prompt":"What should you check when using Yes/No Questions with Do and Does?","options":["Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use do with I, you, we, and they, and does with he, she, and it. Keep the main verb in its base form."}]$json$::jsonb
),
(
  'cefr-a2-grammar-01', 33, 'grammar', 'Countable and Uncountable Quantities',
  'Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'grammar']::text[],
  $json$[{"heading":"Countable and Uncountable Quantities","body":"Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements.","tag":"A2 grammar","examples":[{"correct":"How much water do we need for the recipe?","incorrect":"How many water do we need for the recipe?","note":"Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements."}],"keyPoints":["Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements."]}]$json$::jsonb, $json$[{"id":"cefr-a2-grammar-01-q1","prompt":"Which sentence best applies Countable and Uncountable Quantities?","options":["How much water do we need for the recipe?","How many water do we need for the recipe?"],"correctIndex":0,"explanation":"Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements."},{"id":"cefr-a2-grammar-01-q2","prompt":"Which statement describes the focus of Countable and Uncountable Quantities?","options":["Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements."},{"id":"cefr-a2-grammar-01-q3","prompt":"The sentence “How many water do we need for the recipe?” needs a correction. Which option is best?","options":["How many water do we need for the recipe?","How much water do we need for the recipe?"],"correctIndex":1,"explanation":"Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements."},{"id":"cefr-a2-grammar-01-q4","prompt":"Which example follows the lesson guidance?","options":["How much water do we need for the recipe?","How many water do we need for the recipe?"],"correctIndex":0,"explanation":"Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements."},{"id":"cefr-a2-grammar-01-q5","prompt":"What should you check when using Countable and Uncountable Quantities?","options":["Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use many with countable plural nouns and much with uncountable nouns. Use some in positive offers and statements."}]$json$::jsonb
),
(
  'cefr-a2-grammar-02', 34, 'grammar', 'Prepositions for Movement',
  'Use to for a destination, into for movement inside, and across for movement from one side to another.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'grammar']::text[],
  $json$[{"heading":"Prepositions for Movement","body":"Use to for a destination, into for movement inside, and across for movement from one side to another.","tag":"A2 grammar","examples":[{"correct":"Mira walked across the bridge to the library.","incorrect":"Mira walked between the bridge to the library.","note":"Use to for a destination, into for movement inside, and across for movement from one side to another."}],"keyPoints":["Use to for a destination, into for movement inside, and across for movement from one side to another."]}]$json$::jsonb, $json$[{"id":"cefr-a2-grammar-02-q1","prompt":"Which sentence best applies Prepositions for Movement?","options":["Mira walked across the bridge to the library.","Mira walked between the bridge to the library."],"correctIndex":0,"explanation":"Use to for a destination, into for movement inside, and across for movement from one side to another."},{"id":"cefr-a2-grammar-02-q2","prompt":"Which statement describes the focus of Prepositions for Movement?","options":["Use to for a destination, into for movement inside, and across for movement from one side to another.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use to for a destination, into for movement inside, and across for movement from one side to another."},{"id":"cefr-a2-grammar-02-q3","prompt":"The sentence “Mira walked between the bridge to the library.” needs a correction. Which option is best?","options":["Mira walked between the bridge to the library.","Mira walked across the bridge to the library."],"correctIndex":1,"explanation":"Use to for a destination, into for movement inside, and across for movement from one side to another."},{"id":"cefr-a2-grammar-02-q4","prompt":"Which example follows the lesson guidance?","options":["Mira walked across the bridge to the library.","Mira walked between the bridge to the library."],"correctIndex":0,"explanation":"Use to for a destination, into for movement inside, and across for movement from one side to another."},{"id":"cefr-a2-grammar-02-q5","prompt":"What should you check when using Prepositions for Movement?","options":["Use to for a destination, into for movement inside, and across for movement from one side to another.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use to for a destination, into for movement inside, and across for movement from one side to another."}]$json$::jsonb
),
(
  'cefr-b1-grammar-01', 35, 'grammar', 'Used to and Be Used to',
  'Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'grammar']::text[],
  $json$[{"heading":"Used to and Be Used to","body":"Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now.","tag":"B1 grammar","examples":[{"correct":"She is used to studying in a quiet room.","incorrect":"She is used to study in a quiet room.","note":"Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now."}],"keyPoints":["Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now."]}]$json$::jsonb, $json$[{"id":"cefr-b1-grammar-01-q1","prompt":"Which sentence best applies Used to and Be Used to?","options":["She is used to studying in a quiet room.","She is used to study in a quiet room."],"correctIndex":0,"explanation":"Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now."},{"id":"cefr-b1-grammar-01-q2","prompt":"Which statement describes the focus of Used to and Be Used to?","options":["Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now."},{"id":"cefr-b1-grammar-01-q3","prompt":"The sentence “She is used to study in a quiet room.” needs a correction. Which option is best?","options":["She is used to study in a quiet room.","She is used to studying in a quiet room."],"correctIndex":1,"explanation":"Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now."},{"id":"cefr-b1-grammar-01-q4","prompt":"Which example follows the lesson guidance?","options":["She is used to studying in a quiet room.","She is used to study in a quiet room."],"correctIndex":0,"explanation":"Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now."},{"id":"cefr-b1-grammar-01-q5","prompt":"What should you check when using Used to and Be Used to?","options":["Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use used to plus a base verb for a past habit. Use be used to plus a noun or -ing form for something familiar now."}]$json$::jsonb
),
(
  'cefr-b1-grammar-02', 36, 'grammar', 'Gerunds and Infinitives after Common Verbs',
  'Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'grammar']::text[],
  $json$[{"heading":"Gerunds and Infinitives after Common Verbs","body":"Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning.","tag":"B1 grammar","examples":[{"correct":"They decided to revise the report before class.","incorrect":"They decided revising the report before class.","note":"Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning."}],"keyPoints":["Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning."]}]$json$::jsonb, $json$[{"id":"cefr-b1-grammar-02-q1","prompt":"Which sentence best applies Gerunds and Infinitives after Common Verbs?","options":["They decided to revise the report before class.","They decided revising the report before class."],"correctIndex":0,"explanation":"Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning."},{"id":"cefr-b1-grammar-02-q2","prompt":"Which statement describes the focus of Gerunds and Infinitives after Common Verbs?","options":["Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning."},{"id":"cefr-b1-grammar-02-q3","prompt":"The sentence “They decided revising the report before class.” needs a correction. Which option is best?","options":["They decided revising the report before class.","They decided to revise the report before class."],"correctIndex":1,"explanation":"Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning."},{"id":"cefr-b1-grammar-02-q4","prompt":"Which example follows the lesson guidance?","options":["They decided to revise the report before class.","They decided revising the report before class."],"correctIndex":0,"explanation":"Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning."},{"id":"cefr-b1-grammar-02-q5","prompt":"What should you check when using Gerunds and Infinitives after Common Verbs?","options":["Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Some verbs take an -ing form, while others take to plus a base verb. Learn each verb pattern with its meaning."}]$json$::jsonb
),
(
  'cefr-b2-grammar-01', 37, 'grammar', 'Reported Statements and Tense Shifts',
  'When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'grammar']::text[],
  $json$[{"heading":"Reported Statements and Tense Shifts","body":"When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently.","tag":"B2 grammar","examples":[{"correct":"Rina said that she had finished the draft.","incorrect":"Rina said that I had finished the draft.","note":"When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently."}],"keyPoints":["When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently."]}]$json$::jsonb, $json$[{"id":"cefr-b2-grammar-01-q1","prompt":"Which sentence best applies Reported Statements and Tense Shifts?","options":["Rina said that she had finished the draft.","Rina said that I had finished the draft."],"correctIndex":0,"explanation":"When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently."},{"id":"cefr-b2-grammar-01-q2","prompt":"Which statement describes the focus of Reported Statements and Tense Shifts?","options":["When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently."},{"id":"cefr-b2-grammar-01-q3","prompt":"The sentence “Rina said that I had finished the draft.” needs a correction. Which option is best?","options":["Rina said that I had finished the draft.","Rina said that she had finished the draft."],"correctIndex":1,"explanation":"When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently."},{"id":"cefr-b2-grammar-01-q4","prompt":"Which example follows the lesson guidance?","options":["Rina said that she had finished the draft.","Rina said that I had finished the draft."],"correctIndex":0,"explanation":"When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently."},{"id":"cefr-b2-grammar-01-q5","prompt":"What should you check when using Reported Statements and Tense Shifts?","options":["When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"When reporting a past statement, move the tense back when the original time reference requires it, and update pronouns consistently."}]$json$::jsonb
),
(
  'cefr-b2-grammar-02', 38, 'grammar', 'Noun Clauses after Reporting Verbs',
  'A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'grammar']::text[],
  $json$[{"heading":"Noun Clauses after Reporting Verbs","body":"A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report.","tag":"B2 grammar","examples":[{"correct":"The tutor explained why the answer was incomplete.","incorrect":"The tutor explained why was the answer incomplete.","note":"A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report."}],"keyPoints":["A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report."]}]$json$::jsonb, $json$[{"id":"cefr-b2-grammar-02-q1","prompt":"Which sentence best applies Noun Clauses after Reporting Verbs?","options":["The tutor explained why the answer was incomplete.","The tutor explained why was the answer incomplete."],"correctIndex":0,"explanation":"A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report."},{"id":"cefr-b2-grammar-02-q2","prompt":"Which statement describes the focus of Noun Clauses after Reporting Verbs?","options":["A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report."},{"id":"cefr-b2-grammar-02-q3","prompt":"The sentence “The tutor explained why was the answer incomplete.” needs a correction. Which option is best?","options":["The tutor explained why was the answer incomplete.","The tutor explained why the answer was incomplete."],"correctIndex":1,"explanation":"A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report."},{"id":"cefr-b2-grammar-02-q4","prompt":"Which example follows the lesson guidance?","options":["The tutor explained why the answer was incomplete.","The tutor explained why was the answer incomplete."],"correctIndex":0,"explanation":"A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report."},{"id":"cefr-b2-grammar-02-q5","prompt":"What should you check when using Noun Clauses after Reporting Verbs?","options":["A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"A statement noun clause uses subject-before-verb order after verbs such as explain, believe, and report."}]$json$::jsonb
),
(
  'cefr-c1-grammar-01', 39, 'grammar', 'Inversion after Negative Adverbials',
  'After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'grammar']::text[],
  $json$[{"heading":"Inversion after Negative Adverbials","body":"After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject.","tag":"C1 grammar","examples":[{"correct":"Rarely have researchers observed this pattern in practice.","incorrect":"Rarely researchers have observed this pattern in practice.","note":"After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject."}],"keyPoints":["After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject."]}]$json$::jsonb, $json$[{"id":"cefr-c1-grammar-01-q1","prompt":"Which sentence best applies Inversion after Negative Adverbials?","options":["Rarely have researchers observed this pattern in practice.","Rarely researchers have observed this pattern in practice."],"correctIndex":0,"explanation":"After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject."},{"id":"cefr-c1-grammar-01-q2","prompt":"Which statement describes the focus of Inversion after Negative Adverbials?","options":["After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject."},{"id":"cefr-c1-grammar-01-q3","prompt":"The sentence “Rarely researchers have observed this pattern in practice.” needs a correction. Which option is best?","options":["Rarely researchers have observed this pattern in practice.","Rarely have researchers observed this pattern in practice."],"correctIndex":1,"explanation":"After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject."},{"id":"cefr-c1-grammar-01-q4","prompt":"Which example follows the lesson guidance?","options":["Rarely have researchers observed this pattern in practice.","Rarely researchers have observed this pattern in practice."],"correctIndex":0,"explanation":"After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject."},{"id":"cefr-c1-grammar-01-q5","prompt":"What should you check when using Inversion after Negative Adverbials?","options":["After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"After a fronted negative adverbial such as rarely or never, place the auxiliary before the subject."}]$json$::jsonb
),
(
  'cefr-c1-grammar-02', 40, 'grammar', 'Hedging Claims with Modal Language',
  'Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'grammar']::text[],
  $json$[{"heading":"Hedging Claims with Modal Language","body":"Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty.","tag":"C1 grammar","examples":[{"correct":"The results may indicate a link between sleep and recall.","incorrect":"The results prove a link between sleep and recall.","note":"Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty."}],"keyPoints":["Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty."]}]$json$::jsonb, $json$[{"id":"cefr-c1-grammar-02-q1","prompt":"Which sentence best applies Hedging Claims with Modal Language?","options":["The results may indicate a link between sleep and recall.","The results prove a link between sleep and recall."],"correctIndex":0,"explanation":"Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty."},{"id":"cefr-c1-grammar-02-q2","prompt":"Which statement describes the focus of Hedging Claims with Modal Language?","options":["Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty."},{"id":"cefr-c1-grammar-02-q3","prompt":"The sentence “The results prove a link between sleep and recall.” needs a correction. Which option is best?","options":["The results prove a link between sleep and recall.","The results may indicate a link between sleep and recall."],"correctIndex":1,"explanation":"Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty."},{"id":"cefr-c1-grammar-02-q4","prompt":"Which example follows the lesson guidance?","options":["The results may indicate a link between sleep and recall.","The results prove a link between sleep and recall."],"correctIndex":0,"explanation":"Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty."},{"id":"cefr-c1-grammar-02-q5","prompt":"What should you check when using Hedging Claims with Modal Language?","options":["Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use may, might, appears to, or is likely to when evidence supports a cautious claim rather than certainty."}]$json$::jsonb
),
(
  'cefr-c1-grammar-03', 41, 'grammar', 'Participle Clauses and Clear Subjects',
  'A participle clause should share its subject with the main clause so the opening action has a clear actor.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'grammar']::text[],
  $json$[{"heading":"Participle Clauses and Clear Subjects","body":"A participle clause should share its subject with the main clause so the opening action has a clear actor.","tag":"C1 grammar","examples":[{"correct":"After reviewing the sources, the students wrote a summary.","incorrect":"After reviewing the sources, a summary was written by the students.","note":"A participle clause should share its subject with the main clause so the opening action has a clear actor."}],"keyPoints":["A participle clause should share its subject with the main clause so the opening action has a clear actor."]}]$json$::jsonb, $json$[{"id":"cefr-c1-grammar-03-q1","prompt":"Which sentence best applies Participle Clauses and Clear Subjects?","options":["After reviewing the sources, the students wrote a summary.","After reviewing the sources, a summary was written by the students."],"correctIndex":0,"explanation":"A participle clause should share its subject with the main clause so the opening action has a clear actor."},{"id":"cefr-c1-grammar-03-q2","prompt":"Which statement describes the focus of Participle Clauses and Clear Subjects?","options":["A participle clause should share its subject with the main clause so the opening action has a clear actor.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"A participle clause should share its subject with the main clause so the opening action has a clear actor."},{"id":"cefr-c1-grammar-03-q3","prompt":"The sentence “After reviewing the sources, a summary was written by the students.” needs a correction. Which option is best?","options":["After reviewing the sources, a summary was written by the students.","After reviewing the sources, the students wrote a summary."],"correctIndex":1,"explanation":"A participle clause should share its subject with the main clause so the opening action has a clear actor."},{"id":"cefr-c1-grammar-03-q4","prompt":"Which example follows the lesson guidance?","options":["After reviewing the sources, the students wrote a summary.","After reviewing the sources, a summary was written by the students."],"correctIndex":0,"explanation":"A participle clause should share its subject with the main clause so the opening action has a clear actor."},{"id":"cefr-c1-grammar-03-q5","prompt":"What should you check when using Participle Clauses and Clear Subjects?","options":["A participle clause should share its subject with the main clause so the opening action has a clear actor.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"A participle clause should share its subject with the main clause so the opening action has a clear actor."}]$json$::jsonb
),
(
  'cefr-c2-grammar-01', 42, 'grammar', 'Mandative Subjunctive in Formal English',
  'After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'grammar']::text[],
  $json$[{"heading":"Mandative Subjunctive in Formal English","body":"After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend.","tag":"C2 grammar","examples":[{"correct":"The panel recommended that each applicant submit a writing sample.","incorrect":"The panel recommended that each applicant submits a writing sample.","note":"After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend."}],"keyPoints":["After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend."]}]$json$::jsonb, $json$[{"id":"cefr-c2-grammar-01-q1","prompt":"Which sentence best applies Mandative Subjunctive in Formal English?","options":["The panel recommended that each applicant submit a writing sample.","The panel recommended that each applicant submits a writing sample."],"correctIndex":0,"explanation":"After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend."},{"id":"cefr-c2-grammar-01-q2","prompt":"Which statement describes the focus of Mandative Subjunctive in Formal English?","options":["After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend."},{"id":"cefr-c2-grammar-01-q3","prompt":"The sentence “The panel recommended that each applicant submits a writing sample.” needs a correction. Which option is best?","options":["The panel recommended that each applicant submits a writing sample.","The panel recommended that each applicant submit a writing sample."],"correctIndex":1,"explanation":"After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend."},{"id":"cefr-c2-grammar-01-q4","prompt":"Which example follows the lesson guidance?","options":["The panel recommended that each applicant submit a writing sample.","The panel recommended that each applicant submits a writing sample."],"correctIndex":0,"explanation":"After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend."},{"id":"cefr-c2-grammar-01-q5","prompt":"What should you check when using Mandative Subjunctive in Formal English?","options":["After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"After formal verbs of recommendation or necessity, use the base verb in a that-clause: the committee recommended that he attend."}]$json$::jsonb
),
(
  'cefr-c2-grammar-02', 43, 'grammar', 'Cleft Sentences for Controlled Emphasis',
  'Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'grammar']::text[],
  $json$[{"heading":"Cleft Sentences for Controlled Emphasis","body":"Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear.","tag":"C2 grammar","examples":[{"correct":"It was the final paragraph that clarified the writer's position.","incorrect":"It was the final paragraph which clarified was the writer's position.","note":"Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear."}],"keyPoints":["Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear."]}]$json$::jsonb, $json$[{"id":"cefr-c2-grammar-02-q1","prompt":"Which sentence best applies Cleft Sentences for Controlled Emphasis?","options":["It was the final paragraph that clarified the writer's position.","It was the final paragraph which clarified was the writer's position."],"correctIndex":0,"explanation":"Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear."},{"id":"cefr-c2-grammar-02-q2","prompt":"Which statement describes the focus of Cleft Sentences for Controlled Emphasis?","options":["Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear."},{"id":"cefr-c2-grammar-02-q3","prompt":"The sentence “It was the final paragraph which clarified was the writer's position.” needs a correction. Which option is best?","options":["It was the final paragraph which clarified was the writer's position.","It was the final paragraph that clarified the writer's position."],"correctIndex":1,"explanation":"Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear."},{"id":"cefr-c2-grammar-02-q4","prompt":"Which example follows the lesson guidance?","options":["It was the final paragraph that clarified the writer's position.","It was the final paragraph which clarified was the writer's position."],"correctIndex":0,"explanation":"Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear."},{"id":"cefr-c2-grammar-02-q5","prompt":"What should you check when using Cleft Sentences for Controlled Emphasis?","options":["Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use it-clefts and wh-clefts to foreground one piece of information while keeping the rest of the sentence clear."}]$json$::jsonb
),
(
  'cefr-c2-grammar-03', 44, 'grammar', 'Ellipsis and Substitution in Formal Discourse',
  'Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'grammar']::text[],
  $json$[{"heading":"Ellipsis and Substitution in Formal Discourse","body":"Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context.","tag":"C2 grammar","examples":[{"correct":"The first group revised its proposal, and the second did so as well.","incorrect":"The first group revised its proposal, and the second did so revised it as well.","note":"Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context."}],"keyPoints":["Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context."]}]$json$::jsonb, $json$[{"id":"cefr-c2-grammar-03-q1","prompt":"Which sentence best applies Ellipsis and Substitution in Formal Discourse?","options":["The first group revised its proposal, and the second did so as well.","The first group revised its proposal, and the second did so revised it as well."],"correctIndex":0,"explanation":"Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context."},{"id":"cefr-c2-grammar-03-q2","prompt":"Which statement describes the focus of Ellipsis and Substitution in Formal Discourse?","options":["Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context."},{"id":"cefr-c2-grammar-03-q3","prompt":"The sentence “The first group revised its proposal, and the second did so revised it as well.” needs a correction. Which option is best?","options":["The first group revised its proposal, and the second did so revised it as well.","The first group revised its proposal, and the second did so as well."],"correctIndex":1,"explanation":"Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context."},{"id":"cefr-c2-grammar-03-q4","prompt":"Which example follows the lesson guidance?","options":["The first group revised its proposal, and the second did so as well.","The first group revised its proposal, and the second did so revised it as well."],"correctIndex":0,"explanation":"Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context."},{"id":"cefr-c2-grammar-03-q5","prompt":"What should you check when using Ellipsis and Substitution in Formal Discourse?","options":["Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Use a clear substitute such as do so, one, or that when the omitted words are easy to recover from context."}]$json$::jsonb
),
(
  'cefr-c2-grammar-04', 45, 'grammar', 'Scope and Placement of Limiting Adverbs',
  'Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'grammar']::text[],
  $json$[{"heading":"Scope and Placement of Limiting Adverbs","body":"Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted.","tag":"C2 grammar","examples":[{"correct":"Only the second sample showed a measurable change.","incorrect":"The second sample only showed a measurable change in the chart.","note":"Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted."}],"keyPoints":["Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted."]}]$json$::jsonb, $json$[{"id":"cefr-c2-grammar-04-q1","prompt":"Which sentence best applies Scope and Placement of Limiting Adverbs?","options":["Only the second sample showed a measurable change.","The second sample only showed a measurable change in the chart."],"correctIndex":0,"explanation":"Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted."},{"id":"cefr-c2-grammar-04-q2","prompt":"Which statement describes the focus of Scope and Placement of Limiting Adverbs?","options":["Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted."},{"id":"cefr-c2-grammar-04-q3","prompt":"The sentence “The second sample only showed a measurable change in the chart.” needs a correction. Which option is best?","options":["The second sample only showed a measurable change in the chart.","Only the second sample showed a measurable change."],"correctIndex":1,"explanation":"Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted."},{"id":"cefr-c2-grammar-04-q4","prompt":"Which example follows the lesson guidance?","options":["Only the second sample showed a measurable change.","The second sample only showed a measurable change in the chart."],"correctIndex":0,"explanation":"Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted."},{"id":"cefr-c2-grammar-04-q5","prompt":"What should you check when using Scope and Placement of Limiting Adverbs?","options":["Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted.","Every English sentence uses the same word order and verb form.","Grammar choices can be ignored whenever the general meaning is clear.","Longer sentences are always more accurate than shorter sentences."],"correctIndex":0,"explanation":"Place only next to the phrase it limits so readers can tell exactly which condition or result is restricted."}]$json$::jsonb
),
(
  'cefr-a1-reading-01', 46, 'reading', 'Reading Labels and Short Forms',
  'Scan labels and forms for names, dates, locations, and required fields before reading small print.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'reading']::text[],
  $json$[{"heading":"Reading Labels and Short Forms","body":"Scan labels and forms for names, dates, locations, and required fields before reading small print.","tag":"A1 reading","examples":[{"correct":"The form asks for a name, student number, and contact email.","incorrect":"The form asks only for a favorite book.","note":"Scan labels and forms for names, dates, locations, and required fields before reading small print."}],"keyPoints":["Scan labels and forms for names, dates, locations, and required fields before reading small print."],"passage":"The form asks for a name, student number, and contact email."}]$json$::jsonb, $json$[{"id":"cefr-a1-reading-01-q1","prompt":"Which sentence best applies Reading Labels and Short Forms?","options":["The form asks for a name, student number, and contact email.","The form asks only for a favorite book."],"correctIndex":0,"explanation":"Scan labels and forms for names, dates, locations, and required fields before reading small print."},{"id":"cefr-a1-reading-01-q2","prompt":"Which statement describes the focus of Reading Labels and Short Forms?","options":["Scan labels and forms for names, dates, locations, and required fields before reading small print.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Scan labels and forms for names, dates, locations, and required fields before reading small print."},{"id":"cefr-a1-reading-01-q3","prompt":"The sentence “The form asks only for a favorite book.” needs a correction. Which option is best?","options":["The form asks only for a favorite book.","The form asks for a name, student number, and contact email."],"correctIndex":1,"explanation":"Scan labels and forms for names, dates, locations, and required fields before reading small print."},{"id":"cefr-a1-reading-01-q4","prompt":"Which example follows the lesson guidance?","options":["The form asks for a name, student number, and contact email.","The form asks only for a favorite book."],"correctIndex":0,"explanation":"Scan labels and forms for names, dates, locations, and required fields before reading small print."},{"id":"cefr-a1-reading-01-q5","prompt":"What should you check when using Reading Labels and Short Forms?","options":["Scan labels and forms for names, dates, locations, and required fields before reading small print.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Scan labels and forms for names, dates, locations, and required fields before reading small print."}]$json$::jsonb
),
(
  'cefr-a1-reading-02', 47, 'reading', 'Following Steps in Simple Instructions',
  'Notice sequence words such as first, next, and finally to keep instructions in the correct order.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'reading']::text[],
  $json$[{"heading":"Following Steps in Simple Instructions","body":"Notice sequence words such as first, next, and finally to keep instructions in the correct order.","tag":"A1 reading","examples":[{"correct":"First, open the course page; next, choose the week; finally, download the notes.","incorrect":"Finally, choose the week; first, download the notes; next, open the course page.","note":"Notice sequence words such as first, next, and finally to keep instructions in the correct order."}],"keyPoints":["Notice sequence words such as first, next, and finally to keep instructions in the correct order."],"passage":"First, open the course page; next, choose the week; finally, download the notes."}]$json$::jsonb, $json$[{"id":"cefr-a1-reading-02-q1","prompt":"Which sentence best applies Following Steps in Simple Instructions?","options":["First, open the course page; next, choose the week; finally, download the notes.","Finally, choose the week; first, download the notes; next, open the course page."],"correctIndex":0,"explanation":"Notice sequence words such as first, next, and finally to keep instructions in the correct order."},{"id":"cefr-a1-reading-02-q2","prompt":"Which statement describes the focus of Following Steps in Simple Instructions?","options":["Notice sequence words such as first, next, and finally to keep instructions in the correct order.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Notice sequence words such as first, next, and finally to keep instructions in the correct order."},{"id":"cefr-a1-reading-02-q3","prompt":"The sentence “Finally, choose the week; first, download the notes; next, open the course page.” needs a correction. Which option is best?","options":["Finally, choose the week; first, download the notes; next, open the course page.","First, open the course page; next, choose the week; finally, download the notes."],"correctIndex":1,"explanation":"Notice sequence words such as first, next, and finally to keep instructions in the correct order."},{"id":"cefr-a1-reading-02-q4","prompt":"Which example follows the lesson guidance?","options":["First, open the course page; next, choose the week; finally, download the notes.","Finally, choose the week; first, download the notes; next, open the course page."],"correctIndex":0,"explanation":"Notice sequence words such as first, next, and finally to keep instructions in the correct order."},{"id":"cefr-a1-reading-02-q5","prompt":"What should you check when using Following Steps in Simple Instructions?","options":["Notice sequence words such as first, next, and finally to keep instructions in the correct order.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Notice sequence words such as first, next, and finally to keep instructions in the correct order."}]$json$::jsonb
),
(
  'cefr-a1-reading-03', 48, 'reading', 'Finding People and Places in a Timetable',
  'Match a person''s name with the time and location shown in the same row or entry.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'reading']::text[],
  $json$[{"heading":"Finding People and Places in a Timetable","body":"Match a person's name with the time and location shown in the same row or entry.","tag":"A1 reading","examples":[{"correct":"At 10:30, Professor Imani meets students in Room 204.","incorrect":"At 10:30, Professor Imani meets students in Room 402.","note":"Match a person's name with the time and location shown in the same row or entry."}],"keyPoints":["Match a person's name with the time and location shown in the same row or entry."],"passage":"At 10:30, Professor Imani meets students in Room 204."}]$json$::jsonb, $json$[{"id":"cefr-a1-reading-03-q1","prompt":"Which sentence best applies Finding People and Places in a Timetable?","options":["At 10:30, Professor Imani meets students in Room 204.","At 10:30, Professor Imani meets students in Room 402."],"correctIndex":0,"explanation":"Match a person's name with the time and location shown in the same row or entry."},{"id":"cefr-a1-reading-03-q2","prompt":"Which statement describes the focus of Finding People and Places in a Timetable?","options":["Match a person's name with the time and location shown in the same row or entry.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Match a person's name with the time and location shown in the same row or entry."},{"id":"cefr-a1-reading-03-q3","prompt":"The sentence “At 10:30, Professor Imani meets students in Room 402.” needs a correction. Which option is best?","options":["At 10:30, Professor Imani meets students in Room 402.","At 10:30, Professor Imani meets students in Room 204."],"correctIndex":1,"explanation":"Match a person's name with the time and location shown in the same row or entry."},{"id":"cefr-a1-reading-03-q4","prompt":"Which example follows the lesson guidance?","options":["At 10:30, Professor Imani meets students in Room 204.","At 10:30, Professor Imani meets students in Room 402."],"correctIndex":0,"explanation":"Match a person's name with the time and location shown in the same row or entry."},{"id":"cefr-a1-reading-03-q5","prompt":"What should you check when using Finding People and Places in a Timetable?","options":["Match a person's name with the time and location shown in the same row or entry.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Match a person's name with the time and location shown in the same row or entry."}]$json$::jsonb
),
(
  'cefr-a1-reading-04', 49, 'reading', 'Recognizing Basic Cause and Result',
  'Words such as because and so connect a reason with its result; check which event comes first.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'reading']::text[],
  $json$[{"heading":"Recognizing Basic Cause and Result","body":"Words such as because and so connect a reason with its result; check which event comes first.","tag":"A1 reading","examples":[{"correct":"The bus was delayed, so the class started ten minutes late.","incorrect":"The class started late, so the bus was delayed before it arrived.","note":"Words such as because and so connect a reason with its result; check which event comes first."}],"keyPoints":["Words such as because and so connect a reason with its result; check which event comes first."],"passage":"The bus was delayed, so the class started ten minutes late."}]$json$::jsonb, $json$[{"id":"cefr-a1-reading-04-q1","prompt":"Which sentence best applies Recognizing Basic Cause and Result?","options":["The bus was delayed, so the class started ten minutes late.","The class started late, so the bus was delayed before it arrived."],"correctIndex":0,"explanation":"Words such as because and so connect a reason with its result; check which event comes first."},{"id":"cefr-a1-reading-04-q2","prompt":"Which statement describes the focus of Recognizing Basic Cause and Result?","options":["Words such as because and so connect a reason with its result; check which event comes first.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Words such as because and so connect a reason with its result; check which event comes first."},{"id":"cefr-a1-reading-04-q3","prompt":"The sentence “The class started late, so the bus was delayed before it arrived.” needs a correction. Which option is best?","options":["The class started late, so the bus was delayed before it arrived.","The bus was delayed, so the class started ten minutes late."],"correctIndex":1,"explanation":"Words such as because and so connect a reason with its result; check which event comes first."},{"id":"cefr-a1-reading-04-q4","prompt":"Which example follows the lesson guidance?","options":["The bus was delayed, so the class started ten minutes late.","The class started late, so the bus was delayed before it arrived."],"correctIndex":0,"explanation":"Words such as because and so connect a reason with its result; check which event comes first."},{"id":"cefr-a1-reading-04-q5","prompt":"What should you check when using Recognizing Basic Cause and Result?","options":["Words such as because and so connect a reason with its result; check which event comes first.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Words such as because and so connect a reason with its result; check which event comes first."}]$json$::jsonb
),
(
  'cefr-a2-reading-01', 50, 'reading', 'Topic Sentences in Short Paragraphs',
  'Find the sentence that covers the paragraph''s main point, then check how the other sentences support it.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'reading']::text[],
  $json$[{"heading":"Topic Sentences in Short Paragraphs","body":"Find the sentence that covers the paragraph's main point, then check how the other sentences support it.","tag":"A2 reading","examples":[{"correct":"The campus garden gives students a quiet place to take a break.","incorrect":"One bench in the garden is painted blue.","note":"Find the sentence that covers the paragraph's main point, then check how the other sentences support it."}],"keyPoints":["Find the sentence that covers the paragraph's main point, then check how the other sentences support it."],"passage":"The campus garden gives students a quiet place to take a break."}]$json$::jsonb, $json$[{"id":"cefr-a2-reading-01-q1","prompt":"Which sentence best applies Topic Sentences in Short Paragraphs?","options":["The campus garden gives students a quiet place to take a break.","One bench in the garden is painted blue."],"correctIndex":0,"explanation":"Find the sentence that covers the paragraph's main point, then check how the other sentences support it."},{"id":"cefr-a2-reading-01-q2","prompt":"Which statement describes the focus of Topic Sentences in Short Paragraphs?","options":["Find the sentence that covers the paragraph's main point, then check how the other sentences support it.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Find the sentence that covers the paragraph's main point, then check how the other sentences support it."},{"id":"cefr-a2-reading-01-q3","prompt":"The sentence “One bench in the garden is painted blue.” needs a correction. Which option is best?","options":["One bench in the garden is painted blue.","The campus garden gives students a quiet place to take a break."],"correctIndex":1,"explanation":"Find the sentence that covers the paragraph's main point, then check how the other sentences support it."},{"id":"cefr-a2-reading-01-q4","prompt":"Which example follows the lesson guidance?","options":["The campus garden gives students a quiet place to take a break.","One bench in the garden is painted blue."],"correctIndex":0,"explanation":"Find the sentence that covers the paragraph's main point, then check how the other sentences support it."},{"id":"cefr-a2-reading-01-q5","prompt":"What should you check when using Topic Sentences in Short Paragraphs?","options":["Find the sentence that covers the paragraph's main point, then check how the other sentences support it.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Find the sentence that covers the paragraph's main point, then check how the other sentences support it."}]$json$::jsonb
),
(
  'cefr-a2-reading-02', 51, 'reading', 'Comparing Information across Two Notices',
  'Compare the same detail in both notices, such as date, place, cost, or who can attend.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'reading']::text[],
  $json$[{"heading":"Comparing Information across Two Notices","body":"Compare the same detail in both notices, such as date, place, cost, or who can attend.","tag":"A2 reading","examples":[{"correct":"Both notices list Friday as the registration deadline.","incorrect":"One notice lists Friday, so both events must be on Friday.","note":"Compare the same detail in both notices, such as date, place, cost, or who can attend."}],"keyPoints":["Compare the same detail in both notices, such as date, place, cost, or who can attend."],"passage":"Both notices list Friday as the registration deadline."}]$json$::jsonb, $json$[{"id":"cefr-a2-reading-02-q1","prompt":"Which sentence best applies Comparing Information across Two Notices?","options":["Both notices list Friday as the registration deadline.","One notice lists Friday, so both events must be on Friday."],"correctIndex":0,"explanation":"Compare the same detail in both notices, such as date, place, cost, or who can attend."},{"id":"cefr-a2-reading-02-q2","prompt":"Which statement describes the focus of Comparing Information across Two Notices?","options":["Compare the same detail in both notices, such as date, place, cost, or who can attend.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Compare the same detail in both notices, such as date, place, cost, or who can attend."},{"id":"cefr-a2-reading-02-q3","prompt":"The sentence “One notice lists Friday, so both events must be on Friday.” needs a correction. Which option is best?","options":["One notice lists Friday, so both events must be on Friday.","Both notices list Friday as the registration deadline."],"correctIndex":1,"explanation":"Compare the same detail in both notices, such as date, place, cost, or who can attend."},{"id":"cefr-a2-reading-02-q4","prompt":"Which example follows the lesson guidance?","options":["Both notices list Friday as the registration deadline.","One notice lists Friday, so both events must be on Friday."],"correctIndex":0,"explanation":"Compare the same detail in both notices, such as date, place, cost, or who can attend."},{"id":"cefr-a2-reading-02-q5","prompt":"What should you check when using Comparing Information across Two Notices?","options":["Compare the same detail in both notices, such as date, place, cost, or who can attend.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Compare the same detail in both notices, such as date, place, cost, or who can attend."}]$json$::jsonb
),
(
  'cefr-a2-reading-03', 52, 'reading', 'Pronoun Reference in a Paragraph',
  'Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'reading']::text[],
  $json$[{"heading":"Pronoun Reference in a Paragraph","body":"Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to.","tag":"A2 reading","examples":[{"correct":"The tutors shared their notes with the new students.","incorrect":"The tutors shared its notes with the new students.","note":"Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to."}],"keyPoints":["Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to."],"passage":"The tutors shared their notes with the new students."}]$json$::jsonb, $json$[{"id":"cefr-a2-reading-03-q1","prompt":"Which sentence best applies Pronoun Reference in a Paragraph?","options":["The tutors shared their notes with the new students.","The tutors shared its notes with the new students."],"correctIndex":0,"explanation":"Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to."},{"id":"cefr-a2-reading-03-q2","prompt":"Which statement describes the focus of Pronoun Reference in a Paragraph?","options":["Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to."},{"id":"cefr-a2-reading-03-q3","prompt":"The sentence “The tutors shared its notes with the new students.” needs a correction. Which option is best?","options":["The tutors shared its notes with the new students.","The tutors shared their notes with the new students."],"correctIndex":1,"explanation":"Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to."},{"id":"cefr-a2-reading-03-q4","prompt":"Which example follows the lesson guidance?","options":["The tutors shared their notes with the new students.","The tutors shared its notes with the new students."],"correctIndex":0,"explanation":"Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to."},{"id":"cefr-a2-reading-03-q5","prompt":"What should you check when using Pronoun Reference in a Paragraph?","options":["Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Look back to the nearest noun that agrees in number and meaning when identifying what a pronoun refers to."}]$json$::jsonb
),
(
  'cefr-a2-reading-04', 53, 'reading', 'Making a Supported Simple Inference',
  'Combine two stated details to infer a likely idea, but do not add facts the passage never gives.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'reading']::text[],
  $json$[{"heading":"Making a Supported Simple Inference","body":"Combine two stated details to infer a likely idea, but do not add facts the passage never gives.","tag":"A2 reading","examples":[{"correct":"The room is dark and the projector is on, so a presentation may be starting.","incorrect":"The room is dark, so the building has closed for the day.","note":"Combine two stated details to infer a likely idea, but do not add facts the passage never gives."}],"keyPoints":["Combine two stated details to infer a likely idea, but do not add facts the passage never gives."],"passage":"The room is dark and the projector is on, so a presentation may be starting."}]$json$::jsonb, $json$[{"id":"cefr-a2-reading-04-q1","prompt":"Which sentence best applies Making a Supported Simple Inference?","options":["The room is dark and the projector is on, so a presentation may be starting.","The room is dark, so the building has closed for the day."],"correctIndex":0,"explanation":"Combine two stated details to infer a likely idea, but do not add facts the passage never gives."},{"id":"cefr-a2-reading-04-q2","prompt":"Which statement describes the focus of Making a Supported Simple Inference?","options":["Combine two stated details to infer a likely idea, but do not add facts the passage never gives.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Combine two stated details to infer a likely idea, but do not add facts the passage never gives."},{"id":"cefr-a2-reading-04-q3","prompt":"The sentence “The room is dark, so the building has closed for the day.” needs a correction. Which option is best?","options":["The room is dark, so the building has closed for the day.","The room is dark and the projector is on, so a presentation may be starting."],"correctIndex":1,"explanation":"Combine two stated details to infer a likely idea, but do not add facts the passage never gives."},{"id":"cefr-a2-reading-04-q4","prompt":"Which example follows the lesson guidance?","options":["The room is dark and the projector is on, so a presentation may be starting.","The room is dark, so the building has closed for the day."],"correctIndex":0,"explanation":"Combine two stated details to infer a likely idea, but do not add facts the passage never gives."},{"id":"cefr-a2-reading-04-q5","prompt":"What should you check when using Making a Supported Simple Inference?","options":["Combine two stated details to infer a likely idea, but do not add facts the passage never gives.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Combine two stated details to infer a likely idea, but do not add facts the passage never gives."}]$json$::jsonb
),
(
  'cefr-b1-reading-01', 54, 'reading', 'Claims and Evidence in an Article',
  'Separate the writer''s claim from the evidence offered to support it, and check whether the evidence is specific.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'reading']::text[],
  $json$[{"heading":"Claims and Evidence in an Article","body":"Separate the writer's claim from the evidence offered to support it, and check whether the evidence is specific.","tag":"B1 reading","examples":[{"correct":"The survey found that 68 students used the study room each week.","incorrect":"Everyone agrees that the study room is the best place on campus.","note":"Separate the writer's claim from the evidence offered to support it, and check whether the evidence is specific."}],"keyPoints":["Separate the writer's claim from the evidence offered to support it, and check whether the evidence is specific."],"passage":"The survey found that 68 students used the study room each week."}]$json$::jsonb, $json$[{"id":"cefr-b1-reading-01-q1","prompt":"Which sentence best applies Claims and Evidence in an Article?","options":["The survey found that 68 students used the study room each week.","Everyone agrees that the study room is the best place on campus."],"correctIndex":0,"explanation":"Separate the writer's claim from the evidence offered to support it, and check whether the evidence is specific."},{"id":"cefr-b1-reading-01-q2","prompt":"Which statement describes the focus of Claims and Evidence in an Article?","options":["Separate the writer's claim from the evidence offered to support it, and check whether the evidence is specific.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Separate the writer's claim from the evidence offered to support it, and check whether the evidence is specific."},{"id":"cefr-b1-reading-01-q3","prompt":"The sentence “Everyone agrees that the study room is the best place on campus.” needs a correction. Which option is best?","options":["Everyone agrees that the study room is the best place on campus.","The survey found that 68 students used the study room each week."],"correctIndex":1,"explanation":"Separate the writer's claim from the evidence offered to support it, and check whether the evidence is specific."},{"id":"cefr-b1-reading-01-q4","prompt":"Which example follows the lesson guidance?","options":["The survey found that 68 students used the study room each week.","Everyone agrees that the study room is the best place on campus."],"correctIndex":0,"explanation":"Separate the writer's claim from the evidence offered to support it, and check whether the evidence is specific."},{"id":"cefr-b1-reading-01-q5","prompt":"What should you check when using Claims and Evidence in an Article?","options":["Separate the writer's claim from the evidence offered to support it, and check whether the evidence is specific.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Separate the writer's claim from the evidence offered to support it, and check whether the evidence is specific."}]$json$::jsonb
),
(
  'cefr-b1-reading-02', 55, 'reading', 'Author''s Purpose and Intended Reader',
  'Use the text''s details and tone to infer whether the writer aims to inform, persuade, explain, or instruct.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'reading']::text[],
  $json$[{"heading":"Author's Purpose and Intended Reader","body":"Use the text's details and tone to infer whether the writer aims to inform, persuade, explain, or instruct.","tag":"B1 reading","examples":[{"correct":"The notice lists three steps for renewing a library card.","incorrect":"The notice tells readers that the library is more beautiful than nearby buildings.","note":"Use the text's details and tone to infer whether the writer aims to inform, persuade, explain, or instruct."}],"keyPoints":["Use the text's details and tone to infer whether the writer aims to inform, persuade, explain, or instruct."],"passage":"The notice lists three steps for renewing a library card."}]$json$::jsonb, $json$[{"id":"cefr-b1-reading-02-q1","prompt":"Which sentence best applies Author's Purpose and Intended Reader?","options":["The notice lists three steps for renewing a library card.","The notice tells readers that the library is more beautiful than nearby buildings."],"correctIndex":0,"explanation":"Use the text's details and tone to infer whether the writer aims to inform, persuade, explain, or instruct."},{"id":"cefr-b1-reading-02-q2","prompt":"Which statement describes the focus of Author's Purpose and Intended Reader?","options":["Use the text's details and tone to infer whether the writer aims to inform, persuade, explain, or instruct.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Use the text's details and tone to infer whether the writer aims to inform, persuade, explain, or instruct."},{"id":"cefr-b1-reading-02-q3","prompt":"The sentence “The notice tells readers that the library is more beautiful than nearby buildings.” needs a correction. Which option is best?","options":["The notice tells readers that the library is more beautiful than nearby buildings.","The notice lists three steps for renewing a library card."],"correctIndex":1,"explanation":"Use the text's details and tone to infer whether the writer aims to inform, persuade, explain, or instruct."},{"id":"cefr-b1-reading-02-q4","prompt":"Which example follows the lesson guidance?","options":["The notice lists three steps for renewing a library card.","The notice tells readers that the library is more beautiful than nearby buildings."],"correctIndex":0,"explanation":"Use the text's details and tone to infer whether the writer aims to inform, persuade, explain, or instruct."},{"id":"cefr-b1-reading-02-q5","prompt":"What should you check when using Author's Purpose and Intended Reader?","options":["Use the text's details and tone to infer whether the writer aims to inform, persuade, explain, or instruct.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Use the text's details and tone to infer whether the writer aims to inform, persuade, explain, or instruct."}]$json$::jsonb
),
(
  'cefr-b1-reading-03', 56, 'reading', 'Meaning from Context Clues',
  'Use nearby examples, contrasts, and explanations to estimate an unfamiliar word''s meaning before checking a dictionary.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'reading']::text[],
  $json$[{"heading":"Meaning from Context Clues","body":"Use nearby examples, contrasts, and explanations to estimate an unfamiliar word's meaning before checking a dictionary.","tag":"B1 reading","examples":[{"correct":"The path was narrow, so only one cyclist could pass at a time.","incorrect":"The path was narrow, so it was wide enough for a crowd.","note":"Use nearby examples, contrasts, and explanations to estimate an unfamiliar word's meaning before checking a dictionary."}],"keyPoints":["Use nearby examples, contrasts, and explanations to estimate an unfamiliar word's meaning before checking a dictionary."],"passage":"The path was narrow, so only one cyclist could pass at a time."}]$json$::jsonb, $json$[{"id":"cefr-b1-reading-03-q1","prompt":"Which sentence best applies Meaning from Context Clues?","options":["The path was narrow, so only one cyclist could pass at a time.","The path was narrow, so it was wide enough for a crowd."],"correctIndex":0,"explanation":"Use nearby examples, contrasts, and explanations to estimate an unfamiliar word's meaning before checking a dictionary."},{"id":"cefr-b1-reading-03-q2","prompt":"Which statement describes the focus of Meaning from Context Clues?","options":["Use nearby examples, contrasts, and explanations to estimate an unfamiliar word's meaning before checking a dictionary.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Use nearby examples, contrasts, and explanations to estimate an unfamiliar word's meaning before checking a dictionary."},{"id":"cefr-b1-reading-03-q3","prompt":"The sentence “The path was narrow, so it was wide enough for a crowd.” needs a correction. Which option is best?","options":["The path was narrow, so it was wide enough for a crowd.","The path was narrow, so only one cyclist could pass at a time."],"correctIndex":1,"explanation":"Use nearby examples, contrasts, and explanations to estimate an unfamiliar word's meaning before checking a dictionary."},{"id":"cefr-b1-reading-03-q4","prompt":"Which example follows the lesson guidance?","options":["The path was narrow, so only one cyclist could pass at a time.","The path was narrow, so it was wide enough for a crowd."],"correctIndex":0,"explanation":"Use nearby examples, contrasts, and explanations to estimate an unfamiliar word's meaning before checking a dictionary."},{"id":"cefr-b1-reading-03-q5","prompt":"What should you check when using Meaning from Context Clues?","options":["Use nearby examples, contrasts, and explanations to estimate an unfamiliar word's meaning before checking a dictionary.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Use nearby examples, contrasts, and explanations to estimate an unfamiliar word's meaning before checking a dictionary."}]$json$::jsonb
),
(
  'cefr-b1-reading-04', 57, 'reading', 'Comparing Two Viewpoints',
  'Identify each writer''s position and compare the reasons they give, rather than treating different views as facts.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'reading']::text[],
  $json$[{"heading":"Comparing Two Viewpoints","body":"Identify each writer's position and compare the reasons they give, rather than treating different views as facts.","tag":"B1 reading","examples":[{"correct":"One writer favors later library hours; the other prioritizes staffing costs.","incorrect":"Both writers support later library hours because they discuss the library.","note":"Identify each writer's position and compare the reasons they give, rather than treating different views as facts."}],"keyPoints":["Identify each writer's position and compare the reasons they give, rather than treating different views as facts."],"passage":"One writer favors later library hours; the other prioritizes staffing costs."}]$json$::jsonb, $json$[{"id":"cefr-b1-reading-04-q1","prompt":"Which sentence best applies Comparing Two Viewpoints?","options":["One writer favors later library hours; the other prioritizes staffing costs.","Both writers support later library hours because they discuss the library."],"correctIndex":0,"explanation":"Identify each writer's position and compare the reasons they give, rather than treating different views as facts."},{"id":"cefr-b1-reading-04-q2","prompt":"Which statement describes the focus of Comparing Two Viewpoints?","options":["Identify each writer's position and compare the reasons they give, rather than treating different views as facts.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Identify each writer's position and compare the reasons they give, rather than treating different views as facts."},{"id":"cefr-b1-reading-04-q3","prompt":"The sentence “Both writers support later library hours because they discuss the library.” needs a correction. Which option is best?","options":["Both writers support later library hours because they discuss the library.","One writer favors later library hours; the other prioritizes staffing costs."],"correctIndex":1,"explanation":"Identify each writer's position and compare the reasons they give, rather than treating different views as facts."},{"id":"cefr-b1-reading-04-q4","prompt":"Which example follows the lesson guidance?","options":["One writer favors later library hours; the other prioritizes staffing costs.","Both writers support later library hours because they discuss the library."],"correctIndex":0,"explanation":"Identify each writer's position and compare the reasons they give, rather than treating different views as facts."},{"id":"cefr-b1-reading-04-q5","prompt":"What should you check when using Comparing Two Viewpoints?","options":["Identify each writer's position and compare the reasons they give, rather than treating different views as facts.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Identify each writer's position and compare the reasons they give, rather than treating different views as facts."}]$json$::jsonb
),
(
  'cefr-b2-reading-01', 58, 'reading', 'Mapping an Argument''s Structure',
  'Track the claim, supporting reasons, counterargument, and response to see how an argument develops.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'reading']::text[],
  $json$[{"heading":"Mapping an Argument's Structure","body":"Track the claim, supporting reasons, counterargument, and response to see how an argument develops.","tag":"B2 reading","examples":[{"correct":"The writer presents a claim, addresses a cost concern, then explains the expected benefit.","incorrect":"The writer lists three examples, so the argument has no main claim.","note":"Track the claim, supporting reasons, counterargument, and response to see how an argument develops."}],"keyPoints":["Track the claim, supporting reasons, counterargument, and response to see how an argument develops."],"passage":"The writer presents a claim, addresses a cost concern, then explains the expected benefit."}]$json$::jsonb, $json$[{"id":"cefr-b2-reading-01-q1","prompt":"Which sentence best applies Mapping an Argument's Structure?","options":["The writer presents a claim, addresses a cost concern, then explains the expected benefit.","The writer lists three examples, so the argument has no main claim."],"correctIndex":0,"explanation":"Track the claim, supporting reasons, counterargument, and response to see how an argument develops."},{"id":"cefr-b2-reading-01-q2","prompt":"Which statement describes the focus of Mapping an Argument's Structure?","options":["Track the claim, supporting reasons, counterargument, and response to see how an argument develops.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Track the claim, supporting reasons, counterargument, and response to see how an argument develops."},{"id":"cefr-b2-reading-01-q3","prompt":"The sentence “The writer lists three examples, so the argument has no main claim.” needs a correction. Which option is best?","options":["The writer lists three examples, so the argument has no main claim.","The writer presents a claim, addresses a cost concern, then explains the expected benefit."],"correctIndex":1,"explanation":"Track the claim, supporting reasons, counterargument, and response to see how an argument develops."},{"id":"cefr-b2-reading-01-q4","prompt":"Which example follows the lesson guidance?","options":["The writer presents a claim, addresses a cost concern, then explains the expected benefit.","The writer lists three examples, so the argument has no main claim."],"correctIndex":0,"explanation":"Track the claim, supporting reasons, counterargument, and response to see how an argument develops."},{"id":"cefr-b2-reading-01-q5","prompt":"What should you check when using Mapping an Argument's Structure?","options":["Track the claim, supporting reasons, counterargument, and response to see how an argument develops.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Track the claim, supporting reasons, counterargument, and response to see how an argument develops."}]$json$::jsonb
),
(
  'cefr-b2-reading-02', 59, 'reading', 'Distinguishing Implication from Explicit Fact',
  'Label information as stated or implied, and keep an inference narrower than the evidence behind it.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'reading']::text[],
  $json$[{"heading":"Distinguishing Implication from Explicit Fact","body":"Label information as stated or implied, and keep an inference narrower than the evidence behind it.","tag":"B2 reading","examples":[{"correct":"Because the author omits a cost estimate, the proposal's budget remains unclear.","incorrect":"Because the author omits a cost estimate, the proposal is definitely too expensive.","note":"Label information as stated or implied, and keep an inference narrower than the evidence behind it."}],"keyPoints":["Label information as stated or implied, and keep an inference narrower than the evidence behind it."],"passage":"Because the author omits a cost estimate, the proposal's budget remains unclear."}]$json$::jsonb, $json$[{"id":"cefr-b2-reading-02-q1","prompt":"Which sentence best applies Distinguishing Implication from Explicit Fact?","options":["Because the author omits a cost estimate, the proposal's budget remains unclear.","Because the author omits a cost estimate, the proposal is definitely too expensive."],"correctIndex":0,"explanation":"Label information as stated or implied, and keep an inference narrower than the evidence behind it."},{"id":"cefr-b2-reading-02-q2","prompt":"Which statement describes the focus of Distinguishing Implication from Explicit Fact?","options":["Label information as stated or implied, and keep an inference narrower than the evidence behind it.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Label information as stated or implied, and keep an inference narrower than the evidence behind it."},{"id":"cefr-b2-reading-02-q3","prompt":"The sentence “Because the author omits a cost estimate, the proposal is definitely too expensive.” needs a correction. Which option is best?","options":["Because the author omits a cost estimate, the proposal is definitely too expensive.","Because the author omits a cost estimate, the proposal's budget remains unclear."],"correctIndex":1,"explanation":"Label information as stated or implied, and keep an inference narrower than the evidence behind it."},{"id":"cefr-b2-reading-02-q4","prompt":"Which example follows the lesson guidance?","options":["Because the author omits a cost estimate, the proposal's budget remains unclear.","Because the author omits a cost estimate, the proposal is definitely too expensive."],"correctIndex":0,"explanation":"Label information as stated or implied, and keep an inference narrower than the evidence behind it."},{"id":"cefr-b2-reading-02-q5","prompt":"What should you check when using Distinguishing Implication from Explicit Fact?","options":["Label information as stated or implied, and keep an inference narrower than the evidence behind it.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Label information as stated or implied, and keep an inference narrower than the evidence behind it."}]$json$::jsonb
),
(
  'cefr-b2-reading-03', 60, 'reading', 'Checking Source Relevance and Reliability',
  'Check who produced a source, when it was published, and whether its evidence directly supports the claim.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'reading']::text[],
  $json$[{"heading":"Checking Source Relevance and Reliability","body":"Check who produced a source, when it was published, and whether its evidence directly supports the claim.","tag":"B2 reading","examples":[{"correct":"A recent campus report is relevant evidence for a claim about current library use.","incorrect":"An old opinion post is conclusive evidence for current library use.","note":"Check who produced a source, when it was published, and whether its evidence directly supports the claim."}],"keyPoints":["Check who produced a source, when it was published, and whether its evidence directly supports the claim."],"passage":"A recent campus report is relevant evidence for a claim about current library use."}]$json$::jsonb, $json$[{"id":"cefr-b2-reading-03-q1","prompt":"Which sentence best applies Checking Source Relevance and Reliability?","options":["A recent campus report is relevant evidence for a claim about current library use.","An old opinion post is conclusive evidence for current library use."],"correctIndex":0,"explanation":"Check who produced a source, when it was published, and whether its evidence directly supports the claim."},{"id":"cefr-b2-reading-03-q2","prompt":"Which statement describes the focus of Checking Source Relevance and Reliability?","options":["Check who produced a source, when it was published, and whether its evidence directly supports the claim.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Check who produced a source, when it was published, and whether its evidence directly supports the claim."},{"id":"cefr-b2-reading-03-q3","prompt":"The sentence “An old opinion post is conclusive evidence for current library use.” needs a correction. Which option is best?","options":["An old opinion post is conclusive evidence for current library use.","A recent campus report is relevant evidence for a claim about current library use."],"correctIndex":1,"explanation":"Check who produced a source, when it was published, and whether its evidence directly supports the claim."},{"id":"cefr-b2-reading-03-q4","prompt":"Which example follows the lesson guidance?","options":["A recent campus report is relevant evidence for a claim about current library use.","An old opinion post is conclusive evidence for current library use."],"correctIndex":0,"explanation":"Check who produced a source, when it was published, and whether its evidence directly supports the claim."},{"id":"cefr-b2-reading-03-q5","prompt":"What should you check when using Checking Source Relevance and Reliability?","options":["Check who produced a source, when it was published, and whether its evidence directly supports the claim.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Check who produced a source, when it was published, and whether its evidence directly supports the claim."}]$json$::jsonb
),
(
  'cefr-b2-reading-04', 61, 'reading', 'Synthesizing Evidence across Sources',
  'Group evidence that supports the same point, note meaningful differences, and preserve each source''s limits.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'reading']::text[],
  $json$[{"heading":"Synthesizing Evidence across Sources","body":"Group evidence that supports the same point, note meaningful differences, and preserve each source's limits.","tag":"B2 reading","examples":[{"correct":"Both reports link quiet rooms with longer study sessions, but neither measures grades.","incorrect":"Both reports mention quiet rooms, so they prove higher grades.","note":"Group evidence that supports the same point, note meaningful differences, and preserve each source's limits."}],"keyPoints":["Group evidence that supports the same point, note meaningful differences, and preserve each source's limits."],"passage":"Both reports link quiet rooms with longer study sessions, but neither measures grades."}]$json$::jsonb, $json$[{"id":"cefr-b2-reading-04-q1","prompt":"Which sentence best applies Synthesizing Evidence across Sources?","options":["Both reports link quiet rooms with longer study sessions, but neither measures grades.","Both reports mention quiet rooms, so they prove higher grades."],"correctIndex":0,"explanation":"Group evidence that supports the same point, note meaningful differences, and preserve each source's limits."},{"id":"cefr-b2-reading-04-q2","prompt":"Which statement describes the focus of Synthesizing Evidence across Sources?","options":["Group evidence that supports the same point, note meaningful differences, and preserve each source's limits.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Group evidence that supports the same point, note meaningful differences, and preserve each source's limits."},{"id":"cefr-b2-reading-04-q3","prompt":"The sentence “Both reports mention quiet rooms, so they prove higher grades.” needs a correction. Which option is best?","options":["Both reports mention quiet rooms, so they prove higher grades.","Both reports link quiet rooms with longer study sessions, but neither measures grades."],"correctIndex":1,"explanation":"Group evidence that supports the same point, note meaningful differences, and preserve each source's limits."},{"id":"cefr-b2-reading-04-q4","prompt":"Which example follows the lesson guidance?","options":["Both reports link quiet rooms with longer study sessions, but neither measures grades.","Both reports mention quiet rooms, so they prove higher grades."],"correctIndex":0,"explanation":"Group evidence that supports the same point, note meaningful differences, and preserve each source's limits."},{"id":"cefr-b2-reading-04-q5","prompt":"What should you check when using Synthesizing Evidence across Sources?","options":["Group evidence that supports the same point, note meaningful differences, and preserve each source's limits.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Group evidence that supports the same point, note meaningful differences, and preserve each source's limits."}]$json$::jsonb
),
(
  'cefr-c1-reading-01', 62, 'reading', 'Rhetorical Choices and Their Effects',
  'Connect a writer''s choice of example, contrast, or repetition to the effect it has on a particular reader.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'reading']::text[],
  $json$[{"heading":"Rhetorical Choices and Their Effects","body":"Connect a writer's choice of example, contrast, or repetition to the effect it has on a particular reader.","tag":"C1 reading","examples":[{"correct":"The repeated contrast makes the gap between the two policies easier to see.","incorrect":"The repeated contrast proves that every reader will support the policy.","note":"Connect a writer's choice of example, contrast, or repetition to the effect it has on a particular reader."}],"keyPoints":["Connect a writer's choice of example, contrast, or repetition to the effect it has on a particular reader."],"passage":"The repeated contrast makes the gap between the two policies easier to see."}]$json$::jsonb, $json$[{"id":"cefr-c1-reading-01-q1","prompt":"Which sentence best applies Rhetorical Choices and Their Effects?","options":["The repeated contrast makes the gap between the two policies easier to see.","The repeated contrast proves that every reader will support the policy."],"correctIndex":0,"explanation":"Connect a writer's choice of example, contrast, or repetition to the effect it has on a particular reader."},{"id":"cefr-c1-reading-01-q2","prompt":"Which statement describes the focus of Rhetorical Choices and Their Effects?","options":["Connect a writer's choice of example, contrast, or repetition to the effect it has on a particular reader.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Connect a writer's choice of example, contrast, or repetition to the effect it has on a particular reader."},{"id":"cefr-c1-reading-01-q3","prompt":"The sentence “The repeated contrast proves that every reader will support the policy.” needs a correction. Which option is best?","options":["The repeated contrast proves that every reader will support the policy.","The repeated contrast makes the gap between the two policies easier to see."],"correctIndex":1,"explanation":"Connect a writer's choice of example, contrast, or repetition to the effect it has on a particular reader."},{"id":"cefr-c1-reading-01-q4","prompt":"Which example follows the lesson guidance?","options":["The repeated contrast makes the gap between the two policies easier to see.","The repeated contrast proves that every reader will support the policy."],"correctIndex":0,"explanation":"Connect a writer's choice of example, contrast, or repetition to the effect it has on a particular reader."},{"id":"cefr-c1-reading-01-q5","prompt":"What should you check when using Rhetorical Choices and Their Effects?","options":["Connect a writer's choice of example, contrast, or repetition to the effect it has on a particular reader.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Connect a writer's choice of example, contrast, or repetition to the effect it has on a particular reader."}]$json$::jsonb
),
(
  'cefr-c1-reading-02', 63, 'reading', 'Tracking Qualification and Degree',
  'Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'reading']::text[],
  $json$[{"heading":"Tracking Qualification and Degree","body":"Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim.","tag":"C1 reading","examples":[{"correct":"The method is generally effective when the sample is large enough.","incorrect":"The method is effective in every situation.","note":"Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim."}],"keyPoints":["Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim."],"passage":"The method is generally effective when the sample is large enough."}]$json$::jsonb, $json$[{"id":"cefr-c1-reading-02-q1","prompt":"Which sentence best applies Tracking Qualification and Degree?","options":["The method is generally effective when the sample is large enough.","The method is effective in every situation."],"correctIndex":0,"explanation":"Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim."},{"id":"cefr-c1-reading-02-q2","prompt":"Which statement describes the focus of Tracking Qualification and Degree?","options":["Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim."},{"id":"cefr-c1-reading-02-q3","prompt":"The sentence “The method is effective in every situation.” needs a correction. Which option is best?","options":["The method is effective in every situation.","The method is generally effective when the sample is large enough."],"correctIndex":1,"explanation":"Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim."},{"id":"cefr-c1-reading-02-q4","prompt":"Which example follows the lesson guidance?","options":["The method is generally effective when the sample is large enough.","The method is effective in every situation."],"correctIndex":0,"explanation":"Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim."},{"id":"cefr-c1-reading-02-q5","prompt":"What should you check when using Tracking Qualification and Degree?","options":["Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Notice qualifiers such as generally, partly, and under these conditions because they limit the scope of a claim."}]$json$::jsonb
),
(
  'cefr-c1-reading-03', 64, 'reading', 'Cohesion across Paragraphs',
  'Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'reading']::text[],
  $json$[{"heading":"Cohesion across Paragraphs","body":"Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion.","tag":"C1 reading","examples":[{"correct":"The second paragraph develops the first paragraph's concern about access.","incorrect":"The second paragraph is connected because it appears after the first.","note":"Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion."}],"keyPoints":["Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion."],"passage":"The second paragraph develops the first paragraph's concern about access."}]$json$::jsonb, $json$[{"id":"cefr-c1-reading-03-q1","prompt":"Which sentence best applies Cohesion across Paragraphs?","options":["The second paragraph develops the first paragraph's concern about access.","The second paragraph is connected because it appears after the first."],"correctIndex":0,"explanation":"Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion."},{"id":"cefr-c1-reading-03-q2","prompt":"Which statement describes the focus of Cohesion across Paragraphs?","options":["Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion."},{"id":"cefr-c1-reading-03-q3","prompt":"The sentence “The second paragraph is connected because it appears after the first.” needs a correction. Which option is best?","options":["The second paragraph is connected because it appears after the first.","The second paragraph develops the first paragraph's concern about access."],"correctIndex":1,"explanation":"Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion."},{"id":"cefr-c1-reading-03-q4","prompt":"Which example follows the lesson guidance?","options":["The second paragraph develops the first paragraph's concern about access.","The second paragraph is connected because it appears after the first."],"correctIndex":0,"explanation":"Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion."},{"id":"cefr-c1-reading-03-q5","prompt":"What should you check when using Cohesion across Paragraphs?","options":["Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Follow repeated key terms, reference words, and transitions to see how each paragraph advances the same discussion."}]$json$::jsonb
),
(
  'cefr-c1-reading-04', 65, 'reading', 'Detecting Bias through Selection and Framing',
  'Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'reading']::text[],
  $json$[{"heading":"Detecting Bias through Selection and Framing","body":"Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively.","tag":"C1 reading","examples":[{"correct":"The report highlights benefits but gives little space to implementation costs.","incorrect":"The report lists benefits, so its account must be neutral.","note":"Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively."}],"keyPoints":["Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively."],"passage":"The report highlights benefits but gives little space to implementation costs."}]$json$::jsonb, $json$[{"id":"cefr-c1-reading-04-q1","prompt":"Which sentence best applies Detecting Bias through Selection and Framing?","options":["The report highlights benefits but gives little space to implementation costs.","The report lists benefits, so its account must be neutral."],"correctIndex":0,"explanation":"Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively."},{"id":"cefr-c1-reading-04-q2","prompt":"Which statement describes the focus of Detecting Bias through Selection and Framing?","options":["Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively."},{"id":"cefr-c1-reading-04-q3","prompt":"The sentence “The report lists benefits, so its account must be neutral.” needs a correction. Which option is best?","options":["The report lists benefits, so its account must be neutral.","The report highlights benefits but gives little space to implementation costs."],"correctIndex":1,"explanation":"Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively."},{"id":"cefr-c1-reading-04-q4","prompt":"Which example follows the lesson guidance?","options":["The report highlights benefits but gives little space to implementation costs.","The report lists benefits, so its account must be neutral."],"correctIndex":0,"explanation":"Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively."},{"id":"cefr-c1-reading-04-q5","prompt":"What should you check when using Detecting Bias through Selection and Framing?","options":["Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Examine which facts are included, omitted, or emphasized before judging whether a text frames an issue selectively."}]$json$::jsonb
),
(
  'cefr-c2-reading-01', 66, 'reading', 'Resolving Ambiguity with Local Context',
  'Use syntax, nearby references, and the writer''s argument to distinguish plausible readings of an ambiguous phrase.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'reading']::text[],
  $json$[{"heading":"Resolving Ambiguity with Local Context","body":"Use syntax, nearby references, and the writer's argument to distinguish plausible readings of an ambiguous phrase.","tag":"C2 reading","examples":[{"correct":"In context, the pronoun refers to the revised policy, not the committee.","incorrect":"The pronoun must refer to the nearest noun in every sentence.","note":"Use syntax, nearby references, and the writer's argument to distinguish plausible readings of an ambiguous phrase."}],"keyPoints":["Use syntax, nearby references, and the writer's argument to distinguish plausible readings of an ambiguous phrase."],"passage":"In context, the pronoun refers to the revised policy, not the committee."}]$json$::jsonb, $json$[{"id":"cefr-c2-reading-01-q1","prompt":"Which sentence best applies Resolving Ambiguity with Local Context?","options":["In context, the pronoun refers to the revised policy, not the committee.","The pronoun must refer to the nearest noun in every sentence."],"correctIndex":0,"explanation":"Use syntax, nearby references, and the writer's argument to distinguish plausible readings of an ambiguous phrase."},{"id":"cefr-c2-reading-01-q2","prompt":"Which statement describes the focus of Resolving Ambiguity with Local Context?","options":["Use syntax, nearby references, and the writer's argument to distinguish plausible readings of an ambiguous phrase.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Use syntax, nearby references, and the writer's argument to distinguish plausible readings of an ambiguous phrase."},{"id":"cefr-c2-reading-01-q3","prompt":"The sentence “The pronoun must refer to the nearest noun in every sentence.” needs a correction. Which option is best?","options":["The pronoun must refer to the nearest noun in every sentence.","In context, the pronoun refers to the revised policy, not the committee."],"correctIndex":1,"explanation":"Use syntax, nearby references, and the writer's argument to distinguish plausible readings of an ambiguous phrase."},{"id":"cefr-c2-reading-01-q4","prompt":"Which example follows the lesson guidance?","options":["In context, the pronoun refers to the revised policy, not the committee.","The pronoun must refer to the nearest noun in every sentence."],"correctIndex":0,"explanation":"Use syntax, nearby references, and the writer's argument to distinguish plausible readings of an ambiguous phrase."},{"id":"cefr-c2-reading-01-q5","prompt":"What should you check when using Resolving Ambiguity with Local Context?","options":["Use syntax, nearby references, and the writer's argument to distinguish plausible readings of an ambiguous phrase.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Use syntax, nearby references, and the writer's argument to distinguish plausible readings of an ambiguous phrase."}]$json$::jsonb
),
(
  'cefr-c2-reading-02', 67, 'reading', 'Tracing Discourse across Long Texts',
  'Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'reading']::text[],
  $json$[{"heading":"Tracing Discourse across Long Texts","body":"Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone.","tag":"C2 reading","examples":[{"correct":"The final section revisits the opening question and narrows the proposed conclusion.","incorrect":"The final section repeats one term, so it must repeat the opening claim.","note":"Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone."}],"keyPoints":["Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone."],"passage":"The final section revisits the opening question and narrows the proposed conclusion."}]$json$::jsonb, $json$[{"id":"cefr-c2-reading-02-q1","prompt":"Which sentence best applies Tracing Discourse across Long Texts?","options":["The final section revisits the opening question and narrows the proposed conclusion.","The final section repeats one term, so it must repeat the opening claim."],"correctIndex":0,"explanation":"Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone."},{"id":"cefr-c2-reading-02-q2","prompt":"Which statement describes the focus of Tracing Discourse across Long Texts?","options":["Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone."},{"id":"cefr-c2-reading-02-q3","prompt":"The sentence “The final section repeats one term, so it must repeat the opening claim.” needs a correction. Which option is best?","options":["The final section repeats one term, so it must repeat the opening claim.","The final section revisits the opening question and narrows the proposed conclusion."],"correctIndex":1,"explanation":"Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone."},{"id":"cefr-c2-reading-02-q4","prompt":"Which example follows the lesson guidance?","options":["The final section revisits the opening question and narrows the proposed conclusion.","The final section repeats one term, so it must repeat the opening claim."],"correctIndex":0,"explanation":"Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone."},{"id":"cefr-c2-reading-02-q5","prompt":"What should you check when using Tracing Discourse across Long Texts?","options":["Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Track how an issue is introduced, reframed, and resolved across sections instead of relying on one paragraph alone."}]$json$::jsonb
),
(
  'cefr-c2-reading-03', 68, 'reading', 'Evaluating Evidence with Appropriate Limits',
  'Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'reading']::text[],
  $json$[{"heading":"Evaluating Evidence with Appropriate Limits","body":"Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern.","tag":"C2 reading","examples":[{"correct":"One case illustrates the risk but cannot establish how often it occurs.","incorrect":"One case establishes that the risk occurs in every group.","note":"Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern."}],"keyPoints":["Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern."],"passage":"One case illustrates the risk but cannot establish how often it occurs."}]$json$::jsonb, $json$[{"id":"cefr-c2-reading-03-q1","prompt":"Which sentence best applies Evaluating Evidence with Appropriate Limits?","options":["One case illustrates the risk but cannot establish how often it occurs.","One case establishes that the risk occurs in every group."],"correctIndex":0,"explanation":"Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern."},{"id":"cefr-c2-reading-03-q2","prompt":"Which statement describes the focus of Evaluating Evidence with Appropriate Limits?","options":["Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern."},{"id":"cefr-c2-reading-03-q3","prompt":"The sentence “One case establishes that the risk occurs in every group.” needs a correction. Which option is best?","options":["One case establishes that the risk occurs in every group.","One case illustrates the risk but cannot establish how often it occurs."],"correctIndex":1,"explanation":"Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern."},{"id":"cefr-c2-reading-03-q4","prompt":"Which example follows the lesson guidance?","options":["One case illustrates the risk but cannot establish how often it occurs.","One case establishes that the risk occurs in every group."],"correctIndex":0,"explanation":"Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern."},{"id":"cefr-c2-reading-03-q5","prompt":"What should you check when using Evaluating Evidence with Appropriate Limits?","options":["Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Distinguish evidence that illustrates a possibility from evidence that establishes a general pattern."}]$json$::jsonb
),
(
  'cefr-c2-reading-04', 69, 'reading', 'Identifying Nuanced Stance and Concession',
  'Read concessions and qualifications together to identify the position a writer ultimately supports.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'reading']::text[],
  $json$[{"heading":"Identifying Nuanced Stance and Concession","body":"Read concessions and qualifications together to identify the position a writer ultimately supports.","tag":"C2 reading","examples":[{"correct":"Although the cost is substantial, the author still supports a limited pilot.","incorrect":"Although the author mentions cost, the author rejects every pilot.","note":"Read concessions and qualifications together to identify the position a writer ultimately supports."}],"keyPoints":["Read concessions and qualifications together to identify the position a writer ultimately supports."],"passage":"Although the cost is substantial, the author still supports a limited pilot."}]$json$::jsonb, $json$[{"id":"cefr-c2-reading-04-q1","prompt":"Which sentence best applies Identifying Nuanced Stance and Concession?","options":["Although the cost is substantial, the author still supports a limited pilot.","Although the author mentions cost, the author rejects every pilot."],"correctIndex":0,"explanation":"Read concessions and qualifications together to identify the position a writer ultimately supports."},{"id":"cefr-c2-reading-04-q2","prompt":"Which statement describes the focus of Identifying Nuanced Stance and Concession?","options":["Read concessions and qualifications together to identify the position a writer ultimately supports.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Read concessions and qualifications together to identify the position a writer ultimately supports."},{"id":"cefr-c2-reading-04-q3","prompt":"The sentence “Although the author mentions cost, the author rejects every pilot.” needs a correction. Which option is best?","options":["Although the author mentions cost, the author rejects every pilot.","Although the cost is substantial, the author still supports a limited pilot."],"correctIndex":1,"explanation":"Read concessions and qualifications together to identify the position a writer ultimately supports."},{"id":"cefr-c2-reading-04-q4","prompt":"Which example follows the lesson guidance?","options":["Although the cost is substantial, the author still supports a limited pilot.","Although the author mentions cost, the author rejects every pilot."],"correctIndex":0,"explanation":"Read concessions and qualifications together to identify the position a writer ultimately supports."},{"id":"cefr-c2-reading-04-q5","prompt":"What should you check when using Identifying Nuanced Stance and Concession?","options":["Read concessions and qualifications together to identify the position a writer ultimately supports.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Read concessions and qualifications together to identify the position a writer ultimately supports."}]$json$::jsonb
),
(
  'cefr-c2-reading-05', 70, 'reading', 'Interpreting Irony through Context',
  'Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'reading']::text[],
  $json$[{"heading":"Interpreting Irony through Context","body":"Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic.","tag":"C2 reading","examples":[{"correct":"After the projector failed again, calling the setup 'perfect' was ironic.","incorrect":"Calling the setup 'perfect' always means it worked well.","note":"Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic."}],"keyPoints":["Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic."],"passage":"After the projector failed again, calling the setup 'perfect' was ironic."}]$json$::jsonb, $json$[{"id":"cefr-c2-reading-05-q1","prompt":"Which sentence best applies Interpreting Irony through Context?","options":["After the projector failed again, calling the setup 'perfect' was ironic.","Calling the setup 'perfect' always means it worked well."],"correctIndex":0,"explanation":"Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic."},{"id":"cefr-c2-reading-05-q2","prompt":"Which statement describes the focus of Interpreting Irony through Context?","options":["Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic."},{"id":"cefr-c2-reading-05-q3","prompt":"The sentence “Calling the setup 'perfect' always means it worked well.” needs a correction. Which option is best?","options":["Calling the setup 'perfect' always means it worked well.","After the projector failed again, calling the setup 'perfect' was ironic."],"correctIndex":1,"explanation":"Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic."},{"id":"cefr-c2-reading-05-q4","prompt":"Which example follows the lesson guidance?","options":["After the projector failed again, calling the setup 'perfect' was ironic.","Calling the setup 'perfect' always means it worked well."],"correctIndex":0,"explanation":"Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic."},{"id":"cefr-c2-reading-05-q5","prompt":"What should you check when using Interpreting Irony through Context?","options":["Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic.","One detail can replace evidence from the whole passage.","A reader may add facts that the text does not state or support.","The writer’s purpose never affects how details should be read."],"correctIndex":0,"explanation":"Compare literal wording with the surrounding situation and tone before deciding whether a comment is ironic."}]$json$::jsonb
),
(
  'cefr-a1-vocabulary-01', 71, 'vocabulary', 'Common Campus Nouns in Context',
  'Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'vocabulary']::text[],
  $json$[{"heading":"Common Campus Nouns in Context","body":"Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly.","tag":"A1 vocabulary","examples":[{"correct":"Please return the book to the library desk.","incorrect":"Please return the library to the book desk.","note":"Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly."}],"keyPoints":["Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly."]}]$json$::jsonb, $json$[{"id":"cefr-a1-vocabulary-01-q1","prompt":"Which sentence best applies Common Campus Nouns in Context?","options":["Please return the book to the library desk.","Please return the library to the book desk."],"correctIndex":0,"explanation":"Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly."},{"id":"cefr-a1-vocabulary-01-q2","prompt":"Which statement describes the focus of Common Campus Nouns in Context?","options":["Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly."},{"id":"cefr-a1-vocabulary-01-q3","prompt":"The sentence “Please return the library to the book desk.” needs a correction. Which option is best?","options":["Please return the library to the book desk.","Please return the book to the library desk."],"correctIndex":1,"explanation":"Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly."},{"id":"cefr-a1-vocabulary-01-q4","prompt":"Which example follows the lesson guidance?","options":["Please return the book to the library desk.","Please return the library to the book desk."],"correctIndex":0,"explanation":"Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly."},{"id":"cefr-a1-vocabulary-01-q5","prompt":"What should you check when using Common Campus Nouns in Context?","options":["Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use concrete nouns such as desk, class, library, and assignment to name people, places, and things clearly."}]$json$::jsonb
),
(
  'cefr-a1-vocabulary-02', 72, 'vocabulary', 'Action Verbs for Daily Routines',
  'Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'vocabulary']::text[],
  $json$[{"heading":"Action Verbs for Daily Routines","body":"Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work.","tag":"A1 vocabulary","examples":[{"correct":"I submit my assignment before the deadline.","incorrect":"I attend my assignment before the deadline.","note":"Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work."}],"keyPoints":["Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work."]}]$json$::jsonb, $json$[{"id":"cefr-a1-vocabulary-02-q1","prompt":"Which sentence best applies Action Verbs for Daily Routines?","options":["I submit my assignment before the deadline.","I attend my assignment before the deadline."],"correctIndex":0,"explanation":"Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work."},{"id":"cefr-a1-vocabulary-02-q2","prompt":"Which statement describes the focus of Action Verbs for Daily Routines?","options":["Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work."},{"id":"cefr-a1-vocabulary-02-q3","prompt":"The sentence “I attend my assignment before the deadline.” needs a correction. Which option is best?","options":["I attend my assignment before the deadline.","I submit my assignment before the deadline."],"correctIndex":1,"explanation":"Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work."},{"id":"cefr-a1-vocabulary-02-q4","prompt":"Which example follows the lesson guidance?","options":["I submit my assignment before the deadline.","I attend my assignment before the deadline."],"correctIndex":0,"explanation":"Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work."},{"id":"cefr-a1-vocabulary-02-q5","prompt":"What should you check when using Action Verbs for Daily Routines?","options":["Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Choose a verb that names the action precisely, such as attend class, borrow a book, or submit work."}]$json$::jsonb
),
(
  'cefr-a1-vocabulary-03', 73, 'vocabulary', 'Adjectives for People and Objects',
  'Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'vocabulary']::text[],
  $json$[{"heading":"Adjectives for People and Objects","body":"Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase.","tag":"A1 vocabulary","examples":[{"correct":"The helpful tutor explained the difficult question.","incorrect":"The tutor helpful explained the question difficult.","note":"Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase."}],"keyPoints":["Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase."]}]$json$::jsonb, $json$[{"id":"cefr-a1-vocabulary-03-q1","prompt":"Which sentence best applies Adjectives for People and Objects?","options":["The helpful tutor explained the difficult question.","The tutor helpful explained the question difficult."],"correctIndex":0,"explanation":"Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase."},{"id":"cefr-a1-vocabulary-03-q2","prompt":"Which statement describes the focus of Adjectives for People and Objects?","options":["Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase."},{"id":"cefr-a1-vocabulary-03-q3","prompt":"The sentence “The tutor helpful explained the question difficult.” needs a correction. Which option is best?","options":["The tutor helpful explained the question difficult.","The helpful tutor explained the difficult question."],"correctIndex":1,"explanation":"Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase."},{"id":"cefr-a1-vocabulary-03-q4","prompt":"Which example follows the lesson guidance?","options":["The helpful tutor explained the difficult question.","The tutor helpful explained the question difficult."],"correctIndex":0,"explanation":"Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase."},{"id":"cefr-a1-vocabulary-03-q5","prompt":"What should you check when using Adjectives for People and Objects?","options":["Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Pair a clear adjective with the noun it describes, and place the adjective before the noun in a basic noun phrase."}]$json$::jsonb
),
(
  'cefr-a1-vocabulary-04', 74, 'vocabulary', 'Words for Time and Frequency',
  'Use time words such as today, early, often, and later to make when or how often an action happens clear.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'vocabulary']::text[],
  $json$[{"heading":"Words for Time and Frequency","body":"Use time words such as today, early, often, and later to make when or how often an action happens clear.","tag":"A1 vocabulary","examples":[{"correct":"We often review new words after class.","incorrect":"We review often new words after class.","note":"Use time words such as today, early, often, and later to make when or how often an action happens clear."}],"keyPoints":["Use time words such as today, early, often, and later to make when or how often an action happens clear."]}]$json$::jsonb, $json$[{"id":"cefr-a1-vocabulary-04-q1","prompt":"Which sentence best applies Words for Time and Frequency?","options":["We often review new words after class.","We review often new words after class."],"correctIndex":0,"explanation":"Use time words such as today, early, often, and later to make when or how often an action happens clear."},{"id":"cefr-a1-vocabulary-04-q2","prompt":"Which statement describes the focus of Words for Time and Frequency?","options":["Use time words such as today, early, often, and later to make when or how often an action happens clear.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use time words such as today, early, often, and later to make when or how often an action happens clear."},{"id":"cefr-a1-vocabulary-04-q3","prompt":"The sentence “We review often new words after class.” needs a correction. Which option is best?","options":["We review often new words after class.","We often review new words after class."],"correctIndex":1,"explanation":"Use time words such as today, early, often, and later to make when or how often an action happens clear."},{"id":"cefr-a1-vocabulary-04-q4","prompt":"Which example follows the lesson guidance?","options":["We often review new words after class.","We review often new words after class."],"correctIndex":0,"explanation":"Use time words such as today, early, often, and later to make when or how often an action happens clear."},{"id":"cefr-a1-vocabulary-04-q5","prompt":"What should you check when using Words for Time and Frequency?","options":["Use time words such as today, early, often, and later to make when or how often an action happens clear.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use time words such as today, early, often, and later to make when or how often an action happens clear."}]$json$::jsonb
),
(
  'cefr-a2-vocabulary-01', 75, 'vocabulary', 'Word Families: Nouns and Adjectives',
  'Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'vocabulary']::text[],
  $json$[{"heading":"Word Families: Nouns and Adjectives","body":"Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot.","tag":"A2 vocabulary","examples":[{"correct":"Her presentation was successful because the examples were clear.","incorrect":"Her presentation was success because the examples were clear.","note":"Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot."}],"keyPoints":["Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot."]}]$json$::jsonb, $json$[{"id":"cefr-a2-vocabulary-01-q1","prompt":"Which sentence best applies Word Families: Nouns and Adjectives?","options":["Her presentation was successful because the examples were clear.","Her presentation was success because the examples were clear."],"correctIndex":0,"explanation":"Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot."},{"id":"cefr-a2-vocabulary-01-q2","prompt":"Which statement describes the focus of Word Families: Nouns and Adjectives?","options":["Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot."},{"id":"cefr-a2-vocabulary-01-q3","prompt":"The sentence “Her presentation was success because the examples were clear.” needs a correction. Which option is best?","options":["Her presentation was success because the examples were clear.","Her presentation was successful because the examples were clear."],"correctIndex":1,"explanation":"Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot."},{"id":"cefr-a2-vocabulary-01-q4","prompt":"Which example follows the lesson guidance?","options":["Her presentation was successful because the examples were clear.","Her presentation was success because the examples were clear."],"correctIndex":0,"explanation":"Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot."},{"id":"cefr-a2-vocabulary-01-q5","prompt":"What should you check when using Word Families: Nouns and Adjectives?","options":["Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Recognize related forms such as success, successful, and successfully, then choose the form that fits the sentence slot."}]$json$::jsonb
),
(
  'cefr-a2-vocabulary-02', 76, 'vocabulary', 'Useful Phrasal Verbs for Study',
  'Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'vocabulary']::text[],
  $json$[{"heading":"Useful Phrasal Verbs for Study","body":"Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information.","tag":"A2 vocabulary","examples":[{"correct":"I looked up the unfamiliar term in a learner's dictionary.","incorrect":"I looked the unfamiliar term up in a learner's dictionary it.","note":"Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information."}],"keyPoints":["Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information."]}]$json$::jsonb, $json$[{"id":"cefr-a2-vocabulary-02-q1","prompt":"Which sentence best applies Useful Phrasal Verbs for Study?","options":["I looked up the unfamiliar term in a learner's dictionary.","I looked the unfamiliar term up in a learner's dictionary it."],"correctIndex":0,"explanation":"Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information."},{"id":"cefr-a2-vocabulary-02-q2","prompt":"Which statement describes the focus of Useful Phrasal Verbs for Study?","options":["Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information."},{"id":"cefr-a2-vocabulary-02-q3","prompt":"The sentence “I looked the unfamiliar term up in a learner's dictionary it.” needs a correction. Which option is best?","options":["I looked the unfamiliar term up in a learner's dictionary it.","I looked up the unfamiliar term in a learner's dictionary."],"correctIndex":1,"explanation":"Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information."},{"id":"cefr-a2-vocabulary-02-q4","prompt":"Which example follows the lesson guidance?","options":["I looked up the unfamiliar term in a learner's dictionary.","I looked the unfamiliar term up in a learner's dictionary it."],"correctIndex":0,"explanation":"Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information."},{"id":"cefr-a2-vocabulary-02-q5","prompt":"What should you check when using Useful Phrasal Verbs for Study?","options":["Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Learn common phrasal verbs as units, such as look up a word, hand in work, and find out information."}]$json$::jsonb
),
(
  'cefr-a2-vocabulary-03', 77, 'vocabulary', 'Everyday Collocations for Learning',
  'Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'vocabulary']::text[],
  $json$[{"heading":"Everyday Collocations for Learning","body":"Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word.","tag":"A2 vocabulary","examples":[{"correct":"Nadia made steady progress with her reading practice.","incorrect":"Nadia did steady progress with her reading practice.","note":"Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word."}],"keyPoints":["Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word."]}]$json$::jsonb, $json$[{"id":"cefr-a2-vocabulary-03-q1","prompt":"Which sentence best applies Everyday Collocations for Learning?","options":["Nadia made steady progress with her reading practice.","Nadia did steady progress with her reading practice."],"correctIndex":0,"explanation":"Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word."},{"id":"cefr-a2-vocabulary-03-q2","prompt":"Which statement describes the focus of Everyday Collocations for Learning?","options":["Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word."},{"id":"cefr-a2-vocabulary-03-q3","prompt":"The sentence “Nadia did steady progress with her reading practice.” needs a correction. Which option is best?","options":["Nadia did steady progress with her reading practice.","Nadia made steady progress with her reading practice."],"correctIndex":1,"explanation":"Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word."},{"id":"cefr-a2-vocabulary-03-q4","prompt":"Which example follows the lesson guidance?","options":["Nadia made steady progress with her reading practice.","Nadia did steady progress with her reading practice."],"correctIndex":0,"explanation":"Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word."},{"id":"cefr-a2-vocabulary-03-q5","prompt":"What should you check when using Everyday Collocations for Learning?","options":["Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Learn natural word partnerships such as take notes, make progress, and pay attention instead of translating word by word."}]$json$::jsonb
),
(
  'cefr-a2-vocabulary-04', 78, 'vocabulary', 'Vocabulary for Classroom Instructions',
  'Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'vocabulary']::text[],
  $json$[{"heading":"Vocabulary for Classroom Instructions","body":"Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions.","tag":"A2 vocabulary","examples":[{"correct":"Underline the evidence that supports your answer.","incorrect":"Compare the evidence that supports your answer with a line.","note":"Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions."}],"keyPoints":["Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions."]}]$json$::jsonb, $json$[{"id":"cefr-a2-vocabulary-04-q1","prompt":"Which sentence best applies Vocabulary for Classroom Instructions?","options":["Underline the evidence that supports your answer.","Compare the evidence that supports your answer with a line."],"correctIndex":0,"explanation":"Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions."},{"id":"cefr-a2-vocabulary-04-q2","prompt":"Which statement describes the focus of Vocabulary for Classroom Instructions?","options":["Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions."},{"id":"cefr-a2-vocabulary-04-q3","prompt":"The sentence “Compare the evidence that supports your answer with a line.” needs a correction. Which option is best?","options":["Compare the evidence that supports your answer with a line.","Underline the evidence that supports your answer."],"correctIndex":1,"explanation":"Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions."},{"id":"cefr-a2-vocabulary-04-q4","prompt":"Which example follows the lesson guidance?","options":["Underline the evidence that supports your answer.","Compare the evidence that supports your answer with a line."],"correctIndex":0,"explanation":"Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions."},{"id":"cefr-a2-vocabulary-04-q5","prompt":"What should you check when using Vocabulary for Classroom Instructions?","options":["Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Distinguish classroom verbs such as discuss, compare, circle, and underline so you can follow task instructions."}]$json$::jsonb
),
(
  'cefr-b1-vocabulary-01', 79, 'vocabulary', 'Connotation and Neutral Word Choice',
  'Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'vocabulary']::text[],
  $json$[{"heading":"Connotation and Neutral Word Choice","body":"Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea.","tag":"B1 vocabulary","examples":[{"correct":"The report describes the change as substantial, without judging it as good or bad.","incorrect":"The report describes the change as a disaster, without showing any negative result.","note":"Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea."}],"keyPoints":["Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea."]}]$json$::jsonb, $json$[{"id":"cefr-b1-vocabulary-01-q1","prompt":"Which sentence best applies Connotation and Neutral Word Choice?","options":["The report describes the change as substantial, without judging it as good or bad.","The report describes the change as a disaster, without showing any negative result."],"correctIndex":0,"explanation":"Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea."},{"id":"cefr-b1-vocabulary-01-q2","prompt":"Which statement describes the focus of Connotation and Neutral Word Choice?","options":["Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea."},{"id":"cefr-b1-vocabulary-01-q3","prompt":"The sentence “The report describes the change as a disaster, without showing any negative result.” needs a correction. Which option is best?","options":["The report describes the change as a disaster, without showing any negative result.","The report describes the change as substantial, without judging it as good or bad."],"correctIndex":1,"explanation":"Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea."},{"id":"cefr-b1-vocabulary-01-q4","prompt":"Which example follows the lesson guidance?","options":["The report describes the change as substantial, without judging it as good or bad.","The report describes the change as a disaster, without showing any negative result."],"correctIndex":0,"explanation":"Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea."},{"id":"cefr-b1-vocabulary-01-q5","prompt":"What should you check when using Connotation and Neutral Word Choice?","options":["Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Notice whether a word carries approval, criticism, or a neutral tone before using it to describe a person or idea."}]$json$::jsonb
),
(
  'cefr-b1-vocabulary-02', 80, 'vocabulary', 'Prefixes and Suffixes for Meaning',
  'Use common affixes such as re-, un-, -ful, and -less to predict a word''s meaning and grammatical role.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'vocabulary']::text[],
  $json$[{"heading":"Prefixes and Suffixes for Meaning","body":"Use common affixes such as re-, un-, -ful, and -less to predict a word's meaning and grammatical role.","tag":"B1 vocabulary","examples":[{"correct":"The unclear instruction was rewritten before the class began.","incorrect":"The unclear instruction was rewrite before the class began.","note":"Use common affixes such as re-, un-, -ful, and -less to predict a word's meaning and grammatical role."}],"keyPoints":["Use common affixes such as re-, un-, -ful, and -less to predict a word's meaning and grammatical role."]}]$json$::jsonb, $json$[{"id":"cefr-b1-vocabulary-02-q1","prompt":"Which sentence best applies Prefixes and Suffixes for Meaning?","options":["The unclear instruction was rewritten before the class began.","The unclear instruction was rewrite before the class began."],"correctIndex":0,"explanation":"Use common affixes such as re-, un-, -ful, and -less to predict a word's meaning and grammatical role."},{"id":"cefr-b1-vocabulary-02-q2","prompt":"Which statement describes the focus of Prefixes and Suffixes for Meaning?","options":["Use common affixes such as re-, un-, -ful, and -less to predict a word's meaning and grammatical role.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use common affixes such as re-, un-, -ful, and -less to predict a word's meaning and grammatical role."},{"id":"cefr-b1-vocabulary-02-q3","prompt":"The sentence “The unclear instruction was rewrite before the class began.” needs a correction. Which option is best?","options":["The unclear instruction was rewrite before the class began.","The unclear instruction was rewritten before the class began."],"correctIndex":1,"explanation":"Use common affixes such as re-, un-, -ful, and -less to predict a word's meaning and grammatical role."},{"id":"cefr-b1-vocabulary-02-q4","prompt":"Which example follows the lesson guidance?","options":["The unclear instruction was rewritten before the class began.","The unclear instruction was rewrite before the class began."],"correctIndex":0,"explanation":"Use common affixes such as re-, un-, -ful, and -less to predict a word's meaning and grammatical role."},{"id":"cefr-b1-vocabulary-02-q5","prompt":"What should you check when using Prefixes and Suffixes for Meaning?","options":["Use common affixes such as re-, un-, -ful, and -less to predict a word's meaning and grammatical role.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use common affixes such as re-, un-, -ful, and -less to predict a word's meaning and grammatical role."}]$json$::jsonb
),
(
  'cefr-b1-vocabulary-03', 81, 'vocabulary', 'Academic Collocations with Make and Take',
  'Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'vocabulary']::text[],
  $json$[{"heading":"Academic Collocations with Make and Take","body":"Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts.","tag":"B1 vocabulary","examples":[{"correct":"The authors make a distinction between evidence and opinion.","incorrect":"The authors do a distinction between evidence and opinion.","note":"Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts."}],"keyPoints":["Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts."]}]$json$::jsonb, $json$[{"id":"cefr-b1-vocabulary-03-q1","prompt":"Which sentence best applies Academic Collocations with Make and Take?","options":["The authors make a distinction between evidence and opinion.","The authors do a distinction between evidence and opinion."],"correctIndex":0,"explanation":"Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts."},{"id":"cefr-b1-vocabulary-03-q2","prompt":"Which statement describes the focus of Academic Collocations with Make and Take?","options":["Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts."},{"id":"cefr-b1-vocabulary-03-q3","prompt":"The sentence “The authors do a distinction between evidence and opinion.” needs a correction. Which option is best?","options":["The authors do a distinction between evidence and opinion.","The authors make a distinction between evidence and opinion."],"correctIndex":1,"explanation":"Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts."},{"id":"cefr-b1-vocabulary-03-q4","prompt":"Which example follows the lesson guidance?","options":["The authors make a distinction between evidence and opinion.","The authors do a distinction between evidence and opinion."],"correctIndex":0,"explanation":"Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts."},{"id":"cefr-b1-vocabulary-03-q5","prompt":"What should you check when using Academic Collocations with Make and Take?","options":["Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use established combinations such as make a claim, take an approach, and make a distinction in academic contexts."}]$json$::jsonb
),
(
  'cefr-b1-vocabulary-04', 82, 'vocabulary', 'Precise Verbs for Reporting Sources',
  'Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'vocabulary']::text[],
  $json$[{"heading":"Precise Verbs for Reporting Sources","body":"Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does.","tag":"B1 vocabulary","examples":[{"correct":"The study found a link between regular practice and recall.","incorrect":"The study argued a link between regular practice and recall.","note":"Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does."}],"keyPoints":["Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does."]}]$json$::jsonb, $json$[{"id":"cefr-b1-vocabulary-04-q1","prompt":"Which sentence best applies Precise Verbs for Reporting Sources?","options":["The study found a link between regular practice and recall.","The study argued a link between regular practice and recall."],"correctIndex":0,"explanation":"Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does."},{"id":"cefr-b1-vocabulary-04-q2","prompt":"Which statement describes the focus of Precise Verbs for Reporting Sources?","options":["Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does."},{"id":"cefr-b1-vocabulary-04-q3","prompt":"The sentence “The study argued a link between regular practice and recall.” needs a correction. Which option is best?","options":["The study argued a link between regular practice and recall.","The study found a link between regular practice and recall."],"correctIndex":1,"explanation":"Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does."},{"id":"cefr-b1-vocabulary-04-q4","prompt":"Which example follows the lesson guidance?","options":["The study found a link between regular practice and recall.","The study argued a link between regular practice and recall."],"correctIndex":0,"explanation":"Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does."},{"id":"cefr-b1-vocabulary-04-q5","prompt":"What should you check when using Precise Verbs for Reporting Sources?","options":["Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Choose reporting verbs such as argue, observe, find, and acknowledge to show what a source actually does."}]$json$::jsonb
),
(
  'cefr-b2-vocabulary-01', 83, 'vocabulary', 'Register: Formal and Informal Alternatives',
  'Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'vocabulary']::text[],
  $json$[{"heading":"Register: Formal and Informal Alternatives","body":"Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed.","tag":"B2 vocabulary","examples":[{"correct":"The committee postponed the meeting until further evidence was available.","incorrect":"The committee put off the meeting till more stuff showed up.","note":"Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed."}],"keyPoints":["Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed."]}]$json$::jsonb, $json$[{"id":"cefr-b2-vocabulary-01-q1","prompt":"Which sentence best applies Register: Formal and Informal Alternatives?","options":["The committee postponed the meeting until further evidence was available.","The committee put off the meeting till more stuff showed up."],"correctIndex":0,"explanation":"Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed."},{"id":"cefr-b2-vocabulary-01-q2","prompt":"Which statement describes the focus of Register: Formal and Informal Alternatives?","options":["Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed."},{"id":"cefr-b2-vocabulary-01-q3","prompt":"The sentence “The committee put off the meeting till more stuff showed up.” needs a correction. Which option is best?","options":["The committee put off the meeting till more stuff showed up.","The committee postponed the meeting until further evidence was available."],"correctIndex":1,"explanation":"Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed."},{"id":"cefr-b2-vocabulary-01-q4","prompt":"Which example follows the lesson guidance?","options":["The committee postponed the meeting until further evidence was available.","The committee put off the meeting till more stuff showed up."],"correctIndex":0,"explanation":"Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed."},{"id":"cefr-b2-vocabulary-01-q5","prompt":"What should you check when using Register: Formal and Informal Alternatives?","options":["Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Choose vocabulary for the reader and setting, replacing casual expressions when a formal academic register is needed."}]$json$::jsonb
),
(
  'cefr-b2-vocabulary-02', 84, 'vocabulary', 'Lexical Precision and Near Synonyms',
  'Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'vocabulary']::text[],
  $json$[{"heading":"Lexical Precision and Near Synonyms","body":"Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence.","tag":"B2 vocabulary","examples":[{"correct":"The data suggest a gradual increase in attendance.","incorrect":"The data prove a gradual increase in attendance.","note":"Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence."}],"keyPoints":["Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence."]}]$json$::jsonb, $json$[{"id":"cefr-b2-vocabulary-02-q1","prompt":"Which sentence best applies Lexical Precision and Near Synonyms?","options":["The data suggest a gradual increase in attendance.","The data prove a gradual increase in attendance."],"correctIndex":0,"explanation":"Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence."},{"id":"cefr-b2-vocabulary-02-q2","prompt":"Which statement describes the focus of Lexical Precision and Near Synonyms?","options":["Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence."},{"id":"cefr-b2-vocabulary-02-q3","prompt":"The sentence “The data prove a gradual increase in attendance.” needs a correction. Which option is best?","options":["The data prove a gradual increase in attendance.","The data suggest a gradual increase in attendance."],"correctIndex":1,"explanation":"Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence."},{"id":"cefr-b2-vocabulary-02-q4","prompt":"Which example follows the lesson guidance?","options":["The data suggest a gradual increase in attendance.","The data prove a gradual increase in attendance."],"correctIndex":0,"explanation":"Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence."},{"id":"cefr-b2-vocabulary-02-q5","prompt":"What should you check when using Lexical Precision and Near Synonyms?","options":["Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Compare near synonyms by meaning and collocation so a precise word does not overstate the evidence."}]$json$::jsonb
),
(
  'cefr-b2-vocabulary-03', 85, 'vocabulary', 'Compound Nouns in Academic Topics',
  'Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'vocabulary']::text[],
  $json$[{"heading":"Compound Nouns in Academic Topics","body":"Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey.","tag":"B2 vocabulary","examples":[{"correct":"The student survey included questions about study habits.","incorrect":"The survey student included questions about habits study.","note":"Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey."}],"keyPoints":["Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey."]}]$json$::jsonb, $json$[{"id":"cefr-b2-vocabulary-03-q1","prompt":"Which sentence best applies Compound Nouns in Academic Topics?","options":["The student survey included questions about study habits.","The survey student included questions about habits study."],"correctIndex":0,"explanation":"Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey."},{"id":"cefr-b2-vocabulary-03-q2","prompt":"Which statement describes the focus of Compound Nouns in Academic Topics?","options":["Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey."},{"id":"cefr-b2-vocabulary-03-q3","prompt":"The sentence “The survey student included questions about habits study.” needs a correction. Which option is best?","options":["The survey student included questions about habits study.","The student survey included questions about study habits."],"correctIndex":1,"explanation":"Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey."},{"id":"cefr-b2-vocabulary-03-q4","prompt":"Which example follows the lesson guidance?","options":["The student survey included questions about study habits.","The survey student included questions about habits study."],"correctIndex":0,"explanation":"Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey."},{"id":"cefr-b2-vocabulary-03-q5","prompt":"What should you check when using Compound Nouns in Academic Topics?","options":["Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Read compound nouns as a unit and identify which word carries the main meaning, such as research method or student survey."}]$json$::jsonb
),
(
  'cefr-b2-vocabulary-04', 86, 'vocabulary', 'Multiple Meanings and Context',
  'Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'vocabulary']::text[],
  $json$[{"heading":"Multiple Meanings and Context","body":"Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present.","tag":"B2 vocabulary","examples":[{"correct":"The researchers conduct interviews with first-year students.","incorrect":"The researchers conduct the interview findings in a table.","note":"Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present."}],"keyPoints":["Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present."]}]$json$::jsonb, $json$[{"id":"cefr-b2-vocabulary-04-q1","prompt":"Which sentence best applies Multiple Meanings and Context?","options":["The researchers conduct interviews with first-year students.","The researchers conduct the interview findings in a table."],"correctIndex":0,"explanation":"Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present."},{"id":"cefr-b2-vocabulary-04-q2","prompt":"Which statement describes the focus of Multiple Meanings and Context?","options":["Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present."},{"id":"cefr-b2-vocabulary-04-q3","prompt":"The sentence “The researchers conduct the interview findings in a table.” needs a correction. Which option is best?","options":["The researchers conduct the interview findings in a table.","The researchers conduct interviews with first-year students."],"correctIndex":1,"explanation":"Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present."},{"id":"cefr-b2-vocabulary-04-q4","prompt":"Which example follows the lesson guidance?","options":["The researchers conduct interviews with first-year students.","The researchers conduct the interview findings in a table."],"correctIndex":0,"explanation":"Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present."},{"id":"cefr-b2-vocabulary-04-q5","prompt":"What should you check when using Multiple Meanings and Context?","options":["Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use the surrounding subject and collocations to select the intended meaning of words such as issue, conduct, and present."}]$json$::jsonb
),
(
  'cefr-c1-vocabulary-01', 87, 'vocabulary', 'Idiomatic Phrasing in Academic Prose',
  'Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'vocabulary']::text[],
  $json$[{"heading":"Idiomatic Phrasing in Academic Prose","body":"Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits.","tag":"C1 vocabulary","examples":[{"correct":"The interviews shed light on barriers that the survey could not capture.","incorrect":"The interviews poured light on barriers that the survey could not capture.","note":"Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits."}],"keyPoints":["Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits."]}]$json$::jsonb, $json$[{"id":"cefr-c1-vocabulary-01-q1","prompt":"Which sentence best applies Idiomatic Phrasing in Academic Prose?","options":["The interviews shed light on barriers that the survey could not capture.","The interviews poured light on barriers that the survey could not capture."],"correctIndex":0,"explanation":"Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits."},{"id":"cefr-c1-vocabulary-01-q2","prompt":"Which statement describes the focus of Idiomatic Phrasing in Academic Prose?","options":["Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits."},{"id":"cefr-c1-vocabulary-01-q3","prompt":"The sentence “The interviews poured light on barriers that the survey could not capture.” needs a correction. Which option is best?","options":["The interviews poured light on barriers that the survey could not capture.","The interviews shed light on barriers that the survey could not capture."],"correctIndex":1,"explanation":"Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits."},{"id":"cefr-c1-vocabulary-01-q4","prompt":"Which example follows the lesson guidance?","options":["The interviews shed light on barriers that the survey could not capture.","The interviews poured light on barriers that the survey could not capture."],"correctIndex":0,"explanation":"Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits."},{"id":"cefr-c1-vocabulary-01-q5","prompt":"What should you check when using Idiomatic Phrasing in Academic Prose?","options":["Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Recognize conventional phrases such as shed light on and draw a distinction, and use them only where their meaning fits."}]$json$::jsonb
),
(
  'cefr-c1-vocabulary-02', 88, 'vocabulary', 'Semantic Prosody in Collocations',
  'Check the typical positive or negative associations of a word partnership before placing it in an evaluation.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'vocabulary']::text[],
  $json$[{"heading":"Semantic Prosody in Collocations","body":"Check the typical positive or negative associations of a word partnership before placing it in an evaluation.","tag":"C1 vocabulary","examples":[{"correct":"The team tackled the complex problem with a careful plan.","incorrect":"The team tackled the pleasant celebration with a careful plan.","note":"Check the typical positive or negative associations of a word partnership before placing it in an evaluation."}],"keyPoints":["Check the typical positive or negative associations of a word partnership before placing it in an evaluation."]}]$json$::jsonb, $json$[{"id":"cefr-c1-vocabulary-02-q1","prompt":"Which sentence best applies Semantic Prosody in Collocations?","options":["The team tackled the complex problem with a careful plan.","The team tackled the pleasant celebration with a careful plan."],"correctIndex":0,"explanation":"Check the typical positive or negative associations of a word partnership before placing it in an evaluation."},{"id":"cefr-c1-vocabulary-02-q2","prompt":"Which statement describes the focus of Semantic Prosody in Collocations?","options":["Check the typical positive or negative associations of a word partnership before placing it in an evaluation.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Check the typical positive or negative associations of a word partnership before placing it in an evaluation."},{"id":"cefr-c1-vocabulary-02-q3","prompt":"The sentence “The team tackled the pleasant celebration with a careful plan.” needs a correction. Which option is best?","options":["The team tackled the pleasant celebration with a careful plan.","The team tackled the complex problem with a careful plan."],"correctIndex":1,"explanation":"Check the typical positive or negative associations of a word partnership before placing it in an evaluation."},{"id":"cefr-c1-vocabulary-02-q4","prompt":"Which example follows the lesson guidance?","options":["The team tackled the complex problem with a careful plan.","The team tackled the pleasant celebration with a careful plan."],"correctIndex":0,"explanation":"Check the typical positive or negative associations of a word partnership before placing it in an evaluation."},{"id":"cefr-c1-vocabulary-02-q5","prompt":"What should you check when using Semantic Prosody in Collocations?","options":["Check the typical positive or negative associations of a word partnership before placing it in an evaluation.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Check the typical positive or negative associations of a word partnership before placing it in an evaluation."}]$json$::jsonb
),
(
  'cefr-c1-vocabulary-03', 89, 'vocabulary', 'Lexical Density without Unclear Prose',
  'Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'vocabulary']::text[],
  $json$[{"heading":"Lexical Density without Unclear Prose","body":"Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader.","tag":"C1 vocabulary","examples":[{"correct":"The review identifies gaps in the existing evidence.","incorrect":"The identification of the gapness in the evidence was existing.","note":"Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader."}],"keyPoints":["Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader."]}]$json$::jsonb, $json$[{"id":"cefr-c1-vocabulary-03-q1","prompt":"Which sentence best applies Lexical Density without Unclear Prose?","options":["The review identifies gaps in the existing evidence.","The identification of the gapness in the evidence was existing."],"correctIndex":0,"explanation":"Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader."},{"id":"cefr-c1-vocabulary-03-q2","prompt":"Which statement describes the focus of Lexical Density without Unclear Prose?","options":["Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader."},{"id":"cefr-c1-vocabulary-03-q3","prompt":"The sentence “The identification of the gapness in the evidence was existing.” needs a correction. Which option is best?","options":["The identification of the gapness in the evidence was existing.","The review identifies gaps in the existing evidence."],"correctIndex":1,"explanation":"Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader."},{"id":"cefr-c1-vocabulary-03-q4","prompt":"Which example follows the lesson guidance?","options":["The review identifies gaps in the existing evidence.","The identification of the gapness in the evidence was existing."],"correctIndex":0,"explanation":"Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader."},{"id":"cefr-c1-vocabulary-03-q5","prompt":"What should you check when using Lexical Density without Unclear Prose?","options":["Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use precise nouns and verbs to compress information, but keep key relationships explicit for the reader."}]$json$::jsonb
),
(
  'cefr-c1-vocabulary-04', 90, 'vocabulary', 'Formal Phrasal Verbs and Single-Word Equivalents',
  'Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'vocabulary']::text[],
  $json$[{"heading":"Formal Phrasal Verbs and Single-Word Equivalents","body":"Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity.","tag":"C1 vocabulary","examples":[{"correct":"The authors examined the assumptions behind the model.","incorrect":"The authors looked into of the assumptions behind the model.","note":"Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity."}],"keyPoints":["Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity."]}]$json$::jsonb, $json$[{"id":"cefr-c1-vocabulary-04-q1","prompt":"Which sentence best applies Formal Phrasal Verbs and Single-Word Equivalents?","options":["The authors examined the assumptions behind the model.","The authors looked into of the assumptions behind the model."],"correctIndex":0,"explanation":"Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity."},{"id":"cefr-c1-vocabulary-04-q2","prompt":"Which statement describes the focus of Formal Phrasal Verbs and Single-Word Equivalents?","options":["Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity."},{"id":"cefr-c1-vocabulary-04-q3","prompt":"The sentence “The authors looked into of the assumptions behind the model.” needs a correction. Which option is best?","options":["The authors looked into of the assumptions behind the model.","The authors examined the assumptions behind the model."],"correctIndex":1,"explanation":"Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity."},{"id":"cefr-c1-vocabulary-04-q4","prompt":"Which example follows the lesson guidance?","options":["The authors examined the assumptions behind the model.","The authors looked into of the assumptions behind the model."],"correctIndex":0,"explanation":"Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity."},{"id":"cefr-c1-vocabulary-04-q5","prompt":"What should you check when using Formal Phrasal Verbs and Single-Word Equivalents?","options":["Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Choose between a phrasal verb and a single-word equivalent according to audience, tone, and clarity."}]$json$::jsonb
),
(
  'cefr-c2-vocabulary-01', 91, 'vocabulary', 'Fine-Grained Connotation in Evaluation',
  'Select evaluative words whose degree and emotional coloring match the evidence and the writer''s intended stance.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'vocabulary']::text[],
  $json$[{"heading":"Fine-Grained Connotation in Evaluation","body":"Select evaluative words whose degree and emotional coloring match the evidence and the writer's intended stance.","tag":"C2 vocabulary","examples":[{"correct":"The proposal is ambitious, though several implementation details remain unresolved.","incorrect":"The proposal is flawless, though several implementation details remain unresolved.","note":"Select evaluative words whose degree and emotional coloring match the evidence and the writer's intended stance."}],"keyPoints":["Select evaluative words whose degree and emotional coloring match the evidence and the writer's intended stance."]}]$json$::jsonb, $json$[{"id":"cefr-c2-vocabulary-01-q1","prompt":"Which sentence best applies Fine-Grained Connotation in Evaluation?","options":["The proposal is ambitious, though several implementation details remain unresolved.","The proposal is flawless, though several implementation details remain unresolved."],"correctIndex":0,"explanation":"Select evaluative words whose degree and emotional coloring match the evidence and the writer's intended stance."},{"id":"cefr-c2-vocabulary-01-q2","prompt":"Which statement describes the focus of Fine-Grained Connotation in Evaluation?","options":["Select evaluative words whose degree and emotional coloring match the evidence and the writer's intended stance.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Select evaluative words whose degree and emotional coloring match the evidence and the writer's intended stance."},{"id":"cefr-c2-vocabulary-01-q3","prompt":"The sentence “The proposal is flawless, though several implementation details remain unresolved.” needs a correction. Which option is best?","options":["The proposal is flawless, though several implementation details remain unresolved.","The proposal is ambitious, though several implementation details remain unresolved."],"correctIndex":1,"explanation":"Select evaluative words whose degree and emotional coloring match the evidence and the writer's intended stance."},{"id":"cefr-c2-vocabulary-01-q4","prompt":"Which example follows the lesson guidance?","options":["The proposal is ambitious, though several implementation details remain unresolved.","The proposal is flawless, though several implementation details remain unresolved."],"correctIndex":0,"explanation":"Select evaluative words whose degree and emotional coloring match the evidence and the writer's intended stance."},{"id":"cefr-c2-vocabulary-01-q5","prompt":"What should you check when using Fine-Grained Connotation in Evaluation?","options":["Select evaluative words whose degree and emotional coloring match the evidence and the writer's intended stance.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Select evaluative words whose degree and emotional coloring match the evidence and the writer's intended stance."}]$json$::jsonb
),
(
  'cefr-c2-vocabulary-02', 92, 'vocabulary', 'Figurative Extensions of Common Words',
  'Interpret a familiar word metaphorically when the surrounding argument supports that extended sense.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'vocabulary']::text[],
  $json$[{"heading":"Figurative Extensions of Common Words","body":"Interpret a familiar word metaphorically when the surrounding argument supports that extended sense.","tag":"C2 vocabulary","examples":[{"correct":"The new evidence shifts the debate toward a narrower claim.","incorrect":"The new evidence physically moves the debate into another room.","note":"Interpret a familiar word metaphorically when the surrounding argument supports that extended sense."}],"keyPoints":["Interpret a familiar word metaphorically when the surrounding argument supports that extended sense."]}]$json$::jsonb, $json$[{"id":"cefr-c2-vocabulary-02-q1","prompt":"Which sentence best applies Figurative Extensions of Common Words?","options":["The new evidence shifts the debate toward a narrower claim.","The new evidence physically moves the debate into another room."],"correctIndex":0,"explanation":"Interpret a familiar word metaphorically when the surrounding argument supports that extended sense."},{"id":"cefr-c2-vocabulary-02-q2","prompt":"Which statement describes the focus of Figurative Extensions of Common Words?","options":["Interpret a familiar word metaphorically when the surrounding argument supports that extended sense.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Interpret a familiar word metaphorically when the surrounding argument supports that extended sense."},{"id":"cefr-c2-vocabulary-02-q3","prompt":"The sentence “The new evidence physically moves the debate into another room.” needs a correction. Which option is best?","options":["The new evidence physically moves the debate into another room.","The new evidence shifts the debate toward a narrower claim."],"correctIndex":1,"explanation":"Interpret a familiar word metaphorically when the surrounding argument supports that extended sense."},{"id":"cefr-c2-vocabulary-02-q4","prompt":"Which example follows the lesson guidance?","options":["The new evidence shifts the debate toward a narrower claim.","The new evidence physically moves the debate into another room."],"correctIndex":0,"explanation":"Interpret a familiar word metaphorically when the surrounding argument supports that extended sense."},{"id":"cefr-c2-vocabulary-02-q5","prompt":"What should you check when using Figurative Extensions of Common Words?","options":["Interpret a familiar word metaphorically when the surrounding argument supports that extended sense.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Interpret a familiar word metaphorically when the surrounding argument supports that extended sense."}]$json$::jsonb
),
(
  'cefr-c2-vocabulary-03', 93, 'vocabulary', 'Discriminating among Near Synonyms',
  'Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'vocabulary']::text[],
  $json$[{"heading":"Discriminating among Near Synonyms","body":"Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable.","tag":"C2 vocabulary","examples":[{"correct":"The evidence corroborates the account without establishing every detail.","incorrect":"The evidence confirms every detail while only partly supporting the account.","note":"Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable."}],"keyPoints":["Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable."]}]$json$::jsonb, $json$[{"id":"cefr-c2-vocabulary-03-q1","prompt":"Which sentence best applies Discriminating among Near Synonyms?","options":["The evidence corroborates the account without establishing every detail.","The evidence confirms every detail while only partly supporting the account."],"correctIndex":0,"explanation":"Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable."},{"id":"cefr-c2-vocabulary-03-q2","prompt":"Which statement describes the focus of Discriminating among Near Synonyms?","options":["Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable."},{"id":"cefr-c2-vocabulary-03-q3","prompt":"The sentence “The evidence confirms every detail while only partly supporting the account.” needs a correction. Which option is best?","options":["The evidence confirms every detail while only partly supporting the account.","The evidence corroborates the account without establishing every detail."],"correctIndex":1,"explanation":"Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable."},{"id":"cefr-c2-vocabulary-03-q4","prompt":"Which example follows the lesson guidance?","options":["The evidence corroborates the account without establishing every detail.","The evidence confirms every detail while only partly supporting the account."],"correctIndex":0,"explanation":"Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable."},{"id":"cefr-c2-vocabulary-03-q5","prompt":"What should you check when using Discriminating among Near Synonyms?","options":["Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Compare semantic range, collocation, and register to choose among words that overlap but are not interchangeable."}]$json$::jsonb
),
(
  'cefr-c2-vocabulary-04', 94, 'vocabulary', 'Academic Idioms and Their Limits',
  'Use an academic idiom only when it adds a precise meaning and remains appropriate for the text''s register.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'vocabulary']::text[],
  $json$[{"heading":"Academic Idioms and Their Limits","body":"Use an academic idiom only when it adds a precise meaning and remains appropriate for the text's register.","tag":"C2 vocabulary","examples":[{"correct":"The distinction is central to the analysis, so the authors define both terms.","incorrect":"The authors hit the distinction out of the park in their analysis.","note":"Use an academic idiom only when it adds a precise meaning and remains appropriate for the text's register."}],"keyPoints":["Use an academic idiom only when it adds a precise meaning and remains appropriate for the text's register."]}]$json$::jsonb, $json$[{"id":"cefr-c2-vocabulary-04-q1","prompt":"Which sentence best applies Academic Idioms and Their Limits?","options":["The distinction is central to the analysis, so the authors define both terms.","The authors hit the distinction out of the park in their analysis."],"correctIndex":0,"explanation":"Use an academic idiom only when it adds a precise meaning and remains appropriate for the text's register."},{"id":"cefr-c2-vocabulary-04-q2","prompt":"Which statement describes the focus of Academic Idioms and Their Limits?","options":["Use an academic idiom only when it adds a precise meaning and remains appropriate for the text's register.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use an academic idiom only when it adds a precise meaning and remains appropriate for the text's register."},{"id":"cefr-c2-vocabulary-04-q3","prompt":"The sentence “The authors hit the distinction out of the park in their analysis.” needs a correction. Which option is best?","options":["The authors hit the distinction out of the park in their analysis.","The distinction is central to the analysis, so the authors define both terms."],"correctIndex":1,"explanation":"Use an academic idiom only when it adds a precise meaning and remains appropriate for the text's register."},{"id":"cefr-c2-vocabulary-04-q4","prompt":"Which example follows the lesson guidance?","options":["The distinction is central to the analysis, so the authors define both terms.","The authors hit the distinction out of the park in their analysis."],"correctIndex":0,"explanation":"Use an academic idiom only when it adds a precise meaning and remains appropriate for the text's register."},{"id":"cefr-c2-vocabulary-04-q5","prompt":"What should you check when using Academic Idioms and Their Limits?","options":["Use an academic idiom only when it adds a precise meaning and remains appropriate for the text's register.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Use an academic idiom only when it adds a precise meaning and remains appropriate for the text's register."}]$json$::jsonb
),
(
  'cefr-c2-vocabulary-05', 95, 'vocabulary', 'Subtle Connectors for Logical Relations',
  'Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'vocabulary']::text[],
  $json$[{"heading":"Subtle Connectors for Logical Relations","body":"Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast.","tag":"C2 vocabulary","examples":[{"correct":"The sample is small; nevertheless, it reveals a pattern worth testing.","incorrect":"The sample is small; therefore, it reveals a pattern worth testing.","note":"Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast."}],"keyPoints":["Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast."]}]$json$::jsonb, $json$[{"id":"cefr-c2-vocabulary-05-q1","prompt":"Which sentence best applies Subtle Connectors for Logical Relations?","options":["The sample is small; nevertheless, it reveals a pattern worth testing.","The sample is small; therefore, it reveals a pattern worth testing."],"correctIndex":0,"explanation":"Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast."},{"id":"cefr-c2-vocabulary-05-q2","prompt":"Which statement describes the focus of Subtle Connectors for Logical Relations?","options":["Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast."},{"id":"cefr-c2-vocabulary-05-q3","prompt":"The sentence “The sample is small; therefore, it reveals a pattern worth testing.” needs a correction. Which option is best?","options":["The sample is small; therefore, it reveals a pattern worth testing.","The sample is small; nevertheless, it reveals a pattern worth testing."],"correctIndex":1,"explanation":"Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast."},{"id":"cefr-c2-vocabulary-05-q4","prompt":"Which example follows the lesson guidance?","options":["The sample is small; nevertheless, it reveals a pattern worth testing.","The sample is small; therefore, it reveals a pattern worth testing."],"correctIndex":0,"explanation":"Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast."},{"id":"cefr-c2-vocabulary-05-q5","prompt":"What should you check when using Subtle Connectors for Logical Relations?","options":["Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast.","Every synonym fits the same sentence equally well.","A word should always be translated directly without checking context.","A dictionary gives only one meaning for each word."],"correctIndex":0,"explanation":"Choose a connector that matches the exact relation, such as concession, qualification, consequence, or contrast."}]$json$::jsonb
),
(
  'cefr-a1-writing-01', 96, 'writing', 'Capital Letters and Sentence Endings',
  'Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'writing']::text[],
  $json$[{"heading":"Capital Letters and Sentence Endings","body":"Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose.","tag":"A1 writing","examples":[{"correct":"Our class starts at nine o'clock.","incorrect":"our class starts at nine o'clock","note":"Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose."}],"keyPoints":["Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose."]}]$json$::jsonb, $json$[{"id":"cefr-a1-writing-01-q1","prompt":"Which sentence best applies Capital Letters and Sentence Endings?","options":["Our class starts at nine o'clock.","our class starts at nine o'clock"],"correctIndex":0,"explanation":"Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose."},{"id":"cefr-a1-writing-01-q2","prompt":"Which statement describes the focus of Capital Letters and Sentence Endings?","options":["Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose."},{"id":"cefr-a1-writing-01-q3","prompt":"The sentence “our class starts at nine o'clock” needs a correction. Which option is best?","options":["our class starts at nine o'clock","Our class starts at nine o'clock."],"correctIndex":1,"explanation":"Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose."},{"id":"cefr-a1-writing-01-q4","prompt":"Which example follows the lesson guidance?","options":["Our class starts at nine o'clock.","our class starts at nine o'clock"],"correctIndex":0,"explanation":"Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose."},{"id":"cefr-a1-writing-01-q5","prompt":"What should you check when using Capital Letters and Sentence Endings?","options":["Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Begin a complete sentence with a capital letter and end it with punctuation that matches its purpose."}]$json$::jsonb
),
(
  'cefr-a1-writing-02', 97, 'writing', 'Writing Clear Subject and Verb Sentences',
  'Give each basic sentence a subject and a verb so the reader can identify who acts or what happens.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'writing']::text[],
  $json$[{"heading":"Writing Clear Subject and Verb Sentences","body":"Give each basic sentence a subject and a verb so the reader can identify who acts or what happens.","tag":"A1 writing","examples":[{"correct":"The students compare their answers after the quiz.","incorrect":"Compare their answers after the quiz the students.","note":"Give each basic sentence a subject and a verb so the reader can identify who acts or what happens."}],"keyPoints":["Give each basic sentence a subject and a verb so the reader can identify who acts or what happens."]}]$json$::jsonb, $json$[{"id":"cefr-a1-writing-02-q1","prompt":"Which sentence best applies Writing Clear Subject and Verb Sentences?","options":["The students compare their answers after the quiz.","Compare their answers after the quiz the students."],"correctIndex":0,"explanation":"Give each basic sentence a subject and a verb so the reader can identify who acts or what happens."},{"id":"cefr-a1-writing-02-q2","prompt":"Which statement describes the focus of Writing Clear Subject and Verb Sentences?","options":["Give each basic sentence a subject and a verb so the reader can identify who acts or what happens.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Give each basic sentence a subject and a verb so the reader can identify who acts or what happens."},{"id":"cefr-a1-writing-02-q3","prompt":"The sentence “Compare their answers after the quiz the students.” needs a correction. Which option is best?","options":["Compare their answers after the quiz the students.","The students compare their answers after the quiz."],"correctIndex":1,"explanation":"Give each basic sentence a subject and a verb so the reader can identify who acts or what happens."},{"id":"cefr-a1-writing-02-q4","prompt":"Which example follows the lesson guidance?","options":["The students compare their answers after the quiz.","Compare their answers after the quiz the students."],"correctIndex":0,"explanation":"Give each basic sentence a subject and a verb so the reader can identify who acts or what happens."},{"id":"cefr-a1-writing-02-q5","prompt":"What should you check when using Writing Clear Subject and Verb Sentences?","options":["Give each basic sentence a subject and a verb so the reader can identify who acts or what happens.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Give each basic sentence a subject and a verb so the reader can identify who acts or what happens."}]$json$::jsonb
),
(
  'cefr-a1-writing-03', 98, 'writing', 'Short Notes with a Clear Purpose',
  'State the reason for a note and the action or information the reader needs in a short, direct message.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'writing']::text[],
  $json$[{"heading":"Short Notes with a Clear Purpose","body":"State the reason for a note and the action or information the reader needs in a short, direct message.","tag":"A1 writing","examples":[{"correct":"Please save me a seat in the front row for today's lecture.","incorrect":"Seat front row lecture today, maybe save it.","note":"State the reason for a note and the action or information the reader needs in a short, direct message."}],"keyPoints":["State the reason for a note and the action or information the reader needs in a short, direct message."]}]$json$::jsonb, $json$[{"id":"cefr-a1-writing-03-q1","prompt":"Which sentence best applies Short Notes with a Clear Purpose?","options":["Please save me a seat in the front row for today's lecture.","Seat front row lecture today, maybe save it."],"correctIndex":0,"explanation":"State the reason for a note and the action or information the reader needs in a short, direct message."},{"id":"cefr-a1-writing-03-q2","prompt":"Which statement describes the focus of Short Notes with a Clear Purpose?","options":["State the reason for a note and the action or information the reader needs in a short, direct message.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"State the reason for a note and the action or information the reader needs in a short, direct message."},{"id":"cefr-a1-writing-03-q3","prompt":"The sentence “Seat front row lecture today, maybe save it.” needs a correction. Which option is best?","options":["Seat front row lecture today, maybe save it.","Please save me a seat in the front row for today's lecture."],"correctIndex":1,"explanation":"State the reason for a note and the action or information the reader needs in a short, direct message."},{"id":"cefr-a1-writing-03-q4","prompt":"Which example follows the lesson guidance?","options":["Please save me a seat in the front row for today's lecture.","Seat front row lecture today, maybe save it."],"correctIndex":0,"explanation":"State the reason for a note and the action or information the reader needs in a short, direct message."},{"id":"cefr-a1-writing-03-q5","prompt":"What should you check when using Short Notes with a Clear Purpose?","options":["State the reason for a note and the action or information the reader needs in a short, direct message.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"State the reason for a note and the action or information the reader needs in a short, direct message."}]$json$::jsonb
),
(
  'cefr-a1-writing-04', 99, 'writing', 'Joining Simple Ideas with And, But, and Or',
  'Use and to add a related idea, but to show contrast, and or to present a choice.', 'Beginner', 1, 'A1',
  6, ARRAY['A1', 'writing']::text[],
  $json$[{"heading":"Joining Simple Ideas with And, But, and Or","body":"Use and to add a related idea, but to show contrast, and or to present a choice.","tag":"A1 writing","examples":[{"correct":"I wanted to join the study group, but I had a class at that time.","incorrect":"I wanted to join the study group, or I had a class at that time.","note":"Use and to add a related idea, but to show contrast, and or to present a choice."}],"keyPoints":["Use and to add a related idea, but to show contrast, and or to present a choice."]}]$json$::jsonb, $json$[{"id":"cefr-a1-writing-04-q1","prompt":"Which sentence best applies Joining Simple Ideas with And, But, and Or?","options":["I wanted to join the study group, but I had a class at that time.","I wanted to join the study group, or I had a class at that time."],"correctIndex":0,"explanation":"Use and to add a related idea, but to show contrast, and or to present a choice."},{"id":"cefr-a1-writing-04-q2","prompt":"Which statement describes the focus of Joining Simple Ideas with And, But, and Or?","options":["Use and to add a related idea, but to show contrast, and or to present a choice.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Use and to add a related idea, but to show contrast, and or to present a choice."},{"id":"cefr-a1-writing-04-q3","prompt":"The sentence “I wanted to join the study group, or I had a class at that time.” needs a correction. Which option is best?","options":["I wanted to join the study group, or I had a class at that time.","I wanted to join the study group, but I had a class at that time."],"correctIndex":1,"explanation":"Use and to add a related idea, but to show contrast, and or to present a choice."},{"id":"cefr-a1-writing-04-q4","prompt":"Which example follows the lesson guidance?","options":["I wanted to join the study group, but I had a class at that time.","I wanted to join the study group, or I had a class at that time."],"correctIndex":0,"explanation":"Use and to add a related idea, but to show contrast, and or to present a choice."},{"id":"cefr-a1-writing-04-q5","prompt":"What should you check when using Joining Simple Ideas with And, But, and Or?","options":["Use and to add a related idea, but to show contrast, and or to present a choice.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Use and to add a related idea, but to show contrast, and or to present a choice."}]$json$::jsonb
),
(
  'cefr-a2-writing-01', 100, 'writing', 'Ordering Sentences in a Short Paragraph',
  'Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'writing']::text[],
  $json$[{"heading":"Ordering Sentences in a Short Paragraph","body":"Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea.","tag":"A2 writing","examples":[{"correct":"Our group chose a research question. Then we gathered sources and wrote a short summary.","incorrect":"Then we gathered sources. Our group chose a research question after the summary was finished.","note":"Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea."}],"keyPoints":["Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea."]}]$json$::jsonb, $json$[{"id":"cefr-a2-writing-01-q1","prompt":"Which sentence best applies Ordering Sentences in a Short Paragraph?","options":["Our group chose a research question. Then we gathered sources and wrote a short summary.","Then we gathered sources. Our group chose a research question after the summary was finished."],"correctIndex":0,"explanation":"Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea."},{"id":"cefr-a2-writing-01-q2","prompt":"Which statement describes the focus of Ordering Sentences in a Short Paragraph?","options":["Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea."},{"id":"cefr-a2-writing-01-q3","prompt":"The sentence “Then we gathered sources. Our group chose a research question after the summary was finished.” needs a correction. Which option is best?","options":["Then we gathered sources. Our group chose a research question after the summary was finished.","Our group chose a research question. Then we gathered sources and wrote a short summary."],"correctIndex":1,"explanation":"Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea."},{"id":"cefr-a2-writing-01-q4","prompt":"Which example follows the lesson guidance?","options":["Our group chose a research question. Then we gathered sources and wrote a short summary.","Then we gathered sources. Our group chose a research question after the summary was finished."],"correctIndex":0,"explanation":"Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea."},{"id":"cefr-a2-writing-01-q5","prompt":"What should you check when using Ordering Sentences in a Short Paragraph?","options":["Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Arrange a paragraph so its topic comes first, supporting details follow, and the final sentence closes the idea."}]$json$::jsonb
),
(
  'cefr-a2-writing-02', 101, 'writing', 'Explaining Reasons with Because and So',
  'Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'writing']::text[],
  $json$[{"heading":"Explaining Reasons with Because and So","body":"Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected.","tag":"A2 writing","examples":[{"correct":"The room was full, so we moved the discussion to the library.","incorrect":"The room was full, because we moved the discussion to the library.","note":"Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected."}],"keyPoints":["Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected."]}]$json$::jsonb, $json$[{"id":"cefr-a2-writing-02-q1","prompt":"Which sentence best applies Explaining Reasons with Because and So?","options":["The room was full, so we moved the discussion to the library.","The room was full, because we moved the discussion to the library."],"correctIndex":0,"explanation":"Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected."},{"id":"cefr-a2-writing-02-q2","prompt":"Which statement describes the focus of Explaining Reasons with Because and So?","options":["Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected."},{"id":"cefr-a2-writing-02-q3","prompt":"The sentence “The room was full, because we moved the discussion to the library.” needs a correction. Which option is best?","options":["The room was full, because we moved the discussion to the library.","The room was full, so we moved the discussion to the library."],"correctIndex":1,"explanation":"Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected."},{"id":"cefr-a2-writing-02-q4","prompt":"Which example follows the lesson guidance?","options":["The room was full, so we moved the discussion to the library.","The room was full, because we moved the discussion to the library."],"correctIndex":0,"explanation":"Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected."},{"id":"cefr-a2-writing-02-q5","prompt":"What should you check when using Explaining Reasons with Because and So?","options":["Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Use because to introduce a reason and so to introduce its result, keeping the cause and outcome connected."}]$json$::jsonb
),
(
  'cefr-a2-writing-03', 102, 'writing', 'Time Order in a Short Narrative',
  'Use time markers such as before, after, and later to show the order of events in a short account.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'writing']::text[],
  $json$[{"heading":"Time Order in a Short Narrative","body":"Use time markers such as before, after, and later to show the order of events in a short account.","tag":"A2 writing","examples":[{"correct":"After the lecture ended, we discussed the assignment in the hallway.","incorrect":"After the lecture ended, we discussed the assignment before the lecture began.","note":"Use time markers such as before, after, and later to show the order of events in a short account."}],"keyPoints":["Use time markers such as before, after, and later to show the order of events in a short account."]}]$json$::jsonb, $json$[{"id":"cefr-a2-writing-03-q1","prompt":"Which sentence best applies Time Order in a Short Narrative?","options":["After the lecture ended, we discussed the assignment in the hallway.","After the lecture ended, we discussed the assignment before the lecture began."],"correctIndex":0,"explanation":"Use time markers such as before, after, and later to show the order of events in a short account."},{"id":"cefr-a2-writing-03-q2","prompt":"Which statement describes the focus of Time Order in a Short Narrative?","options":["Use time markers such as before, after, and later to show the order of events in a short account.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Use time markers such as before, after, and later to show the order of events in a short account."},{"id":"cefr-a2-writing-03-q3","prompt":"The sentence “After the lecture ended, we discussed the assignment before the lecture began.” needs a correction. Which option is best?","options":["After the lecture ended, we discussed the assignment before the lecture began.","After the lecture ended, we discussed the assignment in the hallway."],"correctIndex":1,"explanation":"Use time markers such as before, after, and later to show the order of events in a short account."},{"id":"cefr-a2-writing-03-q4","prompt":"Which example follows the lesson guidance?","options":["After the lecture ended, we discussed the assignment in the hallway.","After the lecture ended, we discussed the assignment before the lecture began."],"correctIndex":0,"explanation":"Use time markers such as before, after, and later to show the order of events in a short account."},{"id":"cefr-a2-writing-03-q5","prompt":"What should you check when using Time Order in a Short Narrative?","options":["Use time markers such as before, after, and later to show the order of events in a short account.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Use time markers such as before, after, and later to show the order of events in a short account."}]$json$::jsonb
),
(
  'cefr-a2-writing-04', 103, 'writing', 'Polite Email Greetings and Closings',
  'Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete.', 'Beginner', 1, 'A2',
  7, ARRAY['A2', 'writing']::text[],
  $json$[{"heading":"Polite Email Greetings and Closings","body":"Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete.","tag":"A2 writing","examples":[{"correct":"Dear Ms. Sari, ... Best regards, Rafi","incorrect":"Hey teacher, ... bye whoever, me","note":"Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete."}],"keyPoints":["Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete."]}]$json$::jsonb, $json$[{"id":"cefr-a2-writing-04-q1","prompt":"Which sentence best applies Polite Email Greetings and Closings?","options":["Dear Ms. Sari, ... Best regards, Rafi","Hey teacher, ... bye whoever, me"],"correctIndex":0,"explanation":"Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete."},{"id":"cefr-a2-writing-04-q2","prompt":"Which statement describes the focus of Polite Email Greetings and Closings?","options":["Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete."},{"id":"cefr-a2-writing-04-q3","prompt":"The sentence “Hey teacher, ... bye whoever, me” needs a correction. Which option is best?","options":["Hey teacher, ... bye whoever, me","Dear Ms. Sari, ... Best regards, Rafi"],"correctIndex":1,"explanation":"Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete."},{"id":"cefr-a2-writing-04-q4","prompt":"Which example follows the lesson guidance?","options":["Dear Ms. Sari, ... Best regards, Rafi","Hey teacher, ... bye whoever, me"],"correctIndex":0,"explanation":"Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete."},{"id":"cefr-a2-writing-04-q5","prompt":"What should you check when using Polite Email Greetings and Closings?","options":["Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Choose a greeting and closing that fit the reader and purpose, then include your name so the message feels complete."}]$json$::jsonb
),
(
  'cefr-b1-writing-01', 104, 'writing', 'Supporting a Topic Sentence with Details',
  'Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph''s point.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'writing']::text[],
  $json$[{"heading":"Supporting a Topic Sentence with Details","body":"Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph's point.","tag":"B1 writing","examples":[{"correct":"Regular practice improves recall. Short daily reviews also help students notice gaps in their knowledge.","incorrect":"Regular practice improves recall. The campus cafe sells soup on Thursdays.","note":"Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph's point."}],"keyPoints":["Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph's point."]}]$json$::jsonb, $json$[{"id":"cefr-b1-writing-01-q1","prompt":"Which sentence best applies Supporting a Topic Sentence with Details?","options":["Regular practice improves recall. Short daily reviews also help students notice gaps in their knowledge.","Regular practice improves recall. The campus cafe sells soup on Thursdays."],"correctIndex":0,"explanation":"Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph's point."},{"id":"cefr-b1-writing-01-q2","prompt":"Which statement describes the focus of Supporting a Topic Sentence with Details?","options":["Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph's point.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph's point."},{"id":"cefr-b1-writing-01-q3","prompt":"The sentence “Regular practice improves recall. The campus cafe sells soup on Thursdays.” needs a correction. Which option is best?","options":["Regular practice improves recall. The campus cafe sells soup on Thursdays.","Regular practice improves recall. Short daily reviews also help students notice gaps in their knowledge."],"correctIndex":1,"explanation":"Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph's point."},{"id":"cefr-b1-writing-01-q4","prompt":"Which example follows the lesson guidance?","options":["Regular practice improves recall. Short daily reviews also help students notice gaps in their knowledge.","Regular practice improves recall. The campus cafe sells soup on Thursdays."],"correctIndex":0,"explanation":"Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph's point."},{"id":"cefr-b1-writing-01-q5","prompt":"What should you check when using Supporting a Topic Sentence with Details?","options":["Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph's point.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Keep supporting sentences tied to the topic sentence and explain how each example contributes to the paragraph's point."}]$json$::jsonb
),
(
  'cefr-b1-writing-02', 105, 'writing', 'Comparing Ideas with Clear Contrast',
  'Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'writing']::text[],
  $json$[{"heading":"Comparing Ideas with Clear Contrast","body":"Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different.","tag":"B1 writing","examples":[{"correct":"Online notes are easy to search, whereas printed notes are easier to mark by hand.","incorrect":"Online notes are easy to search, whereas printed notes can marking by hand.","note":"Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different."}],"keyPoints":["Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different."]}]$json$::jsonb, $json$[{"id":"cefr-b1-writing-02-q1","prompt":"Which sentence best applies Comparing Ideas with Clear Contrast?","options":["Online notes are easy to search, whereas printed notes are easier to mark by hand.","Online notes are easy to search, whereas printed notes can marking by hand."],"correctIndex":0,"explanation":"Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different."},{"id":"cefr-b1-writing-02-q2","prompt":"Which statement describes the focus of Comparing Ideas with Clear Contrast?","options":["Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different."},{"id":"cefr-b1-writing-02-q3","prompt":"The sentence “Online notes are easy to search, whereas printed notes can marking by hand.” needs a correction. Which option is best?","options":["Online notes are easy to search, whereas printed notes can marking by hand.","Online notes are easy to search, whereas printed notes are easier to mark by hand."],"correctIndex":1,"explanation":"Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different."},{"id":"cefr-b1-writing-02-q4","prompt":"Which example follows the lesson guidance?","options":["Online notes are easy to search, whereas printed notes are easier to mark by hand.","Online notes are easy to search, whereas printed notes can marking by hand."],"correctIndex":0,"explanation":"Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different."},{"id":"cefr-b1-writing-02-q5","prompt":"What should you check when using Comparing Ideas with Clear Contrast?","options":["Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Use a clear comparison structure and parallel points so readers can see how two ideas are similar or different."}]$json$::jsonb
),
(
  'cefr-b1-writing-03', 106, 'writing', 'Paraphrasing without Changing the Claim',
  'Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'writing']::text[],
  $json$[{"heading":"Paraphrasing without Changing the Claim","body":"Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source.","tag":"B1 writing","examples":[{"correct":"The article reports that brief reviews can strengthen recall (Lee, 2025).","incorrect":"The article proves that brief reviews always guarantee perfect recall (Lee, 2025).","note":"Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source."}],"keyPoints":["Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source."]}]$json$::jsonb, $json$[{"id":"cefr-b1-writing-03-q1","prompt":"Which sentence best applies Paraphrasing without Changing the Claim?","options":["The article reports that brief reviews can strengthen recall (Lee, 2025).","The article proves that brief reviews always guarantee perfect recall (Lee, 2025)."],"correctIndex":0,"explanation":"Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source."},{"id":"cefr-b1-writing-03-q2","prompt":"Which statement describes the focus of Paraphrasing without Changing the Claim?","options":["Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source."},{"id":"cefr-b1-writing-03-q3","prompt":"The sentence “The article proves that brief reviews always guarantee perfect recall (Lee, 2025).” needs a correction. Which option is best?","options":["The article proves that brief reviews always guarantee perfect recall (Lee, 2025).","The article reports that brief reviews can strengthen recall (Lee, 2025)."],"correctIndex":1,"explanation":"Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source."},{"id":"cefr-b1-writing-03-q4","prompt":"Which example follows the lesson guidance?","options":["The article reports that brief reviews can strengthen recall (Lee, 2025).","The article proves that brief reviews always guarantee perfect recall (Lee, 2025)."],"correctIndex":0,"explanation":"Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source."},{"id":"cefr-b1-writing-03-q5","prompt":"What should you check when using Paraphrasing without Changing the Claim?","options":["Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Restate an idea in your own structure and vocabulary while preserving its meaning and acknowledging its source."}]$json$::jsonb
),
(
  'cefr-b1-writing-04', 107, 'writing', 'Reference Words for Connected Paragraphs',
  'Use this, these, and such only when the idea they refer to is clear to the reader.', 'Intermediate', 1.5, 'B1',
  8, ARRAY['B1', 'writing']::text[],
  $json$[{"heading":"Reference Words for Connected Paragraphs","body":"Use this, these, and such only when the idea they refer to is clear to the reader.","tag":"B1 writing","examples":[{"correct":"The survey included 40 responses. This sample size limits the conclusion.","incorrect":"The survey included 40 responses. This limits the conclusion.","note":"Use this, these, and such only when the idea they refer to is clear to the reader."}],"keyPoints":["Use this, these, and such only when the idea they refer to is clear to the reader."]}]$json$::jsonb, $json$[{"id":"cefr-b1-writing-04-q1","prompt":"Which sentence best applies Reference Words for Connected Paragraphs?","options":["The survey included 40 responses. This sample size limits the conclusion.","The survey included 40 responses. This limits the conclusion."],"correctIndex":0,"explanation":"Use this, these, and such only when the idea they refer to is clear to the reader."},{"id":"cefr-b1-writing-04-q2","prompt":"Which statement describes the focus of Reference Words for Connected Paragraphs?","options":["Use this, these, and such only when the idea they refer to is clear to the reader.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Use this, these, and such only when the idea they refer to is clear to the reader."},{"id":"cefr-b1-writing-04-q3","prompt":"The sentence “The survey included 40 responses. This limits the conclusion.” needs a correction. Which option is best?","options":["The survey included 40 responses. This limits the conclusion.","The survey included 40 responses. This sample size limits the conclusion."],"correctIndex":1,"explanation":"Use this, these, and such only when the idea they refer to is clear to the reader."},{"id":"cefr-b1-writing-04-q4","prompt":"Which example follows the lesson guidance?","options":["The survey included 40 responses. This sample size limits the conclusion.","The survey included 40 responses. This limits the conclusion."],"correctIndex":0,"explanation":"Use this, these, and such only when the idea they refer to is clear to the reader."},{"id":"cefr-b1-writing-04-q5","prompt":"What should you check when using Reference Words for Connected Paragraphs?","options":["Use this, these, and such only when the idea they refer to is clear to the reader.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Use this, these, and such only when the idea they refer to is clear to the reader."}]$json$::jsonb
),
(
  'cefr-b2-writing-01', 108, 'writing', 'Thesis Statements and Qualified Claims',
  'State a focused position that a paper can support, and qualify it when the available evidence has limits.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'writing']::text[],
  $json$[{"heading":"Thesis Statements and Qualified Claims","body":"State a focused position that a paper can support, and qualify it when the available evidence has limits.","tag":"B2 writing","examples":[{"correct":"Universities should expand peer tutoring where demand exceeds current support.","incorrect":"Peer tutoring is the best solution for every university problem.","note":"State a focused position that a paper can support, and qualify it when the available evidence has limits."}],"keyPoints":["State a focused position that a paper can support, and qualify it when the available evidence has limits."]}]$json$::jsonb, $json$[{"id":"cefr-b2-writing-01-q1","prompt":"Which sentence best applies Thesis Statements and Qualified Claims?","options":["Universities should expand peer tutoring where demand exceeds current support.","Peer tutoring is the best solution for every university problem."],"correctIndex":0,"explanation":"State a focused position that a paper can support, and qualify it when the available evidence has limits."},{"id":"cefr-b2-writing-01-q2","prompt":"Which statement describes the focus of Thesis Statements and Qualified Claims?","options":["State a focused position that a paper can support, and qualify it when the available evidence has limits.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"State a focused position that a paper can support, and qualify it when the available evidence has limits."},{"id":"cefr-b2-writing-01-q3","prompt":"The sentence “Peer tutoring is the best solution for every university problem.” needs a correction. Which option is best?","options":["Peer tutoring is the best solution for every university problem.","Universities should expand peer tutoring where demand exceeds current support."],"correctIndex":1,"explanation":"State a focused position that a paper can support, and qualify it when the available evidence has limits."},{"id":"cefr-b2-writing-01-q4","prompt":"Which example follows the lesson guidance?","options":["Universities should expand peer tutoring where demand exceeds current support.","Peer tutoring is the best solution for every university problem."],"correctIndex":0,"explanation":"State a focused position that a paper can support, and qualify it when the available evidence has limits."},{"id":"cefr-b2-writing-01-q5","prompt":"What should you check when using Thesis Statements and Qualified Claims?","options":["State a focused position that a paper can support, and qualify it when the available evidence has limits.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"State a focused position that a paper can support, and qualify it when the available evidence has limits."}]$json$::jsonb
),
(
  'cefr-b2-writing-02', 109, 'writing', 'Integrating Sources into a Synthesis',
  'Organize a synthesis around shared ideas and meaningful differences, not one source summary after another.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'writing']::text[],
  $json$[{"heading":"Integrating Sources into a Synthesis","body":"Organize a synthesis around shared ideas and meaningful differences, not one source summary after another.","tag":"B2 writing","examples":[{"correct":"Both studies identify cost as a barrier, although they recommend different responses.","incorrect":"Study A discusses cost. Study B discusses cost. These are two separate summaries.","note":"Organize a synthesis around shared ideas and meaningful differences, not one source summary after another."}],"keyPoints":["Organize a synthesis around shared ideas and meaningful differences, not one source summary after another."]}]$json$::jsonb, $json$[{"id":"cefr-b2-writing-02-q1","prompt":"Which sentence best applies Integrating Sources into a Synthesis?","options":["Both studies identify cost as a barrier, although they recommend different responses.","Study A discusses cost. Study B discusses cost. These are two separate summaries."],"correctIndex":0,"explanation":"Organize a synthesis around shared ideas and meaningful differences, not one source summary after another."},{"id":"cefr-b2-writing-02-q2","prompt":"Which statement describes the focus of Integrating Sources into a Synthesis?","options":["Organize a synthesis around shared ideas and meaningful differences, not one source summary after another.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Organize a synthesis around shared ideas and meaningful differences, not one source summary after another."},{"id":"cefr-b2-writing-02-q3","prompt":"The sentence “Study A discusses cost. Study B discusses cost. These are two separate summaries.” needs a correction. Which option is best?","options":["Study A discusses cost. Study B discusses cost. These are two separate summaries.","Both studies identify cost as a barrier, although they recommend different responses."],"correctIndex":1,"explanation":"Organize a synthesis around shared ideas and meaningful differences, not one source summary after another."},{"id":"cefr-b2-writing-02-q4","prompt":"Which example follows the lesson guidance?","options":["Both studies identify cost as a barrier, although they recommend different responses.","Study A discusses cost. Study B discusses cost. These are two separate summaries."],"correctIndex":0,"explanation":"Organize a synthesis around shared ideas and meaningful differences, not one source summary after another."},{"id":"cefr-b2-writing-02-q5","prompt":"What should you check when using Integrating Sources into a Synthesis?","options":["Organize a synthesis around shared ideas and meaningful differences, not one source summary after another.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Organize a synthesis around shared ideas and meaningful differences, not one source summary after another."}]$json$::jsonb
),
(
  'cefr-b2-writing-03', 110, 'writing', 'Reporting Verbs and Source Distance',
  'Choose a reporting verb that reflects the source''s action and signals whether you agree, qualify, or simply report it.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'writing']::text[],
  $json$[{"heading":"Reporting Verbs and Source Distance","body":"Choose a reporting verb that reflects the source's action and signals whether you agree, qualify, or simply report it.","tag":"B2 writing","examples":[{"correct":"The authors acknowledge that their sample is limited to one campus.","incorrect":"The authors prove that their sample is limited to one campus.","note":"Choose a reporting verb that reflects the source's action and signals whether you agree, qualify, or simply report it."}],"keyPoints":["Choose a reporting verb that reflects the source's action and signals whether you agree, qualify, or simply report it."]}]$json$::jsonb, $json$[{"id":"cefr-b2-writing-03-q1","prompt":"Which sentence best applies Reporting Verbs and Source Distance?","options":["The authors acknowledge that their sample is limited to one campus.","The authors prove that their sample is limited to one campus."],"correctIndex":0,"explanation":"Choose a reporting verb that reflects the source's action and signals whether you agree, qualify, or simply report it."},{"id":"cefr-b2-writing-03-q2","prompt":"Which statement describes the focus of Reporting Verbs and Source Distance?","options":["Choose a reporting verb that reflects the source's action and signals whether you agree, qualify, or simply report it.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Choose a reporting verb that reflects the source's action and signals whether you agree, qualify, or simply report it."},{"id":"cefr-b2-writing-03-q3","prompt":"The sentence “The authors prove that their sample is limited to one campus.” needs a correction. Which option is best?","options":["The authors prove that their sample is limited to one campus.","The authors acknowledge that their sample is limited to one campus."],"correctIndex":1,"explanation":"Choose a reporting verb that reflects the source's action and signals whether you agree, qualify, or simply report it."},{"id":"cefr-b2-writing-03-q4","prompt":"Which example follows the lesson guidance?","options":["The authors acknowledge that their sample is limited to one campus.","The authors prove that their sample is limited to one campus."],"correctIndex":0,"explanation":"Choose a reporting verb that reflects the source's action and signals whether you agree, qualify, or simply report it."},{"id":"cefr-b2-writing-03-q5","prompt":"What should you check when using Reporting Verbs and Source Distance?","options":["Choose a reporting verb that reflects the source's action and signals whether you agree, qualify, or simply report it.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Choose a reporting verb that reflects the source's action and signals whether you agree, qualify, or simply report it."}]$json$::jsonb
),
(
  'cefr-b2-writing-04', 111, 'writing', 'Transitions that Show Logical Relations',
  'Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition.', 'Intermediate', 1.5, 'B2',
  9, ARRAY['B2', 'writing']::text[],
  $json$[{"heading":"Transitions that Show Logical Relations","body":"Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition.","tag":"B2 writing","examples":[{"correct":"The first plan is less expensive; however, it requires more staff time.","incorrect":"The first plan is less expensive; therefore, it requires more staff time.","note":"Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition."}],"keyPoints":["Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition."]}]$json$::jsonb, $json$[{"id":"cefr-b2-writing-04-q1","prompt":"Which sentence best applies Transitions that Show Logical Relations?","options":["The first plan is less expensive; however, it requires more staff time.","The first plan is less expensive; therefore, it requires more staff time."],"correctIndex":0,"explanation":"Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition."},{"id":"cefr-b2-writing-04-q2","prompt":"Which statement describes the focus of Transitions that Show Logical Relations?","options":["Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition."},{"id":"cefr-b2-writing-04-q3","prompt":"The sentence “The first plan is less expensive; therefore, it requires more staff time.” needs a correction. Which option is best?","options":["The first plan is less expensive; therefore, it requires more staff time.","The first plan is less expensive; however, it requires more staff time."],"correctIndex":1,"explanation":"Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition."},{"id":"cefr-b2-writing-04-q4","prompt":"Which example follows the lesson guidance?","options":["The first plan is less expensive; however, it requires more staff time.","The first plan is less expensive; therefore, it requires more staff time."],"correctIndex":0,"explanation":"Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition."},{"id":"cefr-b2-writing-04-q5","prompt":"What should you check when using Transitions that Show Logical Relations?","options":["Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Select a transition that matches the relation between ideas, such as contrast, consequence, concession, or addition."}]$json$::jsonb
),
(
  'cefr-c1-writing-01', 112, 'writing', 'Conceding an Objection before Responding',
  'Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'writing']::text[],
  $json$[{"heading":"Conceding an Objection before Responding","body":"Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification.","tag":"C1 writing","examples":[{"correct":"Although the pilot requires staff time, its limited scope makes the workload manageable.","incorrect":"Although the pilot requires staff time, so its limited scope makes the workload manageable.","note":"Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification."}],"keyPoints":["Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification."]}]$json$::jsonb, $json$[{"id":"cefr-c1-writing-01-q1","prompt":"Which sentence best applies Conceding an Objection before Responding?","options":["Although the pilot requires staff time, its limited scope makes the workload manageable.","Although the pilot requires staff time, so its limited scope makes the workload manageable."],"correctIndex":0,"explanation":"Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification."},{"id":"cefr-c1-writing-01-q2","prompt":"Which statement describes the focus of Conceding an Objection before Responding?","options":["Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification."},{"id":"cefr-c1-writing-01-q3","prompt":"The sentence “Although the pilot requires staff time, so its limited scope makes the workload manageable.” needs a correction. Which option is best?","options":["Although the pilot requires staff time, so its limited scope makes the workload manageable.","Although the pilot requires staff time, its limited scope makes the workload manageable."],"correctIndex":1,"explanation":"Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification."},{"id":"cefr-c1-writing-01-q4","prompt":"Which example follows the lesson guidance?","options":["Although the pilot requires staff time, its limited scope makes the workload manageable.","Although the pilot requires staff time, so its limited scope makes the workload manageable."],"correctIndex":0,"explanation":"Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification."},{"id":"cefr-c1-writing-01-q5","prompt":"What should you check when using Conceding an Objection before Responding?","options":["Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Acknowledge a reasonable objection fairly, then explain why your central claim still holds or needs qualification."}]$json$::jsonb
),
(
  'cefr-c1-writing-02', 113, 'writing', 'Cohesive Topic Chains across a Section',
  'Link each paragraph''s starting point to the previous discussion while introducing the next step in the argument.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'writing']::text[],
  $json$[{"heading":"Cohesive Topic Chains across a Section","body":"Link each paragraph's starting point to the previous discussion while introducing the next step in the argument.","tag":"C1 writing","examples":[{"correct":"These access limits explain why the next section compares low-cost alternatives.","incorrect":"These access limits are mentioned. The next section begins with an unrelated example.","note":"Link each paragraph's starting point to the previous discussion while introducing the next step in the argument."}],"keyPoints":["Link each paragraph's starting point to the previous discussion while introducing the next step in the argument."]}]$json$::jsonb, $json$[{"id":"cefr-c1-writing-02-q1","prompt":"Which sentence best applies Cohesive Topic Chains across a Section?","options":["These access limits explain why the next section compares low-cost alternatives.","These access limits are mentioned. The next section begins with an unrelated example."],"correctIndex":0,"explanation":"Link each paragraph's starting point to the previous discussion while introducing the next step in the argument."},{"id":"cefr-c1-writing-02-q2","prompt":"Which statement describes the focus of Cohesive Topic Chains across a Section?","options":["Link each paragraph's starting point to the previous discussion while introducing the next step in the argument.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Link each paragraph's starting point to the previous discussion while introducing the next step in the argument."},{"id":"cefr-c1-writing-02-q3","prompt":"The sentence “These access limits are mentioned. The next section begins with an unrelated example.” needs a correction. Which option is best?","options":["These access limits are mentioned. The next section begins with an unrelated example.","These access limits explain why the next section compares low-cost alternatives."],"correctIndex":1,"explanation":"Link each paragraph's starting point to the previous discussion while introducing the next step in the argument."},{"id":"cefr-c1-writing-02-q4","prompt":"Which example follows the lesson guidance?","options":["These access limits explain why the next section compares low-cost alternatives.","These access limits are mentioned. The next section begins with an unrelated example."],"correctIndex":0,"explanation":"Link each paragraph's starting point to the previous discussion while introducing the next step in the argument."},{"id":"cefr-c1-writing-02-q5","prompt":"What should you check when using Cohesive Topic Chains across a Section?","options":["Link each paragraph's starting point to the previous discussion while introducing the next step in the argument.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Link each paragraph's starting point to the previous discussion while introducing the next step in the argument."}]$json$::jsonb
),
(
  'cefr-c1-writing-03', 114, 'writing', 'Emphasis through Information Structure',
  'Place familiar information before new information when that order helps readers follow a complex sentence.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'writing']::text[],
  $json$[{"heading":"Emphasis through Information Structure","body":"Place familiar information before new information when that order helps readers follow a complex sentence.","tag":"C1 writing","examples":[{"correct":"The course offers weekly feedback, a feature that first-year students requested.","incorrect":"A feature that first-year students requested, the course offers weekly feedback it.","note":"Place familiar information before new information when that order helps readers follow a complex sentence."}],"keyPoints":["Place familiar information before new information when that order helps readers follow a complex sentence."]}]$json$::jsonb, $json$[{"id":"cefr-c1-writing-03-q1","prompt":"Which sentence best applies Emphasis through Information Structure?","options":["The course offers weekly feedback, a feature that first-year students requested.","A feature that first-year students requested, the course offers weekly feedback it."],"correctIndex":0,"explanation":"Place familiar information before new information when that order helps readers follow a complex sentence."},{"id":"cefr-c1-writing-03-q2","prompt":"Which statement describes the focus of Emphasis through Information Structure?","options":["Place familiar information before new information when that order helps readers follow a complex sentence.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Place familiar information before new information when that order helps readers follow a complex sentence."},{"id":"cefr-c1-writing-03-q3","prompt":"The sentence “A feature that first-year students requested, the course offers weekly feedback it.” needs a correction. Which option is best?","options":["A feature that first-year students requested, the course offers weekly feedback it.","The course offers weekly feedback, a feature that first-year students requested."],"correctIndex":1,"explanation":"Place familiar information before new information when that order helps readers follow a complex sentence."},{"id":"cefr-c1-writing-03-q4","prompt":"Which example follows the lesson guidance?","options":["The course offers weekly feedback, a feature that first-year students requested.","A feature that first-year students requested, the course offers weekly feedback it."],"correctIndex":0,"explanation":"Place familiar information before new information when that order helps readers follow a complex sentence."},{"id":"cefr-c1-writing-03-q5","prompt":"What should you check when using Emphasis through Information Structure?","options":["Place familiar information before new information when that order helps readers follow a complex sentence.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Place familiar information before new information when that order helps readers follow a complex sentence."}]$json$::jsonb
),
(
  'cefr-c1-writing-04', 115, 'writing', 'Editing Nominalizations for Directness',
  'Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer.', 'Advanced', 2, 'C1',
  10, ARRAY['C1', 'writing']::text[],
  $json$[{"heading":"Editing Nominalizations for Directness","body":"Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer.","tag":"C1 writing","examples":[{"correct":"The committee evaluated the proposal in March.","incorrect":"The evaluation of the proposal was conducted by the committee in March.","note":"Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer."}],"keyPoints":["Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer."]}]$json$::jsonb, $json$[{"id":"cefr-c1-writing-04-q1","prompt":"Which sentence best applies Editing Nominalizations for Directness?","options":["The committee evaluated the proposal in March.","The evaluation of the proposal was conducted by the committee in March."],"correctIndex":0,"explanation":"Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer."},{"id":"cefr-c1-writing-04-q2","prompt":"Which statement describes the focus of Editing Nominalizations for Directness?","options":["Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer."},{"id":"cefr-c1-writing-04-q3","prompt":"The sentence “The evaluation of the proposal was conducted by the committee in March.” needs a correction. Which option is best?","options":["The evaluation of the proposal was conducted by the committee in March.","The committee evaluated the proposal in March."],"correctIndex":1,"explanation":"Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer."},{"id":"cefr-c1-writing-04-q4","prompt":"Which example follows the lesson guidance?","options":["The committee evaluated the proposal in March.","The evaluation of the proposal was conducted by the committee in March."],"correctIndex":0,"explanation":"Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer."},{"id":"cefr-c1-writing-04-q5","prompt":"What should you check when using Editing Nominalizations for Directness?","options":["Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Replace unnecessary noun-heavy phrases with precise verbs when doing so makes the actor and action clearer."}]$json$::jsonb
),
(
  'cefr-c2-writing-01', 116, 'writing', 'Rhetorical Nuance and Strategic Qualification',
  'Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer''s position.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'writing']::text[],
  $json$[{"heading":"Rhetorical Nuance and Strategic Qualification","body":"Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer's position.","tag":"C2 writing","examples":[{"correct":"The evidence supports a local improvement, though its wider effect remains uncertain.","incorrect":"The evidence proves a universal improvement, though its wider effect remains uncertain.","note":"Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer's position."}],"keyPoints":["Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer's position."]}]$json$::jsonb, $json$[{"id":"cefr-c2-writing-01-q1","prompt":"Which sentence best applies Rhetorical Nuance and Strategic Qualification?","options":["The evidence supports a local improvement, though its wider effect remains uncertain.","The evidence proves a universal improvement, though its wider effect remains uncertain."],"correctIndex":0,"explanation":"Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer's position."},{"id":"cefr-c2-writing-01-q2","prompt":"Which statement describes the focus of Rhetorical Nuance and Strategic Qualification?","options":["Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer's position.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer's position."},{"id":"cefr-c2-writing-01-q3","prompt":"The sentence “The evidence proves a universal improvement, though its wider effect remains uncertain.” needs a correction. Which option is best?","options":["The evidence proves a universal improvement, though its wider effect remains uncertain.","The evidence supports a local improvement, though its wider effect remains uncertain."],"correctIndex":1,"explanation":"Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer's position."},{"id":"cefr-c2-writing-01-q4","prompt":"Which example follows the lesson guidance?","options":["The evidence supports a local improvement, though its wider effect remains uncertain.","The evidence proves a universal improvement, though its wider effect remains uncertain."],"correctIndex":0,"explanation":"Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer's position."},{"id":"cefr-c2-writing-01-q5","prompt":"What should you check when using Rhetorical Nuance and Strategic Qualification?","options":["Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer's position.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Adjust the strength and placement of a qualification so it refines the claim without obscuring the writer's position."}]$json$::jsonb
),
(
  'cefr-c2-writing-02', 117, 'writing', 'Compressing Sentences without Losing Logic',
  'Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'writing']::text[],
  $json$[{"heading":"Compressing Sentences without Losing Logic","body":"Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim.","tag":"C2 writing","examples":[{"correct":"Because the sample was small, the team treated the result as preliminary.","incorrect":"The sample was small. The team treated the result as preliminary because of the small sample size.","note":"Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim."}],"keyPoints":["Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim."]}]$json$::jsonb, $json$[{"id":"cefr-c2-writing-02-q1","prompt":"Which sentence best applies Compressing Sentences without Losing Logic?","options":["Because the sample was small, the team treated the result as preliminary.","The sample was small. The team treated the result as preliminary because of the small sample size."],"correctIndex":0,"explanation":"Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim."},{"id":"cefr-c2-writing-02-q2","prompt":"Which statement describes the focus of Compressing Sentences without Losing Logic?","options":["Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim."},{"id":"cefr-c2-writing-02-q3","prompt":"The sentence “The sample was small. The team treated the result as preliminary because of the small sample size.” needs a correction. Which option is best?","options":["The sample was small. The team treated the result as preliminary because of the small sample size.","Because the sample was small, the team treated the result as preliminary."],"correctIndex":1,"explanation":"Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim."},{"id":"cefr-c2-writing-02-q4","prompt":"Which example follows the lesson guidance?","options":["Because the sample was small, the team treated the result as preliminary.","The sample was small. The team treated the result as preliminary because of the small sample size."],"correctIndex":0,"explanation":"Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim."},{"id":"cefr-c2-writing-02-q5","prompt":"What should you check when using Compressing Sentences without Losing Logic?","options":["Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Remove repeated wording while retaining the relationships, conditions, and qualifications readers need to interpret the claim."}]$json$::jsonb
),
(
  'cefr-c2-writing-03', 118, 'writing', 'Counterarguments and Proportional Responses',
  'Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'writing']::text[],
  $json$[{"heading":"Counterarguments and Proportional Responses","body":"Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point.","tag":"C2 writing","examples":[{"correct":"Critics note the cost; this concern is valid, but a phased rollout reduces the initial expense.","incorrect":"Critics note the cost, so they clearly oppose all educational support.","note":"Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point."}],"keyPoints":["Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point."]}]$json$::jsonb, $json$[{"id":"cefr-c2-writing-03-q1","prompt":"Which sentence best applies Counterarguments and Proportional Responses?","options":["Critics note the cost; this concern is valid, but a phased rollout reduces the initial expense.","Critics note the cost, so they clearly oppose all educational support."],"correctIndex":0,"explanation":"Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point."},{"id":"cefr-c2-writing-03-q2","prompt":"Which statement describes the focus of Counterarguments and Proportional Responses?","options":["Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point."},{"id":"cefr-c2-writing-03-q3","prompt":"The sentence “Critics note the cost, so they clearly oppose all educational support.” needs a correction. Which option is best?","options":["Critics note the cost, so they clearly oppose all educational support.","Critics note the cost; this concern is valid, but a phased rollout reduces the initial expense."],"correctIndex":1,"explanation":"Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point."},{"id":"cefr-c2-writing-03-q4","prompt":"Which example follows the lesson guidance?","options":["Critics note the cost; this concern is valid, but a phased rollout reduces the initial expense.","Critics note the cost, so they clearly oppose all educational support."],"correctIndex":0,"explanation":"Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point."},{"id":"cefr-c2-writing-03-q5","prompt":"What should you check when using Counterarguments and Proportional Responses?","options":["Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Present a counterargument in a form its supporters would recognize, then respond to its strongest relevant point."}]$json$::jsonb
),
(
  'cefr-c2-writing-04', 119, 'writing', 'Adapting Register for Audience and Genre',
  'Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'writing']::text[],
  $json$[{"heading":"Adapting Register for Audience and Genre","body":"Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence.","tag":"C2 writing","examples":[{"correct":"The report recommends a phased rollout to reduce disruption during implementation.","incorrect":"The report says to roll the thing out slowly so nobody freaks out.","note":"Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence."}],"keyPoints":["Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence."]}]$json$::jsonb, $json$[{"id":"cefr-c2-writing-04-q1","prompt":"Which sentence best applies Adapting Register for Audience and Genre?","options":["The report recommends a phased rollout to reduce disruption during implementation.","The report says to roll the thing out slowly so nobody freaks out."],"correctIndex":0,"explanation":"Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence."},{"id":"cefr-c2-writing-04-q2","prompt":"Which statement describes the focus of Adapting Register for Audience and Genre?","options":["Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence."},{"id":"cefr-c2-writing-04-q3","prompt":"The sentence “The report says to roll the thing out slowly so nobody freaks out.” needs a correction. Which option is best?","options":["The report says to roll the thing out slowly so nobody freaks out.","The report recommends a phased rollout to reduce disruption during implementation."],"correctIndex":1,"explanation":"Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence."},{"id":"cefr-c2-writing-04-q4","prompt":"Which example follows the lesson guidance?","options":["The report recommends a phased rollout to reduce disruption during implementation.","The report says to roll the thing out slowly so nobody freaks out."],"correctIndex":0,"explanation":"Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence."},{"id":"cefr-c2-writing-04-q5","prompt":"What should you check when using Adapting Register for Audience and Genre?","options":["Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Adapt formality, terminology, and detail to the genre and reader without changing the underlying evidence."}]$json$::jsonb
),
(
  'cefr-c2-writing-05', 120, 'writing', 'Paragraph Rhythm and Sentence Variation',
  'Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse.', 'Advanced', 2, 'C2',
  12, ARRAY['C2', 'writing']::text[],
  $json$[{"heading":"Paragraph Rhythm and Sentence Variation","body":"Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse.","tag":"C2 writing","examples":[{"correct":"The first trial was modest. Its results, however, changed the team's next question.","incorrect":"The first trial was modest, its results changed the team's next question, the team asked another question.","note":"Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse."}],"keyPoints":["Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse."]}]$json$::jsonb, $json$[{"id":"cefr-c2-writing-05-q1","prompt":"Which sentence best applies Paragraph Rhythm and Sentence Variation?","options":["The first trial was modest. Its results, however, changed the team's next question.","The first trial was modest, its results changed the team's next question, the team asked another question."],"correctIndex":0,"explanation":"Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse."},{"id":"cefr-c2-writing-05-q2","prompt":"Which statement describes the focus of Paragraph Rhythm and Sentence Variation?","options":["Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse."},{"id":"cefr-c2-writing-05-q3","prompt":"The sentence “The first trial was modest, its results changed the team's next question, the team asked another question.” needs a correction. Which option is best?","options":["The first trial was modest, its results changed the team's next question, the team asked another question.","The first trial was modest. Its results, however, changed the team's next question."],"correctIndex":1,"explanation":"Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse."},{"id":"cefr-c2-writing-05-q4","prompt":"Which example follows the lesson guidance?","options":["The first trial was modest. Its results, however, changed the team's next question.","The first trial was modest, its results changed the team's next question, the team asked another question."],"correctIndex":0,"explanation":"Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse."},{"id":"cefr-c2-writing-05-q5","prompt":"What should you check when using Paragraph Rhythm and Sentence Variation?","options":["Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse.","Readers should infer the intended order without clear connections.","Every claim is stronger when it has no limits or qualifications.","Longer sentences are always clearer than concise ones."],"correctIndex":0,"explanation":"Vary sentence structure where it clarifies emphasis and pacing, while keeping each sentence easy to parse."}]$json$::jsonb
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
