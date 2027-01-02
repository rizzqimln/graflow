import type { IdCourseTranslation } from './types';

export const ID_SKILLS: Record<string, IdCourseTranslation> = {
  'read-1': {
    title: 'Membaca untuk Ide Utama',
    description:
      'Temukan kalimat topik, ide utama, dan detail pendukung dalam teks pendek.',
    sections: {
      'Find the Topic Sentence': {
        heading: 'Temukan Kalimat Topik',
        body: 'Paragraf yang kuat biasanya menyatakan ide utamanya di awal. Kalimat topik memberi tahu pembaca tentang isi seluruh paragraf. Kalimat pendukung kemudian menjelaskan atau membuktikannya.',
        keyPoints: [
          'Lihat kalimat pertama untuk menemukan ide utama.',
          'Tanyakan: paragraf ini membahas apa secara keseluruhan?',
          'Kalimat pendukung memberi contoh, alasan, atau fakta.',
        ],
      },
      'Separate Main Ideas from Details': {
        heading: 'Pisahkan Ide Utama dari Detail',
        body: 'Sebuah detail hanya sebagian dari gambaran besar. Ide utama mencakup setiap detail dalam paragraf. Jika satu detail tidak mendukung kalimat yang Anda pilih, carilah gagasan yang lebih luas.',
        keyPoints: [
          'Detail menjawab siapa, apa, kapan, atau di mana.',
          'Ide utama adalah pernyataan umum.',
          'Coret detail yang terlalu sempit atau keluar topik.',
        ],
      },
    },
    quiz: {
      'read-1-q1': {
        prompt: 'Apa ide utama dari teks pertama?',
        explanation:
          'Setiap detail dalam teks mendukung gagasan bahwa sesi belajar singkat menciptakan kemajuan yang stabil.',
      },
      'read-1-q2': {
        prompt: 'Kalimat mana yang merupakan detail pendukung dalam teks kedua?',
        explanation:
          'Meja yang tenang adalah satu detail spesifik yang mendukung ide utama tentang perpustakaan sebagai tempat belajar.',
      },
      'read-1-q3': {
        prompt: 'Di mana kalimat topik biasanya ditemukan dalam paragraf?',
        explanation:
          'Kalimat topik umumnya membuka paragraf dan menyatakan ide utamanya.',
      },
      'read-1-q4': {
        prompt: 'Apa yang sebaiknya dilakukan pertama kali saat memindai paragraf?',
        explanation:
          'Memindai dimulai dari kalimat topik, yang langsung memberi gambaran keseluruhan.',
      },
      'read-1-q5': {
        prompt: 'Mana ide utama terbaik untuk teks kedua?',
        explanation:
          'Kalimat terakhir menyatakan gagasan umum yang mencakup semua detail pendukung.',
      },
    },
  },
  'read-2': {
    title: 'Menemukan Detail & Bukti',
    description:
      'Memindai fakta, contoh, dan bukti yang mendukung pendapat penulis.',
    sections: {
      'Scan for Specific Information': {
        heading: 'Memindai Informasi Spesifik',
        body: 'Memindai artinya menggerakkan mata dengan cepat melewati teks untuk menemukan fakta, nama, angka, atau contoh tertentu. Anda tidak membaca setiap kata. Anda mencari bentuk jawaban yang dibutuhkan.',
        keyPoints: [
          'Tentukan kata kunci dalam pertanyaan terlebih dahulu.',
          'Cari angka, nama, atau tanggal di dalam teks.',
          'Periksa kalimat di sekitar temuan untuk memastikan maknanya.',
        ],
      },
      'Use Evidence to Support a Claim': {
        heading: 'Gunakan Bukti untuk Mendukung Klaim',
        body: 'Membaca yang baik juga memeriksa apakah sebuah klaim didukung bukti. Penulis bisa menyatakan pendapat, lalu memberi studi, contoh, atau statistik sebagai bukti. Tanyakan apakah bukti itu benar-benar membuktikan klaimnya.',
        keyPoints: [
          'Temukan klaim penulis terlebih dahulu.',
          'Kenali buktinya: fakta, contoh, atau statistik.',
          'Perhatikan apa yang tidak dibuktikan oleh bukti tersebut.',
        ],
      },
    },
    quiz: {
      'read-2-q1': {
        prompt: 'Menurut teks pertama, berapa banyak materi yang lebih banyak diingat siswa setelah mengerjakan kuis singkat?',
        explanation:
          'Teks menyatakan bahwa siswa mengingat 30 persen lebih banyak materi dua minggu kemudian.',
      },
      'read-2-q2': {
        prompt: 'Jenis kuis apa yang memberi efek terkuat dalam teks pertama?',
        explanation:
          'Teks menyebut efeknya paling kuat saat siswa menjelaskan jawaban dengan kata-kata mereka sendiri.',
      },
      'read-2-q3': {
        prompt: 'Keterbatasan studi apa yang disebutkan dalam teks kedua?',
        explanation:
          'Teks mencatat studi itu mengukur interaksi tertulis, bukan partisipasi lisan.',
      },
      'read-2-q4': {
        prompt: 'Mana contoh memindai (scanning) yang terbaik?',
        explanation:
          'Memindai adalah mencari dengan cepat fakta atau kata kunci tertentu, misalnya sebuah tahun.',
      },
      'read-2-q5': {
        prompt: 'Apa yang didukung oleh bukti dalam teks kedua?',
        explanation:
          'Hasil diskusi hanya mendukung interaksi tertulis, seperti dijelaskan dalam teks.',
      },
    },
  },
  'read-3': {
    title: 'Inferensi & Tujuan Penulis',
    description:
      'Membaca maksud tersirat dan mengenali alasan penulis memilih setiap detail.',
    sections: {
      'Make Careful Inferences': {
        heading: 'Membuat Inferensi yang Hati-hati',
        body: 'Inferensi adalah kesimpulan yang Anda tarik dari petunjuk dalam teks, bukan dari tebakan. Inferensi yang kuat tetap dekat dengan bukti. Jika teks tidak mendukung suatu kesimpulan, jangan pilih kesimpulan itu.',
        keyPoints: [
          'Cari petunjuk tentang sebab dan akibat.',
          'Pilih penjelasan yang paling masuk akal, bukan yang paling seru.',
          'Eliminasi pilihan yang menambahkan fakta di luar teks.',
        ],
      },
      'Identify the Author’s Purpose': {
        heading: 'Mengenali Tujuan Penulis',
        body: 'Penulis biasanya punya tujuan utama: memberi informasi, membujuk, atau menjelaskan cara melakukan sesuatu. Struktur dan nada memberi petunjuk. Fakta yang seimbang sering menandakan memberi informasi, sedangkan pendapat kuat yang berulang menandakan ajakan membujuk.',
        keyPoints: [
          'Tanyakan apa yang ingin penulis buat pembaca pikirkan atau lakukan.',
          'Perhatikan apakah faktanya seimbang atau dipilih untuk membujuk.',
          'Kata yang bernada mengungkapkan sikap penulis.',
        ],
      },
    },
    quiz: {
      'read-3-q1': {
        prompt: 'Apa yang dapat disimpulkan dari teks pertama?',
        explanation:
          'Siswa tidak perlu lagi memesan tempat lebih awal, dan ruangan tetap penuh, yang menunjukkan akses lebih mudah.',
      },
      'read-3-q2': {
        prompt: 'Apa tujuan utama penulis dalam teks kedua?',
        explanation:
          'Seruan berulang untuk melindungi perpustakaan dan peringatan di akhir menunjukkan tujuan membujuk.',
      },
      'read-3-q3': {
        prompt: 'Detail mana dari teks pertama yang menjadi petunjuk bahwa ruang baca itu populer?',
        explanation:
          'Ruangan yang tetap penuh sampai tutup adalah bukti langsung popularitas.',
      },
      'read-3-q4': {
        prompt: 'Inferensi mana yang TIDAK didukung oleh teks kedua?',
        explanation:
          'Teks tidak menyebut perpanjangan jam hingga malam hari; fakta itu tidak ada dalam teks.',
      },
      'read-3-q5': {
        prompt: 'Apa pendekatan terbaik untuk soal inferensi bacaan?',
        explanation:
          'Inferensi yang kuat didasarkan pada petunjuk teks, bukan tebakan atau pendapat pribadi.',
      },
    },
  },
  'vocab-1': {
    title: 'Kata Akademik Sehari-hari',
    description:
      'Menggunakan kata yang sering muncul seperti improve, require, provide, avoid, dan benefit.',
    sections: {
      'High-Use Campus Words': {
        heading: 'Kata Kampus yang Sering Dipakai',
        body: 'Lima kata ini sering muncul di pelajaran, email, dan tugas. Pelajari maknanya dalam kalimat utuh, bukan sebagai satu kata terjemahan.',
        keyPoints: [
          'Improve berarti membuat sesuatu lebih baik.',
          'Require berarti membutuhkan sesuatu.',
          'Provide berarti memberi atau menyediakan sesuatu.',
          'Avoid berarti menjauhi sesuatu.',
          'Benefit berarti hasil atau keuntungan yang membantu.',
        ],
        vocabulary: {
          improve: 'membuat sesuatu lebih baik',
          require: 'membutuhkan sesuatu',
          provide: 'memberi atau menyediakan sesuatu',
          avoid: 'menjauhi sesuatu',
          benefit: 'hasil atau keuntungan yang membantu',
        },
      },
      'Use Words in Context': {
        heading: 'Gunakan Kata dalam Konteks',
        body: 'Sebuah kata bisa punya pasangan berbeda di setiap kalimat. Bacalah kata-kata di sekitar bagian kosong dan pilih kata yang cocok secara tata bahasa dan makna.',
        notes: {
          'Daily reading can improve your vocabulary.':
            'Improve berarti membuat lebih baik, cocok untuk pertumbuhan kosakata.',
          'The course requires two short essays.':
            'Require berarti membutuhkan; sebuah pelajaran membutuhkan tugas.',
        },
      },
    },
    quiz: {
      'vocab-1-q1': {
        prompt: 'Pilih kata terbaik: "Regular practice will ___ your grammar."',
        explanation:
          'Improve berarti membuat sesuatu lebih baik, cocok untuk kemajuan tata bahasa.',
      },
      'vocab-1-q2': {
        prompt: 'Apa arti "require"?',
        explanation: 'Require berarti membutuhkan sesuatu.',
      },
      'vocab-1-q3': {
        prompt: 'Pilih kata terbaik: "The library can ___ free internet access."',
        explanation: 'Provide berarti memberi atau menyediakan sesuatu.',
      },
      'vocab-1-q4': {
        prompt: 'Pilih kata terbaik: "Try to ___ too much screen time before bed."',
        explanation:
          'Avoid berarti menjauhi sesuatu, cocok untuk mengurangi waktu layar.',
      },
      'vocab-1-q5': {
        prompt: 'Apa itu "benefit"?',
        explanation: 'Benefit berarti hasil atau keuntungan yang membantu.',
      },
    },
  },
  'vocab-2': {
    title: 'Bentuk Kata & Kolokasi',
    description:
      'Memilih bentuk kata benda, kata kerja, atau kata sifat yang tepat dan pasangan kata yang alami.',
    sections: {
      'Word Families': {
        heading: 'Keluarga Kata',
        body: 'Kata bahasa Inggris sering berubah bentuk dengan menambahkan akhiran. Kata benda bisa menjadi kata kerja, dan kata sifat bisa menjadi kata keterangan. Periksa peran kata dalam kalimat sebelum memilih bentuknya.',
        vocabulary: {
          'decide (verb) / decision (noun)': 'memilih / pilihan',
          'analyze (verb) / analysis (noun)': 'mempelajari dengan cermat / kajian cermat',
          'significant (adjective) / significance (noun)': 'penting / kepentingan',
          'reliable (adjective) / rely (verb)': 'bisa dipercaya / bergantung pada',
        },
        notes: {
          'The team analyzed the results carefully.':
            'Kalimat membutuhkan kata kerja, jadi gunakan analyzed, bukan kata benda decision.',
          'Her explanation was clear and reliable.':
            'Setelah was, gunakan kata sifat seperti reliable.',
        },
      },
      'Natural Word Pairs': {
        heading: 'Pasangan Kata yang Alami',
        body: 'Beberapa kata bergabung dalam pasangan tetap atau umum. Kolokasi ini terdengar alami bagi pembaca bahasa Inggris, sedangkan terjemahan langsung bisa terdengar aneh.',
        keyPoints: [
          'make a decision, bukan do a decision',
          'conduct research, bukan make research',
          'make progress, bukan do progress',
          'take an exam, bukan give an exam (untuk siswa)',
        ],
        notes: {
          'We need to make a decision before Friday.':
            'Decision berpasangan dengan make.',
          'The students conducted research for their project.':
            'Research berpasangan dengan conduct dalam tulisan formal.',
        },
      },
    },
    quiz: {
      'vocab-2-q1': {
        prompt: 'Pilih bentuk yang benar: "The ___ of the data took two hours."',
        explanation:
          'Kalimat membutuhkan kata benda setelah "the", jadi analysis yang tepat.',
      },
      'vocab-2-q2': {
        prompt: 'Kata mana yang berpasangan alami dengan "decision"?',
        explanation: 'Dalam bahasa Inggris, Anda make a decision.',
      },
      'vocab-2-q3': {
        prompt: 'Pilih kalimat yang benar.',
        explanation: 'Conducted research adalah kolokasi formal yang alami.',
      },
      'vocab-2-q4': {
        prompt: 'Pilih bentuk yang benar: "The results were ___ better than last year."',
        explanation:
          'Kata keterangan menerangkan kata sifat perbandingan better, jadi significantly yang tepat.',
      },
      'vocab-2-q5': {
        prompt: 'Pilih kolokasi terbaik: "You should ___ progress every week."',
        explanation: 'Progress berpasangan dengan make: make progress.',
      },
    },
  },
  'vocab-3': {
    title: 'Kata Kerja Tepat & Nada Akademik',
    description:
      'Mengganti kata kerja yang kabur dengan pilihan akademik yang tepat dan mengendalikan nada.',
    sections: {
      'Choose Precise Verbs': {
        heading: 'Pilih Kata Kerja yang Tepat',
        body: 'Kata kerja kabur seperti "show" atau "say" membawa sedikit informasi dalam tulisan akademik. Kata kerja yang tepat memberi tahu pembaca persis apa yang dilakukan bukti: menunjukkan pola, menandakan tren, menilai metode, atau membangun hubungan.',
        vocabulary: {
          demonstrate: 'menunjukkan dengan jelas melalui bukti',
          indicate: 'menunjuk atau menyarankan',
          evaluate: 'menilai kualitas atau nilai sesuatu',
          establish: 'membuktikan atau membangun sesuatu dengan kuat',
          mitigate: 'membuat sesuatu berkurang bahaya atau keparahannya',
        },
        notes: {
          'The survey indicates a clear preference for short lessons.':
            'Indicates lebih tepat daripada says saat menjelaskan apa yang disarankan data.',
          'The report evaluates three possible solutions.':
            'Evaluates menyatakan bahwa laporan menilai ketiga solusi itu.',
        },
      },
      'Control Tone': {
        heading: 'Kendalikan Nada',
        body: 'Nada akademik bersifat tenang dan faktual. Hindari kata berlebihan seperti "huge" atau "totally" saat kata yang terukur lebih akurat. Hindari juga frasa informal seperti "a lot of" dalam tulisan formal.',
        notes: {
          'The new policy significantly reduced waiting times.':
            'Significantly reduced bersifat terukur dan faktual; crushed terlalu informal.',
          'Many students reported better focus.':
            'Many dan reported terdengar lebih formal daripada a lot of dan said.',
        },
      },
    },
    quiz: {
      'vocab-3-q1': {
        prompt: 'Pilih kata kerja paling tepat: "The data ___ a steady rise in quiz scores."',
        explanation:
          'Indicates menunjuk pada tren dalam data dan cocok dengan gaya akademik.',
      },
      'vocab-3-q2': {
        prompt: 'Apa arti "mitigate"?',
        explanation: 'Mitigate berarti mengurangi bahaya atau keparahan.',
      },
      'vocab-3-q3': {
        prompt: 'Kalimat mana yang bernada paling akademik?',
        explanation: 'Demonstrated dan significant adalah pilihan tepat dan formal.',
      },
      'vocab-3-q4': {
        prompt: 'Pilih kata kerja terbaik: "The committee will ___ each proposal before voting."',
        explanation: 'Evaluate berarti menilai kualitas atau nilai sesuatu secara formal.',
      },
      'vocab-3-q5': {
        prompt: 'Frasa mana yang paling tepat menggantikan "a lot of students" dalam tulisan formal?',
        explanation: 'Many students adalah penanda jumlah yang netral dan formal.',
      },
    },
  },
  'write-1': {
    title: 'Menyusun Paragraf yang Jelas',
    description:
      'Menulis kalimat topik yang kuat, kalimat pendukung, dan kalimat penutup.',
    sections: {
      'Topic, Support, Close': {
        heading: 'Topik, Dukungan, Penutup',
        body: 'Paragraf yang jelas memiliki tiga tugas: menyatakan satu ide utama, mendukungnya dengan detail, dan menutup idenya. Kalimat topik membuka paragraf. Kalimat pendukung memberi alasan, contoh, atau fakta. Kalimat terakhir merangkum pokoknya.',
        keyPoints: [
          'Kalimat topik: satu ide utama yang jelas.',
          'Kalimat pendukung: contoh, alasan, atau fakta.',
          'Kalimat penutup: ulangi pokoknya tanpa menambah topik baru.',
        ],
        notes: {
          'Short daily review helps students remember grammar. Reviewing ten minutes after class keeps the rule fresh, and a quick quiz shows which mistakes remain. Together, these small steps build lasting accuracy.':
            'Paragraf yang benar menjaga setiap kalimat tetap fokus pada satu ide utama.',
          'The campus writing center offers free feedback on drafts. Students can book a thirty-minute session and bring any assignment. This support helps them submit clearer work.':
            'Hindari detail pribadi yang tidak berhubungan; setiap kalimat harus mendukung topik.',
        },
      },
    },
    quiz: {
      'write-1-q1': {
        prompt: 'Apa tugas kalimat topik?',
        explanation:
          'Kalimat topik menyatakan ide utama yang didukung oleh sisa paragraf.',
      },
      'write-1-q2': {
        prompt: 'Kalimat mana yang menjadi kalimat topik terbaik?',
        explanation:
          'Kalimat ini memberi ide utama yang jelas dan bisa didukung dengan detail.',
      },
      'write-1-q3': {
        prompt: 'Apa yang dilakukan kalimat pendukung?',
        explanation: 'Kalimat pendukung mengembangkan ide utama dengan detail.',
      },
      'write-1-q4': {
        prompt: 'Kalimat mana yang keluar topik dalam: "Online libraries help students. They offer articles at any hour. I prefer coffee in the morning. They save travel time."?',
        explanation:
          'Kopi tidak berhubungan dengan ide utama tentang perpustakaan online.',
      },
      'write-1-q5': {
        prompt: 'Apa yang harus dilakukan kalimat penutup?',
        explanation: 'Kalimat penutup memperkuat pokok utama paragraf.',
      },
    },
  },
  'write-2': {
    title: 'Menghubungkan Gagasan dengan Transisi',
    description:
      'Menghubungkan kalimat dengan transisi pertentangan, sebab, dan penambahan.',
    sections: {
      'Choose the Right Link': {
        heading: 'Pilih Penghubung yang Tepat',
        body: 'Transisi menunjukkan bagaimana gagasan terhubung. Gunakan kata penambahan untuk poin tambahan, kata pertentangan untuk perbedaan, dan kata sebab untuk alasan atau hasil. Transisi yang salah bisa mengubah makna kalimat.',
        keyPoints: [
          'Penambahan: also, in addition, moreover.',
          'Pertentangan: however, on the other hand, yet.',
          'Sebab: because, since, therefore, as a result.',
          'Hindari memakai "but" dan "however" bersamaan dalam satu penghubung.',
        ],
        notes: {
          'The lesson was short. However, the quiz was challenging.':
            'Gagasannya bertentangan, jadi however lebih cocok daripada in addition.',
          'She reviewed her notes daily; therefore, she felt ready for the test.':
            'Kalimat kedua menyatakan hasil, jadi therefore yang tepat.',
        },
      },
      'Punctuation with Transitions': {
        heading: 'Tanda Baca dengan Transisi',
        body: 'Kata penghubung punya aturan tanda baca. Transisi di awal kalimat sering diikuti koma. Transisi di dalam kalimat sering diapit koma. Kata penghubung seperti because menghubungkan dua klausa tanpa titik.',
        notes: {
          'I studied early, so I had time to review my mistakes.':
            'So menghubungkan hasil secara alami di dalam satu kalimat dalam tulisan informal.',
          'The course is free; however, it still requires weekly practice.':
            'Gunakan titik koma sebelum however saat menghubungkan dua kalimat utuh.',
        },
      },
    },
    quiz: {
      'write-2-q1': {
        prompt: 'Pilih transisi terbaik: "The module is short. ___, it covers many examples."',
        explanation:
          'Kedua kalimat mempertentangkan panjang dan isi, jadi however paling cocok.',
      },
      'write-2-q2': {
        prompt: 'Transisi mana yang menunjukkan hasil?',
        explanation: 'Therefore menandakan hasil atau kesimpulan.',
      },
      'write-2-q3': {
        prompt: 'Pilih transisi terbaik: "He practices daily. ___, his grammar is improving."',
        explanation: 'Tata bahasa yang membaik adalah hasil dari latihan harian.',
      },
      'write-2-q4': {
        prompt: 'Kalimat mana yang tanda bacanya benar?',
        explanation:
          'Gunakan titik koma sebelum however dan koma sesudahnya saat menghubungkan dua kalimat utuh.',
      },
      'write-2-q5': {
        prompt: 'Transisi mana yang menambah poin pendukung lain?',
        explanation: 'In addition menandakan poin lain di sisi yang sama.',
      },
    },
  },
  'write-3': {
    title: 'Menyunting agar Jelas & Ringkas',
    description:
      'Memangkas kata berlebih, memperbaiki ambiguitas, dan merapikan kalimat formal.',
    sections: {
      'Cut Extra Words': {
        heading: 'Pangkas Kata Berlebih',
        body: 'Tulisan yang jelas memakai kata sesingkat mungkin tanpa menghilangkan makna. Hapus gagasan berulang, frasa kosong, dan kata keterangan yang tidak perlu. Kata kerja yang kuat sering menggantikan beberapa kata lemah.',
        notes: {
          'We decided to postpone the meeting.':
            'Decided menggantikan made a decision; at this point in time tidak menambah makna.',
          'The results show a clear trend.':
            'A clear trend sudah menyiratkan bahwa hal itu bisa dilihat.',
        },
      },
      'Fix Ambiguity': {
        heading: 'Perbaiki Ambiguitas',
        body: 'Kalimat ambigu memiliki lebih dari satu makna yang masuk akal. Periksa pronomina, posisi modifier, dan subjek yang hilang. Saat pembaca bisa bertanya "siapa?" atau "yang mana?", tulis ulang agar jelas.',
        notes: {
          'After the workshop, the students shared their notes with the tutor.':
            'They ambigu; menyebut the students menghilangkan rujukan yang kabur.',
          'Only advanced modules require a long project.':
            'Only yang salah tempat mengubah makna; letakkan di dekat kata yang dibatasinya.',
        },
      },
    },
    quiz: {
      'write-3-q1': {
        prompt: 'Kalimat mana yang paling ringkas?',
        explanation:
          'Decided menggantikan made a decision, dan frasa waktu tambahan dihapus.',
      },
      'write-3-q2': {
        prompt: 'Apa yang membuat sebuah kalimat ambigu?',
        explanation:
          'Ambiguitas berarti pembaca bisa memahami kalimat itu dengan lebih dari satu cara.',
      },
      'write-3-q3': {
        prompt: 'Kalimat mana yang memperbaiki pronomina yang kabur?',
        explanation:
          'Menyebut librarian dan roof menghilangkan rujukan yang kabur.',
      },
      'write-3-q4': {
        prompt: 'Pilih versi yang paling jelas.',
        explanation:
          'Only yang diletakkan sebelum the notes membatasi objeknya dengan jelas.',
      },
      'write-3-q5': {
        prompt: 'Frasa mana yang bisa dihapus tanpa kehilangan makna dalam: "The results show a very clear and obvious trend"?',
        explanation:
          'And obvious mengulang gagasan yang sudah dinyatakan oleh clear.',
      },
    },
  },
};
