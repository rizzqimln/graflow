import type { Course, CourseSection } from '../types/curriculum';
import type { Language } from './i18n';

export interface LessonGuide {
  whatYouLearn: string;
  whyItMatters: string;
  steps: string[];
  mistakeHint: string;
  needsExpandedExplanation: boolean;
}

const SECTION_GUIDE_EN: Record<
  CourseSection,
  {
    intro: string;
    why: string;
    steps: string[];
    mistakeHint: string;
  }
> = {
  grammar: {
    intro:
      'This grammar lesson focuses on how words connect so your sentence stays clear and accurate. Read the rule explanation first, then compare the correct and incorrect sentences side by side.',
    why:
      'Small structural slips can change meaning or make writing sound unsure. Learning the exact pattern helps you check your own sentences before you speak or submit coursework.',
    steps: [
      'Identify the core structure named in the lesson title and see which part of the sentence it controls.',
      'Compare the correct and incorrect examples line by line to spot the exact word or verb form that changed.',
      'Test the rule mentally with a sentence from your daily life before moving to the exercise below.',
    ],
    mistakeHint:
      'When checking a sentence, locate the subject, main verb, and time or limiting words first. Most errors happen when one part disagrees with the rest of the clause.',
  },
  reading: {
    intro:
      'This reading lesson builds a specific strategy for understanding written English quickly and accurately. Instead of translating every single word, focus on the clue this lesson highlights.',
    why:
      'Campus notices, emails, articles, and test passages reward readers who can find key facts without losing track of the main point.',
    steps: [
      'Skim the passage once to understand the situation, topic, and who the message is written for.',
      'Look closely for the specific signal words, details, or structure described in this lesson.',
      'Check each answer choice against what the text actually states rather than guessing from memory.',
    ],
    mistakeHint:
      'Avoid picking an option just because it repeats a familiar word. Always verify that the whole meaning matches the passage.',
  },
  vocabulary: {
    intro:
      'This vocabulary lesson shows how to choose words that fit the sentence naturally, not just words that share a dictionary translation.',
    why:
      'Using the right word form and natural word partner makes your English easier to follow in both everyday conversation and academic writing.',
    steps: [
      'Notice the context in which the target word or phrase appears inside the example sentence.',
      'Compare the accurate choice with the incorrect version to see how meaning or tone shifts.',
      'Say or write one short sentence using the correct form so you recall it during the exercise.',
    ],
    mistakeHint:
      'Direct word-for-word translation often produces unnatural pairings. Always check the words right before and after your choice.',
  },
  writing: {
    intro:
      'This writing lesson teaches a practical technique for organizing sentences so readers can follow your message on the first read.',
    why:
      'Clear writing respects the reader’s time. Whether you are writing a short message, email, or essay paragraph, structure matters as much as grammar.',
    steps: [
      'Read the target goal in the lesson overview and notice what the reader needs to know first.',
      'Compare the clear version with the weak version to see how word order, linking, or tone improves clarity.',
      'Check each sentence for one clear job before trying the exercise questions below.',
    ],
    mistakeHint:
      'When two options look grammatical, prefer the one that states the message directly without unnecessary words or unclear jumps between ideas.',
  },
};

const SECTION_GUIDE_ID: Record<
  CourseSection,
  {
    intro: string;
    why: string;
    steps: string[];
    mistakeHint: string;
  }
> = {
  grammar: {
    intro:
      'Materi tata bahasa ini membahas cara kata saling terhubung agar kalimat Anda tetap jelas dan tepat. Baca penjelasan aturannya terlebih dahulu, lalu bandingkan contoh benar dan salah secara berdampingan.',
    why:
      'Kesalahan struktur kecil dapat mengubah makna atau membuat tulisan terasa kurang meyakinkan. Memahami pola yang tepat membantu Anda memeriksa kalimat sendiri sebelum berbicara atau mengumpulkan tugas.',
    steps: [
      'Kenali struktur utama pada judul materi dan perhatikan bagian kalimat mana yang diaturnya.',
      'Bandingkan contoh benar dan salah secara teliti untuk melihat kata atau bentuk kata kerja yang berubah.',
      'Uji aturan tersebut dengan membuat satu contoh kalimat sederhana di kepala sebelum mengerjakan latihan di bawah.',
    ],
    mistakeHint:
      'Saat memeriksa kalimat, cari subjek, kata kerja utama, serta penanda waktu atau pembatas lebih dulu. Kesalahan paling sering muncul saat satu bagian tidak selaras dengan bagian lain.',
  },
  reading: {
    intro:
      'Materi membaca ini melatih strategi khusus agar Anda bisa memahami teks bahasa Inggris dengan cepat dan akurat. Alih-alih menerjemahkan setiap kata, fokuslah pada petunjuk yang disorot pelajaran ini.',
    why:
      'Pengumuman kampus, email, artikel, dan bacaan ujian lebih mudah dikuasai jika Anda tahu cara menangkap informasi penting tanpa kehilangan gagasan utama.',
    steps: [
      'Baca sekilas teks untuk memahami situasi, topik, dan tujuan penulis.',
      'Cari kata penanda, rincian, atau pola kalimat yang dibahas pada materi ini.',
      'Cocokkan setiap pilihan jawaban dengan isi teks yang tertulis, bukan dengan asumsi pribadi.',
    ],
    mistakeHint:
      'Jangan memilih jawaban hanya karena mengulang satu kata yang sama dari teks. Pastikan seluruh maknanya benar-benar didukung oleh bacaan.',
  },
  vocabulary: {
    intro:
      'Materi kosakata ini menunjukkan cara memilih kata yang sesuai dengan konteks kalimat, bukan sekadar mengikuti terjemahan kamus secara literal.',
    why:
      'Pemilihan bentuk kata dan pasangan kata yang alami membuat bahasa Inggris Anda lebih mudah dipahami dalam percakapan sehari-hari maupun tulisan akademik.',
    steps: [
      'Perhatikan konteks kalimat tempat kata atau frasa tersebut digunakan pada contoh.',
      'Bandingkan kalimat yang tepat dengan yang salah untuk melihat perubahan makna atau nuansanya.',
      'Coba gunakan bentuk yang benar dalam satu kalimat singkat sebelum mulai mengerjakan latihan.',
    ],
    mistakeHint:
      'Terjemahan kata per kata sering menghasilkan pasangan kata yang tidak alami. Selalu periksa kata sebelum dan sesudah kata yang dipilih.',
  },
  writing: {
    intro:
      'Materi menulis ini mengajarkan teknik praktis untuk menyusun kalimat agar pesan Anda mudah diikuti sejak pembacaan pertama.',
    why:
      'Tulisan yang jelas menghemat waktu pembaca. Baik saat menulis pesan singkat, email, maupun paragraf esai, alur dan kejelasan sama pentingnya dengan tata bahasa.',
    steps: [
      'Pahami tujuan komunikasi pada ringkasan pelajaran dan lihat informasi apa yang dibutuhkan pembaca terlebih dulu.',
      'Bandingkan versi yang jelas dengan versi yang kurang tepat untuk melihat bagaimana urutan kata, penghubung, atau nada bahasa bekerja.',
      'Pastikan setiap kalimat membawa satu gagasan yang jelas sebelum masuk ke bagian latihan.',
    ],
    mistakeHint:
      'Jika dua pilihan sama-sama benar secara tata bahasa, pilih yang menyampaikan pesan secara langsung tanpa kata berlebih atau lompatan ide yang membingungkan.',
  },
};

const LEVEL_CONTEXT_EN: Record<string, string> = {
  A1: 'At level A1 (beginner), keep sentences short and focus on the most common everyday pattern.',
  A2: 'At level A2 (elementary), connect simple ideas accurately for routine situations.',
  B1: 'At level B1 (intermediate), move beyond basic patterns so you can explain reasons, plans, and experiences clearly.',
  B2: 'At level B2 (upper-intermediate), refine accuracy and tone for study, work, and longer discussions.',
  C1: 'At level C1 (advanced), control subtle shifts in emphasis, structure, and academic register.',
  C2: 'At level C2 (mastery), make precise stylistic choices that keep complex ideas unambiguous.',
};

const LEVEL_CONTEXT_ID: Record<string, string> = {
  A1: 'Pada level A1 (pemula), gunakan kalimat pendek dan fokus pada pola sehari-hari yang paling umum.',
  A2: 'Pada level A2 (dasar), hubungkan gagasan sederhana secara tepat untuk situasi rutin.',
  B1: 'Pada level B1 (menengah), latih pola yang lebih lengkap agar Anda dapat menjelaskan alasan, rencana, dan pengalaman dengan jelas.',
  B2: 'Pada level B2 (menengah atas), pertajam ketepatan dan nada bahasa untuk studi, pekerjaan, dan diskusi panjang.',
  C1: 'Pada level C1 (mahir), kendalikan penekanan, struktur, dan ragam bahasa akademik dengan lebih halus.',
  C2: 'Pada level C2 (penguasaan), pilih struktur dan gaya bahasa yang presisi agar gagasan kompleks tetap jelas.',
};

function hasShortBody(course: Course): boolean {
  if (course.content_body.length > 1) return false;
  const first = course.content_body[0];
  if (!first) return true;
  const bodyNormalized = first.body.trim().toLowerCase();
  const descNormalized = course.description.trim().toLowerCase();
  return bodyNormalized.length < 180 || bodyNormalized === descNormalized;
}

/**
 * Builds structured, bilingual lesson guidance so every module explains what the topic
 * covers, why it matters at the learner's CEFR level, and how to study before the quiz.
 */
export function buildLessonGuide(course: Course, language: Language): LessonGuide {
  const guide = (language === 'id' ? SECTION_GUIDE_ID : SECTION_GUIDE_EN)[course.section];
  const levelMap = language === 'id' ? LEVEL_CONTEXT_ID : LEVEL_CONTEXT_EN;
  const levelNote = levelMap[course.cefr_band] ?? '';

  return {
    whatYouLearn: [guide.intro, levelNote].filter(Boolean).join(' '),
    whyItMatters: guide.why,
    steps: guide.steps,
    mistakeHint: guide.mistakeHint,
    needsExpandedExplanation: hasShortBody(course),
  };
}
