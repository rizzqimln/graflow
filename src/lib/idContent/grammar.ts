import type { IdCourseTranslation } from './types';

export const ID_GRAMMAR: Record<string, IdCourseTranslation> = {
  'beg-1': {
    title: 'Jenis Kata & Urutan Kata Dasar',
    description:
      'Kata benda, kata kerja, kata sifat, dan menyusun kalimat Subjek–Verb–Objek (SVO) yang jelas.',
    sections: {
      'The Core SVO Pattern': {
        heading: 'Pola SVO Inti',
        body: 'Sebagian besar pernyataan bahasa Inggris mengikuti urutan ketat Subjek → Kata Kerja → Objek. Menempatkan kata kerja tepat setelah subjek mencegah kebingungan.',
        notes: {
          'Rahma reads a grammar book every morning.':
            'Tempatkan subjek (Rahma) sebelum kata kerja (reads) dan objek (a grammar book) tepat sesudahnya.',
          'The students completed the assignment quickly.':
            'Hindari memisahkan subjek dan objek dari kata kerja dengan urutan yang janggal.',
        },
      },
      'Where Adjectives Go': {
        heading: 'Posisi Kata Sifat',
        body: 'Dalam bahasa Inggris, kata sifat diletakkan sebelum kata benda yang diterangkannya, tidak pernah sesudahnya seperti di banyak bahasa lain.',
        notes: {
          'She bought a blue notebook.':
            'Kata sifat (blue) menerangkan kata benda (notebook) dan berdiri tepat di depannya.',
        },
      },
    },
    quiz: {
      'beg-1-q1': {
        prompt: 'Kalimat mana yang mengikuti urutan kata SVO bahasa Inggris yang benar?',
        explanation:
          'Kalimat bahasa Inggris baku mengikuti Subjek (Fajar) + Kata Kerja (plays) + Objek (guitar).',
      },
      'beg-1-q2': {
        prompt: 'Pilih kalimat dengan posisi kata sifat yang benar.',
        explanation: 'Kata sifat deskriptif seperti "clear" muncul sebelum kata benda "plan".',
      },
      'beg-1-q3': {
        prompt: 'Dalam "The barista brewed fresh coffee", kata mana yang merupakan kata kerja?',
        explanation:
          '"Brewed" adalah kata aksi (kata kerja) yang menghubungkan subjek dengan objek.',
      },
      'beg-1-q4': {
        prompt: 'Kata mana yang merupakan kata benda dalam "A quiet library helps students focus"?',
        explanation:
          '"Library" menyebut sebuah tempat, sehingga menjadi kata benda yang berperan sebagai subjek.',
      },
      'beg-1-q5': {
        prompt: 'Pilih susunan kata yang paling rapi.',
        explanation:
          'Mulai dengan Subjek + Kata Kerja + Objek ("Maya practices English"), lalu tambahkan keterangan waktu di akhir.',
      },
    },
  },
  'beg-2': {
    title: 'Kata Kerja "To Be" & Pronomina',
    description:
      'Menguasai am / is / are, pronomina subjek vs. objek, dan bentuk kepemilikan.',
    sections: {
      'Matching Subject & "To Be"': {
        heading: 'Mencocokkan Subjek & "To Be"',
        body: 'Gunakan "am" dengan I, "is" dengan subjek orang ketiga tunggal (he, she, it), dan "are" dengan you, we, dan they.',
        notes: {
          'They are ready for the quiz.': 'Subjek jamak "they" selalu berpasangan dengan "are".',
          'My laptop is on the desk.': 'Kata benda tunggal "laptop" berpasangan dengan "is".',
        },
      },
      'Subject vs. Object Pronouns': {
        heading: 'Pronomina Subjek vs. Objek',
        body: 'Pronomina subjek (I, he, she, we, they) melakukan aksi; pronomina objek (me, him, her, us, them) menerima aksi.',
        notes: {
          'The lecturer called him after class.':
            'Setelah kata kerja atau preposisi, gunakan bentuk objek "him".',
        },
      },
    },
    quiz: {
      'beg-2-q1': {
        prompt: 'Pilih bentuk yang benar: "My classmates ___ very supportive."',
        explanation: '"My classmates" berbentuk jamak, jadi memakai "are".',
      },
      'beg-2-q2': {
        prompt: 'Isi bagian kosong: "Please send the notes to ___."',
        explanation: 'Setelah preposisi "to", gunakan pronomina objek "me".',
      },
      'beg-2-q3': {
        prompt: 'Kalimat mana yang memakai kata sifat kepemilikan dengan benar?',
        explanation:
          '"Her" diletakkan tepat sebelum kata benda ("presentation") untuk menunjukkan kepemilikan.',
      },
      'beg-2-q4': {
        prompt: 'Pilih kalimat yang benar.',
        explanation: 'Pronomina subjek "I" selalu berpasangan dengan "am".',
      },
      'beg-2-q5': {
        prompt: 'Isi bagian kosong: "___ is the fastest route to campus."',
        explanation: 'Posisi subjek membutuhkan pronomina subjek "It".',
      },
    },
  },
  'beg-3': {
    title: 'Present Simple vs. Present Continuous',
    description: 'Membahas kebiasaan harian vs. aksi yang sedang berlangsung sekarang.',
    sections: {
      'Habits vs. Right Now': {
        heading: 'Kebiasaan vs. Saat Ini',
        body: 'Gunakan Present Simple untuk kebiasaan, rutinitas, dan fakta umum. Gunakan Present Continuous (am/is/are + -ing) untuk aksi yang terjadi tepat saat ini.',
        notes: {
          'I study grammar every evening.':
            'Kata waktu seperti "every evening" menandai rutinitas berulang (Present Simple).',
          'Look! She is reviewing her quiz results right now.':
            'Aksi yang sedang berlangsung sekarang membutuhkan "is + kata kerja-ing".',
        },
      },
    },
    quiz: {
      'beg-3-q1': {
        prompt: 'Water ___ at 100 degrees Celsius.',
        explanation: 'Fakta ilmiah memakai Present Simple; subjek tunggal "water" menambahkan -s.',
      },
      'beg-3-q2': {
        prompt: 'Please be quiet. The baby ___ in the next room.',
        explanation: 'Aksinya terjadi sekarang, jadi gunakan Present Continuous.',
      },
      'beg-3-q3': {
        prompt: 'My brother usually ___ coffee before work.',
        explanation: '"Usually" menandai kebiasaan, jadi Present Simple ("drinks") yang benar.',
      },
      'beg-3-q4': {
        prompt: 'Kalimat mana yang menggambarkan aksi sementara saat ini?',
        explanation: 'Present Continuous menyatakan situasi sementara seperti "this week".',
      },
      'beg-3-q5': {
        prompt: 'Isi bagian kosong: "She ___ like spicy food."',
        explanation:
          'Kalimat negatif orang ketiga tunggal dalam Present Simple memakai "doesn’t + kata kerja dasar".',
      },
    },
  },
  'beg-4': {
    title: 'Past Simple (Kata Kerja Beraturan & Tidak Beraturan)',
    description:
      'Menjelaskan peristiwa lampau yang sudah selesai tanpa tertukar bentuk kata kerjanya.',
    sections: {
      'One Completed Past Action': {
        heading: 'Satu Aksi Lampau yang Selesai',
        body: 'Kata kerja beraturan menambahkan -ed, sedangkan kata kerja tidak beraturan berubah bentuk (go → went, write → wrote). Setelah "did" atau "didn’t", selalu kembali ke bentuk dasar kata kerja.',
        notes: {
          'I didn’t finish the essay last night.':
            'Kata bantu "didn’t" sudah membawa makna lampau, jadi biarkan "finish" dalam bentuk dasar.',
          'They went to the library yesterday.': '"Go" tidak beraturan; bentuk Past Simple-nya adalah "went".',
        },
      },
    },
    quiz: {
      'beg-4-q1': {
        prompt: 'Pilih kalimat yang benar.',
        explanation: 'Dengan "did" dalam pertanyaan, gunakan kata kerja dasar "see".',
      },
      'beg-4-q2': {
        prompt: 'Yesterday, Andi ___ a great article on writing.',
        explanation: '"Read" tidak beraturan. Ejaannya sama dalam bentuk lampau (dibaca "red").',
      },
      'beg-4-q3': {
        prompt: 'We ___ our slides two hours before class.',
        explanation: 'Kata kerja beraturan "prepare" mendapat -ed untuk aksi lampau yang selesai.',
      },
      'beg-4-q4': {
        prompt: 'She ___ go to the meetup because she was tired.',
        explanation: 'Bentuk negatif Past Simple sebelum kata kerja aksi memakai "didn’t".',
      },
      'beg-4-q5': {
        prompt: 'Apa bentuk Past Simple dari "write"?',
        explanation: '"Write" → "wrote" (Past Simple) → "written" (past participle).',
      },
    },
  },
  'beg-5': {
    title: 'Artikel & Preposisi Inti',
    description: 'Mengetahui kapan memakai a, an, the dan in, on, at untuk waktu dan tempat.',
    sections: {
      'A / An vs. The': {
        heading: 'A / An vs. The',
        body: 'Gunakan "a" sebelum bunyi konsonan dan "an" sebelum bunyi vokal saat menyebut sesuatu untuk pertama kali. Gunakan "the" saat pembicara dan pendengar sama-sama tahu benda spesifik yang dimaksud.',
        notes: {
          'It takes an hour to finish this draft.':
            'Huruf "h" dalam "hour" tidak dibaca, jadi dimulai dengan bunyi vokal ("an hour").',
          'The class starts at 8:00 AM on Monday in March.':
            'AT = jam tepat, ON = hari/tanggal, IN = bulan/tahun.',
        },
      },
    },
    quiz: {
      'beg-5-q1': {
        prompt: 'Pilih artikel yang tepat: "She is ___ university student."',
        explanation: '"University" dimulai dengan bunyi konsonan /y/, jadi pakai "a".',
      },
      'beg-5-q2': {
        prompt: 'The exam is ___ Friday morning.',
        explanation: 'Hari dan bagian hari tertentu memakai preposisi "on".',
      },
      'beg-5-q3': {
        prompt: 'Our study session begins ___ 7:30 PM.',
        explanation: 'Jam tertentu selalu memakai "at".',
      },
      'beg-5-q4': {
        prompt: 'He was born ___ 2005.',
        explanation: 'Tahun dan bulan memakai "in".',
      },
      'beg-5-q5': {
        prompt: 'I saw a cat outside. ___ cat looked hungry.',
        explanation:
          'Setelah kata benda diperkenalkan, ganti ke "the" karena sekarang sudah spesifik.',
      },
    },
  },
  'int-1': {
    title: 'Present Perfect vs. Past Simple',
    description:
      'Memperbaiki kesalahan "terdengar benar" yang paling umum ("I have seen" vs. "I saw").',
    sections: {
      'Finished Time vs. Open Time': {
        heading: 'Waktu Selesai vs. Waktu Terbuka',
        body: 'Gunakan Past Simple setiap kali waktu yang selesai disebutkan (yesterday, in 2022, last week). Gunakan Present Perfect (have/has + past participle) untuk pengalaman atau hasil yang terkait dengan sekarang tanpa waktu selesai yang spesifik.',
        notes: {
          'I saw that film last night.':
            '"Last night" adalah waktu yang sudah selesai, jadi Present Perfect salah di sini.',
          'She has completed four modules so far.':
            '"So far" menghubungkan usaha lampau sampai saat ini.',
        },
      },
    },
    quiz: {
      'int-1-q1': {
        prompt: 'Pilih kalimat yang benar secara tata bahasa.',
        explanation:
          '"Two years ago" adalah waktu lampau yang selesai, sehingga membutuhkan Past Simple.',
      },
      'int-1-q2': {
        prompt: 'We ___ each other since freshman year.',
        explanation: '"Since" + titik awal membutuhkan Present Perfect ("have known").',
      },
      'int-1-q3': {
        prompt: '___ you ever tried writing an academic abstract?',
        explanation:
          'Pertanyaan pengalaman hidup dengan "ever" memakai "Have + subjek + past participle".',
      },
      'int-1-q4': {
        prompt: 'They ___ the project yet.',
        explanation: '"Yet" dalam kalimat negatif berpasangan dengan Present Perfect.',
      },
      'int-1-q5': {
        prompt: 'When ___ you submit your application?',
        explanation:
          'Pertanyaan yang menanyakan waktu lampau spesifik ("When") memakai Past Simple ("did").',
      },
    },
  },
  'int-2': {
    title: 'Kesesuaian Subjek–Kata Kerja',
    description:
      'Menangani subjek yang rumit, kata benda kolektif, dan frasa deskriptif yang panjang.',
    sections: {
      'Ignore Intervening Phrases': {
        heading: 'Abaikan Frasa Penyela',
        body: 'Kata kerja harus sesuai dengan subjek inti, bukan kata benda jamak yang terselip dalam frasa preposisi di antara subjek dan kata kerja.',
        notes: {
          'The list of grammar rules is easy to scan.':
            'Subjek intinya adalah "list" (tunggal), bukan "rules".',
          'Everyone in the seminar wants clear feedback.':
            'Pronomina tak tentu seperti everyone, each, dan nobody selalu tunggal.',
        },
      },
    },
    quiz: {
      'int-2-q1': {
        prompt: 'Each of the lessons ___ a short recall quiz.',
        explanation: '"Each" tunggal, jadi kata kerjanya harus "includes".',
      },
      'int-2-q2': {
        prompt: 'The results of the placement check ___ ready.',
        explanation: 'Subjek intinya adalah "results" (jamak), jadi gunakan "are".',
      },
      'int-2-q3': {
        prompt: 'Neither the teacher nor the students ___ late.',
        explanation:
          'Dengan "neither...nor", kata kerja mengikuti subjek terdekat ("students").',
      },
      'int-2-q4': {
        prompt: 'Ten minutes ___ enough time to complete this module.',
        explanation:
          'Jumlah waktu yang dianggap satu kesatuan memakai kata kerja tunggal ("is").',
      },
      'int-2-q5': {
        prompt: 'The quality of these examples ___ improved greatly.',
        explanation:
          'Subjek tunggal "quality" membutuhkan "has", mengabaikan "examples" yang jamak.',
      },
    },
  },
  'int-3': {
    title: 'Modal untuk Keharusan, Saran & Kemungkinan',
    description: 'Memahami nuansa must, have to, should, might, dan could.',
    sections: {
      'Modals Take the Base Verb': {
        heading: 'Modal Diikuti Kata Kerja Dasar',
        body: 'Kata kerja modal (must, should, might, could) tidak pernah menambahkan -s atau "to" sebelum kata kerja berikutnya. Gunakan "must not" untuk larangan, dan "don’t have to" saat sesuatu hanya bersifat opsional.',
        notes: {
          'You should review your notes before the quiz.':
            'Jangan menaruh "to" tepat setelah "should", "must", atau "might".',
          'You don’t have to retake the quiz if you scored 100%.':
            '"Don’t have to" berarti opsional; "must not" berarti dilarang.',
        },
      },
    },
    quiz: {
      'int-3-q1': {
        prompt: 'Attendance is optional today, so you ___ join.',
        explanation: 'Gunakan "don’t have to" saat tidak ada kewajiban.',
      },
      'int-3-q2': {
        prompt: 'Kalimat mana yang benar secara tata bahasa?',
        explanation:
          'Setelah kata kerja modal seperti "might", selalu gunakan kata kerja dasar ("come").',
      },
      'int-3-q3': {
        prompt: 'Untuk menyatakan rekomendasi kuat, modal mana yang paling tepat?',
        explanation: '"Should" adalah modal standar untuk memberi saran atau rekomendasi.',
      },
      'int-3-q4': {
        prompt: 'You ___ share your password with anyone.',
        explanation: '"Must not" menyatakan larangan keras.',
      },
      'int-3-q5': {
        prompt: 'She looks exhausted; she ___ have studied all night.',
        explanation:
          '"Must have + past participle" menyatakan kesimpulan logis tentang masa lampau.',
      },
    },
  },
  'int-4': {
    title: 'Conditional (Zero, First & Second)',
    description:
      'Menyusun klausa if yang tepat untuk fakta, rencana masa depan, dan pengandaian.',
    sections: {
      'Three Everyday Conditionals': {
        heading: 'Tiga Conditional Sehari-hari',
        body: 'Zero (If + present, present) menyatakan fakta. First (If + present, will + verb) memprediksi masa depan yang mungkin terjadi. Second (If + past, would + verb) membayangkan situasi yang tidak mungkin atau hipotetis.',
        notes: {
          'If you practice daily, your score will improve.':
            'Jangan menaruh "will" di dalam klausa if pada First Conditional.',
          'If I had more time, I would learn a third language.':
            'Cocokkan kala: Past Simple di klausa if berpasangan dengan "would" di klausa hasil.',
        },
      },
    },
    quiz: {
      'int-4-q1': {
        prompt: 'If it rains tomorrow, we ___ the meeting indoors.',
        explanation:
          'First Conditional (kemungkinan nyata di masa depan): If + Present, will + kata kerja dasar.',
      },
      'int-4-q2': {
        prompt: 'If I ___ fluent in English, I would apply abroad.',
        explanation: 'Dalam Second Conditional formal, gunakan "were" untuk keadaan hipotetis.',
      },
      'int-4-q3': {
        prompt: 'Zero Conditional: If you heat ice, it ___.',
        explanation: 'Kebenaran umum memakai Present Simple di kedua klausa.',
      },
      'int-4-q4': {
        prompt: 'Pilih kalimat dengan klausa if yang benar.',
        explanation: 'First Conditional memadukan Present Simple ("studies") dengan "will pass".',
      },
      'int-4-q5': {
        prompt: 'What would you do if you ___ a typo in your final paper?',
        explanation:
          'Dengan "would" di klausa utama, klausa if memakai Past Simple ("found").',
      },
    },
  },
  'int-5': {
    title: 'Kalimat Aktif vs. Pasif',
    description:
      'Mengetahui kapan menekankan aksi daripada pelakunya (penting untuk tulisan akademik).',
    sections: {
      'Forming the Passive Clearly': {
        heading: 'Membentuk Kalimat Pasif dengan Jelas',
        body: 'Bentuk pasif dibuat dengan "be + past participle". Gunakan kalimat pasif saat aksi atau hasil lebih penting daripada siapa pelakunya, umum di laporan dan metode penelitian.',
        notes: {
          'The data was collected over three weeks.':
            'Selalu gunakan past participle ("collected"), bukan kata kerja dasar setelah "was".',
          'The team published the report on Monday.':
            'Saat menyebut pelaku dalam kalimat pasif, sertakan "by" ("by the team"), atau tetap aktif agar jelas.',
        },
      },
    },
    quiz: {
      'int-5-q1': {
        prompt: 'Kalimat mana yang memakai bentuk pasif?',
        explanation: '"Was analyzed" mengikuti struktur pasif be + past participle.',
      },
      'int-5-q2': {
        prompt: 'The final scores ___ automatically after submission.',
        explanation:
          'Subjek jamak "scores" menerima aksi, jadi gunakan "are calculated".',
      },
      'int-5-q3': {
        prompt: 'Kapan kalimat pasif paling membantu?',
        explanation:
          'Tulisan akademik dan teknis memakai kalimat pasif untuk menyoroti hasil atau proses.',
      },
      'int-5-q4': {
        prompt: 'Perbaiki kalimat ini: "The essay was ___ by my advisor."',
        explanation: 'Kalimat pasif membutuhkan past participle ("reviewed").',
      },
      'int-5-q5': {
        prompt: 'Versi aktif mana yang paling rapi untuk "A mistake was made by us"?',
        explanation:
          'Kalimat aktif langsung ("We made a mistake.") lebih singkat dan jelas.',
      },
    },
  },
  'adv-1': {
    title: 'Klausa Relatif & Penggabungan Kalimat',
    description:
      'Memakai who, which, that, dan whose untuk menulis kalimat kompleks yang lebih halus.',
    sections: {
      'Defining vs. Non-Defining Clauses': {
        heading: 'Klausa Penentu vs. Non-Penentu',
        body: 'Klausa relatif penentu penting untuk mengidentifikasi kata benda (tanpa koma; "that" boleh). Klausa non-penentu menambah informasi tambahan (dibatasi koma; jangan pernah memakai "that").',
        notes: {
          'Graflow, which is free for students, focuses on grammar.':
            'Jangan memakai "that" di dalam klausa non-penentu yang dipisahkan koma; gunakan "which".',
          'The student whose laptop broke finished on her phone.':
            'Tunjukkan kepemilikan di dalam klausa relatif dengan "whose".',
        },
      },
    },
    quiz: {
      'adv-1-q1': {
        prompt: 'My mentor, ___ lives in Singapore, reviewed my resume.',
        explanation:
          'Klausa non-penentu yang merujuk orang membutuhkan "who" (jangan "that").',
      },
      'adv-1-q2': {
        prompt: 'That is the author ___ book helped me pass TOEFL.',
        explanation: '"Whose" menghubungkan penulis dengan kepemilikan buku.',
      },
      'adv-1-q3': {
        prompt: 'Kalimat mana yang memberi tanda baca klausa non-penentu dengan benar?',
        explanation:
          'Gunakan koma berpasangan di sekitar klausa "which" yang bukan inti.',
      },
      'adv-1-q4': {
        prompt: 'The tool ___ I use every day is fast and clean.',
        explanation:
          'Klausa penentu yang merujuk benda menerima "that" atau "which" tanpa koma.',
      },
      'adv-1-q5': {
        prompt: 'Pronomina relatif mana yang khusus merujuk benda atau gagasan?',
        explanation: '"Which" merujuk khusus pada objek, konsep, atau seluruh klausa.',
      },
    },
  },
  'adv-2': {
    title: 'Third & Mixed Conditional',
    description: 'Menyatakan penyesalan masa lalu dan hubungan sebab-akibat yang kompleks.',
    sections: {
      'Imagining a Different Past': {
        heading: 'Membayangkan Masa Lalu yang Berbeda',
        body: 'Third Conditional (If + had + past participle, would have + past participle) merenungkan peristiwa lampau yang tidak bisa diubah. Mixed Conditional menghubungkan kondisi lampau dengan hasil saat ini.',
        notes: {
          'If I had reviewed modals, I would have scored higher.':
            'Gunakan "had + past participle" di dalam klausa if, jangan "would have".',
          'If she had taken the placement quiz, she would be in B2 now.':
            'Karena "now" merujuk saat ini, klausa hasil berubah menjadi "would be".',
        },
      },
    },
    quiz: {
      'adv-2-q1': {
        prompt: 'If they ___ earlier, they wouldn’t have missed the bus.',
        explanation: 'Third Conditional membutuhkan Past Perfect ("had left") di klausa if.',
      },
      'adv-2-q2': {
        prompt: 'Mixed Conditional: If I had slept enough, I ___ so tired right now.',
        explanation:
          'Sebab lampau dengan hasil sekarang ("right now") memakai "wouldn’t + kata kerja dasar".',
      },
      'adv-2-q3': {
        prompt: 'Pilih kalimat yang tepat secara tata bahasa.',
        explanation: 'Jangan pernah menaruh "would have" di dalam klausa if.',
      },
      'adv-2-q4': {
        prompt: 'She ___ the scholarship if she had submitted on time.',
        explanation:
          'Pengandaian lampau murni memadukan "had submitted" dengan "would have won".',
      },
      'adv-2-q5': {
        prompt: 'Frasa mana yang menandai klausa hasil Mixed Conditional?',
        explanation:
          'Penanda waktu sekarang seperti "at this moment" menghubungkan sebab lampau dengan hasil saat ini.',
      },
    },
  },
  'adv-3': {
    title: 'Struktur Paralel & Modifier',
    description:
      'Menghilangkan dangling modifier dan menjaga tulisan formal tetap ringkas dan seimbang.',
    sections: {
      'Keep Lists Grammatically Balanced': {
        heading: 'Jaga Daftar Tetap Seimbang Secara Gramatikal',
        body: 'Butir dalam daftar atau perbandingan harus memiliki bentuk gramatikal yang sama: semua gerund (-ing), semua infinitif, atau semua kata benda.',
        notes: {
          'She enjoys reading essays, solving quizzes, and tracking progress.':
            'Setiap butir dalam rangkaian harus memakai bentuk gerund -ing.',
          'After finishing the quiz, Fajar saw his updated CEFR score.':
            'Subjek tepat setelah frasa partisip di awal kalimat harus orang yang melakukan aksi (Fajar).',
        },
      },
    },
    quiz: {
      'adv-3-q1': {
        prompt: 'Pilih kalimat dengan struktur pararel yang tepat.',
        explanation:
          'Ketiga kata kerja memakai bentuk infinitif pararel: (to) simplify, build, dan track.',
      },
      'adv-3-q2': {
        prompt: 'Kalimat mana yang memperbaiki dangling modifier?',
        explanation:
          '"Rahma" adalah orang yang berjalan ke kampus, jadi dia harus mengikuti frasa pembuka.',
      },
      'adv-3-q3': {
        prompt: 'Lengkapi perbandingan pararel: "It is easier to read examples than ___ long rules."',
        explanation:
          'Pasangkan "to read" dengan "to memorize" agar kedua bagian seimbang.',
      },
      'adv-3-q4': {
        prompt: 'Not only ___ clear, but the UI also loads quickly.',
        explanation:
          'Mengawali klausa dengan "Not only" memicu pembalikan subjek-kata kerja ("is the layout").',
      },
      'adv-3-q5': {
        prompt: 'Pilih kalimat yang paling ringkas dan seimbang.',
        explanation:
          'Tiga kata sifat pararel ("concise, accurate, and easy to read") menciptakan ritme dan kejelasan.',
      },
    },
  },
};
