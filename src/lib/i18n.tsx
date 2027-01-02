import {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useState,
  type ReactNode,
} from 'react';
import {
  formatCopy,
  localizeProfileLabel,
  localizeTaskDescription,
  localizeTaskTitle,
} from './i18nHelpers';

export { formatCopy, localizeProfileLabel, localizeTaskDescription, localizeTaskTitle };

export type Language = 'en' | 'id';

const STORAGE_KEY = 'graflow.language';

const en = {
  common: {
    brand: 'Graflow',
    skipToContent: 'Skip to main content',
    language: 'Language',
    backToHome: 'Back to home',
    backToDashboard: 'Back to Dashboard',
    dismiss: 'Dismiss',
    retry: 'Retry',
    close: 'Close',
    loadingContent: 'Loading content',
    loading: 'Loading...',
    progressLabel: 'Progress',
  },
  nav: {
    why: 'Why Graflow',
    sections: 'Sections',
    curriculum: 'Curriculum',
    scoring: 'Scoring',
    dashboard: 'Dashboard',
    courses: 'Courses',
    login: 'Login',
    startFree: 'Start Free',
    logout: 'Log out',
    primary: 'Primary',
    mobile: 'Mobile',
    openMenu: 'Open navigation menu',
    closeMenu: 'Close navigation menu',
  },
  footer: {
    tagline: 'Graflow: Free English grammar and skills practice for students and self-learners.',
    disclaimer:
      'CEFR & TOEFL ITP scores are estimated references for self-learning, not official certifications.',
    privacy: 'Privacy Policy',
    terms: 'Terms of Use',
  },
  legal: {
    privacyTitle: 'Privacy Policy',
    privacyBody:
      'Graflow uses Supabase Auth to store your email address, display name, lesson progress, best quiz scores, and daily task settings privately under Row Level Security. We do not sell your data or share it with third-party advertisers.',
    termsTitle: 'Terms of Use',
    termsBody:
      'Graflow provides free English lessons and quizzes for personal study. CEFR levels and TOEFL ITP score ranges shown in the app are estimated references calculated from your quiz scores, not official certifications.',
  },
  sections: {
    all: 'All',
    grammar: 'Grammar',
    reading: 'Reading',
    vocabulary: 'Vocabulary',
    writing: 'Writing',
  },
  sectionDescriptions: {
    grammar: 'Core sentence rules from A1 to C2 with everyday study cases and clear examples.',
    reading: 'Understand main ideas, details, inference, and everyday texts like notices and bookings.',
    vocabulary: 'Learn useful words, collocations, and everyday topics like food, shopping, and work.',
    writing: 'Build clear paragraphs and write everyday chats, notes, and emails.',
  },
  sectionModuleDescriptions: {
    grammar: 'Core sentence building blocks with everyday study cases for real conversations.',
    reading: 'Short passages and everyday texts that train real reading skills.',
    vocabulary: 'High-use words and collocations practiced in everyday contexts.',
    writing: 'Practical writing lessons, from clear paragraphs to everyday chats and emails.',
  },
  tracks: {
    Beginner: 'Beginner',
    Intermediate: 'Intermediate',
    Advanced: 'Advanced',
  },
  profileLabels: {
    'Basic Beginner': 'Basic Beginner',
    Elementary: 'Elementary',
    Intermediate: 'Intermediate',
    'Upper-Intermediate': 'Upper-Intermediate',
    Advanced: 'Advanced',
    'Proficient / Mastery': 'Proficient / Mastery',
  },
  tasks: {
    title: 'Daily tasks',
    done: '{done}/{total} done',
    noTasks: 'No tasks',
    emptyTitle: 'No daily tasks scheduled',
    emptyDescription: 'Jump into an English module to keep your daily practice habit active.',
    browse: 'Browse Courses',
    reminderOn: 'Daily reminder on',
    reminderOff: 'Daily reminder off',
    reminderTime: 'Reminder time',
    titles: {
      'Complete 1 grammar lesson': 'Complete 1 grammar lesson',
      'Complete 1 English lesson': 'Complete 1 English lesson',
      'Score 80%+ on a mini quiz': 'Score 80%+ on a mini quiz',
    },
    descriptions: {
      'Read a bite-sized module and finish its end-of-lesson mini quiz.':
        'Read a bite-sized module and finish its end-of-lesson mini quiz.',
      'Reinforce active recall and update your estimated CEFR score.':
        'Reinforce active recall and update your estimated CEFR score.',
    },
  },
  landing: {
    heroTitle: 'Learn why English sentences work, not just what sounds right.',
    heroBody:
      '{count} free modules across grammar, reading, vocabulary, and writing for college students and self-learners. Read focused lessons, compare examples, complete 5-question recall quizzes, and track an estimated CEFR and TOEFL ITP reference score.',
    startFree: 'Start Learning for Free',
    browseModules: 'Browse {count} Modules',
    statModules: '{count} English modules',
    statSections: '{count} skill sections',
    statBand: 'A1 to C2 curriculum',
    statQuiz: '5 quiz questions per lesson',
    sampleTrackLabel: 'Sample lesson track',
    sampleLesson: 'Sample lesson',
    sampleFooter:
      'Every module pairs direct examples with a 5-question recall quiz and instant explanations.',
    whyTitle: 'Built for two common English learning gaps',
    whyDescription:
      'No paywalls, no rigid lecture videos, and no scattered worksheets to sort through.',
    gap1Badge: 'B1 – C2',
    gap1Title: 'You speak by ear, not by rules',
    gap1Body:
      'Movies and games build fluency, yet essays and grammar tests ask why a sentence is right. Jump straight into Intermediate or Advanced modules to close blind spots fast.',
    gap2Badge: 'A1 – A2',
    gap2Title: 'Starting from scratch feels overwhelming',
    gap2Body:
      'Private courses strain a student budget and free videos rarely follow an order. Follow short beginner lessons with daily tasks that keep momentum steady.',
    sectionsTitle: 'Learn English in focused sections',
    sectionsDescription:
      'Grammar is only the start. Practice reading, vocabulary, and writing in separate sections, each with clear lessons and a quick recall quiz.',
    sectionModuleCount: '{count} modules',
    sectionSampleLabel: 'Includes',
    curriculumTitle: 'Full {count}-module English curriculum',
    curriculumDescription: 'Choose a section to view its lessons.',
    curriculumFilterLabel: 'Filter curriculum by section',
    trackFilterLabel: 'Filter grammar modules by level',
    moduleCount: '{count} modules',
    scoringTitle: 'Transparent CEFR & TOEFL ITP reference scoring',
    scoringDescription:
      'Every completed mini quiz contributes your best score weighted by difficulty (Beginner 1.0, Intermediate 1.5, Advanced 2.0). Retaking a quiz only overwrites your record when you beat your previous best.',
    disclaimer:
      'Disclaimer: CEFR levels and TOEFL ITP score ranges displayed in Graflow are estimated references for self-learning, not official certifications.',
    tableCaption: 'Estimated CEFR and TOEFL ITP reference bands by weighted proficiency score.',
    tableScore: 'Score (0–100)',
    tableCefr: 'CEFR',
    tableToefl: 'TOEFL ITP',
    tableProfile: 'Profile',
    ctaTitle: 'Ready to build your English baseline?',
    ctaBody: 'Create a free account to save quiz scores, daily tasks, and your estimated rank.',
    ctaStart: 'Start Learning for Free',
    ctaLogin: 'Login',
  },
  auth: {
    titleSignup: 'Create your free account',
    titleLogin: 'Welcome back',
    subtitleSignup: 'Save your English progress and track your estimated CEFR rank.',
    subtitleLogin: 'Log in to continue your daily English lessons.',
    accountMode: 'Account mode',
    signup: 'Sign Up',
    login: 'Login',
    fullName: 'Full name',
    fullNamePlaceholder: 'Your Name',
    email: 'Email address',
    emailPlaceholder: 'name@university.ac.id',
    password: 'Password',
    passwordPlaceholder: 'At least 8 characters',
    submitSignup: 'Start Learning for Free',
    submitLogin: 'Login to Dashboard',
    submitForgot: 'Send Reset Link',
    submitReset: 'Update Password',
    fullNameError: 'Please enter your full name (at least 2 characters).',
    emailError: 'Please enter a valid email address.',
    passwordError: 'Password must be at least 8 characters.',
    confirmPasswordError: 'The passwords do not match. Type the same password again.',
    forgotPassword: 'Forgot password?',
    backToLogin: 'Back to login',
    useDifferentEmail: 'Use a different email',
    titleForgot: 'Reset your password',
    subtitleForgot:
      'Enter your email address. Graflow will send you a link to reset your password.',
    forgotSent:
      'If an account exists for that email, a reset link is on its way. Check your inbox and spam folder.',
    titleReset: 'Set a new password',
    subtitleReset: 'Enter a new password for your account.',
    newPassword: 'New password',
    confirmPassword: 'Confirm new password',
    resetLinkInvalidTitle: 'This reset link is invalid or expired',
    resetLinkInvalidBody: 'Request a new reset link to continue.',
    requestNewLink: 'Request New Link',
    titleConfirm: 'Check your email',
    subtitleConfirm:
      'We sent a confirmation link to {email}. Open the link before you log in.',
    confirmSteps: [
      'Open the email from Graflow.',
      'Click the confirmation link in that email.',
      'Come back here and log in with your email and password.',
    ],
    confirmNeeded:
      'Your email is not confirmed yet. Open the confirmation link in your inbox, or resend the email below.',
    resendConfirmation: 'Resend Confirmation Email',
    resending: 'Sending...',
    resendSent: 'Confirmation email sent again. Check your inbox.',
    resendError: 'Could not resend the confirmation email. Try again in a moment.',
    supabaseMissing:
      'Supabase is not configured. Copy .env.example to .env and add your VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY.',
    authError: 'Unable to authenticate right now.',
    authNote:
      'Sign-in is handled by Supabase Auth. Your lesson progress stays tied to your private account.',
    signingIn: 'Signing in',
    authenticating: 'Authenticating...',
    studyTitle: 'Study English by understanding the why.',
    studyBody:
      'Graflow pairs short explanations with correct and incorrect examples, then checks recall with a quick quiz that updates your estimated reference rank.',
    studyPoints: [
      '{count} free English modules across grammar, reading, vocabulary, and writing',
      '5-question recall quiz after every lesson',
      'Best-score rule keeps your highest quiz result',
    ],
    disclaimer:
      'Disclaimer: CEFR levels and TOEFL ITP score ranges are estimated references for self-learning, not official certifications.',
  },
  dashboard: {
    welcome: 'Welcome back, {name}',
    subtitle: 'Continue building accuracy across {count} free English modules.',
    subtitleEmpty: 'Continue building accuracy across the free English curriculum.',
    rankTitle: 'Estimated English rank',
    nextUp: 'Next lesson',
    nextUpInProgress: 'You already opened this module. Finish the mini quiz to record a score.',
    nextUpStart: 'Start with this module, then finish the 5-question mini quiz to update your estimated rank.',
    nextUpReview: 'Every module is completed. Review any lesson to keep your skills fresh.',
    loadingNextUp: 'Loading next lesson',
    loadingNextUpText: 'Loading next lesson...',
    completed: '{completed}/{total} completed',
    noModules: 'No modules loaded',
    loadingRank: 'Loading English rank',
    loadingRankText: 'Loading English rank...',
    profile: 'Profile',
    weightedScore: 'Weighted score',
    proficiencyLabel: 'Overall curriculum proficiency',
    disclaimer:
      'Disclaimer: CEFR level and TOEFL ITP range are estimated references for self-learning, not official certifications.',
    loadingTasks: 'Loading daily tasks',
    loadingTasksText: 'Loading daily tasks...',
    catalogTitle: 'Course catalog',
    catalogLoading: 'Loading English modules...',
    catalogCount: '{count} modules shown',
    catalogCountOne: '1 module shown',
    catalogGroupCount: '{count} modules',
    catalogGroupCountOne: '1 module',
    filterDifficulty: 'Filter courses by difficulty',
    filterSection: 'Filter courses by section',
    emptyNoCoursesTitle: 'No courses available yet',
    emptyNoCoursesDescription:
      'Run supabase/schema.sql and supabase/seed.sql in your Supabase project to load the free English modules.',
    emptySectionTitle: 'No {section} modules loaded yet',
    emptySectionDescription:
      '{section} modules are not in the connected database yet. Run supabase/schema.sql and supabase/seed.sql in Supabase to load all {total} modules, or browse the {loaded} loaded modules.',
    missingSectionsNotice:
      'Only {loaded} modules are loaded right now. Missing sections: {sections}. Run supabase/schema.sql and supabase/seed.sql in Supabase to load the full {total}-module curriculum.',
    emptyFilterTitle: 'No courses match these filters',
    emptyFilterDescription:
      'Reset the section and level filters to view all free English modules.',
    reloadCourses: 'Reload Courses',
    showAllCourses: 'Show All Courses',
  },
  courseCard: {
    notStarted: 'Not Started',
    inProgress: 'In Progress',
    completed: 'Completed',
    bestScore: 'Best quiz score',
    min: '{count} min',
    openedHint: 'Lesson opened. Finish the mini quiz to record a score.',
    noScore: 'No quiz score recorded yet.',
    review: 'Review Lesson',
    continue: 'Continue Lesson',
    start: 'Start Lesson',
  },
  lesson: {
    back: 'Back to Dashboard',
    minRead: '{count} min read',
    module: 'Module {number}',
    previousBest: 'Previous best score: {score}%',
    outline: 'Lesson outline',
    outlineLabel: 'Lesson outline',
    startQuiz: 'Start Mini Quiz',
    viewLabel: 'Lesson view',
    materialTab: '1. Lesson Material',
    quizTab: '2. Mini Quiz ({count})',
    correct: 'Correct',
    incorrect: 'Incorrect',
    passageLabel: 'Reading passage',
    keyPointsLabel: 'Key points',
    vocabularyLabel: 'Key vocabulary',
    examplesLabel: 'Examples',
    readyTitle: 'Ready to check your understanding?',
    readyBody: 'Complete {count} quick recall questions to update your CEFR score.',
    disclaimer:
      'CEFR level and TOEFL ITP range are estimated references for self-learning, not official certifications.',
  },
  quiz: {
    savingLabel: 'Saving quiz score',
    savingText: 'Saving quiz score and recalculating rank...',
    saveError: 'Could not save your quiz score. Please try again.',
    retrySave: 'Retry Save',
    summary: 'Quiz summary',
    scored: 'You scored',
    correctCount: '({correct}/{total} correct)',
    newBest: 'New personal best recorded! Your estimated English rank has been recalculated.',
    keptBest: 'Your previous best score of {score}% is kept unchanged.',
    updatedRank: 'Updated estimated rank',
    estimatedNote: 'Estimated reference for self-learning, not an official certification.',
    tasksUpdated: 'Daily tasks updated',
    nextLesson: 'Next Lesson',
    backToDashboard: 'Back to Dashboard',
    retake: 'Retake Quiz',
    noQuestionsTitle: 'No quiz questions available',
    noQuestionsDescription:
      'This lesson does not have recall questions yet. Return to the dashboard to explore other modules.',
    backToDashboardCta: 'Back to Dashboard',
    questionOf: 'Question {current} of {total}',
    correctSoFar: '{count} correct',
    selectError: 'Please select an answer before continuing.',
    notQuite: 'Not quite',
    nextQuestion: 'Next Question',
    viewSummary: 'View Score Summary',
  },
  meta: {
    landingTitle: 'Graflow: Free English Grammar Practice',
    landingDescription:
      'Free English modules for grammar, reading, vocabulary, and writing from A1 to C2 with 5-question recall quizzes and an estimated CEFR and TOEFL ITP reference score.',
    authTitle: 'Sign Up or Log In | Graflow',
    authDescription:
      'Create a free Graflow account to save English lesson progress, quiz scores, daily tasks, and your estimated reference rank.',
    dashboardTitle: 'Dashboard | Graflow',
    dashboardDescription:
      'Track your English course progress, daily tasks, and estimated CEFR and TOEFL ITP reference score.',
    lessonTitle: 'English Lesson | Graflow',
    lessonDescription:
      'Read a focused English lesson and complete a five-question recall quiz on Graflow.',
  },
  app: {
    setupRequired: 'Setup required: ',
    setupMissing:
      'Supabase environment variables are missing. Add VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY to .env and restart npm run dev.',
    loadingSession: 'Loading session',
    checkingSession: 'Checking session...',
    loadingLesson: 'Loading lesson',
    loadingLessonText: 'Loading lesson...',
    genericLoadError: 'Could not load your learning data from Supabase.',
    signOutError: 'Unable to sign out right now.',
    saveStartError: 'Failed to save course start.',
    signInRequired: 'You must be signed in to save your quiz score.',
    taskUpdateFailed: 'Quiz saved, but daily task progress could not be updated.',
    taskToggleError: 'Failed to update task.',
    reminderError: 'Failed to update reminder setting.',
    reminderTimeError: 'Failed to update reminder time.',
  },
};

type Copy = typeof en;

const id: Copy = {
  common: {
    brand: 'Graflow',
    skipToContent: 'Lewati ke konten utama',
    language: 'Bahasa',
    backToHome: 'Kembali ke beranda',
    backToDashboard: 'Kembali ke Dashboard',
    dismiss: 'Tutup',
    retry: 'Coba lagi',
    close: 'Tutup',
    loadingContent: 'Memuat konten',
    loading: 'Memuat...',
    progressLabel: 'Kemajuan',
  },
  nav: {
    why: 'Kenapa Graflow',
    sections: 'Bagian',
    curriculum: 'Kurikulum',
    scoring: 'Skor',
    dashboard: 'Dashboard',
    courses: 'Pelajaran',
    login: 'Masuk',
    startFree: 'Mulai Gratis',
    logout: 'Keluar',
    primary: 'Utama',
    mobile: 'Seluler',
    openMenu: 'Buka menu navigasi',
    closeMenu: 'Tutup menu navigasi',
  },
  footer: {
    tagline: 'Graflow: Latihan tata bahasa dan keterampilan bahasa Inggris gratis untuk pelajar.',
    disclaimer:
      'Skor CEFR & TOEFL ITP adalah perkiraan referensi untuk belajar mandiri, bukan sertifikasi resmi.',
    privacy: 'Kebijakan Privasi',
    terms: 'Ketentuan Penggunaan',
  },
  legal: {
    privacyTitle: 'Kebijakan Privasi',
    privacyBody:
      'Graflow memakai Supabase Auth untuk menyimpan alamat email, nama tampilan, progres pelajaran, skor kuis terbaik, dan pengaturan tugas harian secara privat dengan Row Level Security. Kami tidak menjual data Anda atau membagikannya ke pengiklan pihak ketiga.',
    termsTitle: 'Ketentuan Penggunaan',
    termsBody:
      'Graflow menyediakan pelajaran dan kuis bahasa Inggris gratis untuk belajar pribadi. Level CEFR dan rentang skor TOEFL ITP di aplikasi adalah perkiraan referensi dari skor kuis Anda, bukan sertifikasi resmi.',
  },
  sections: {
    all: 'Semua',
    grammar: 'Tata Bahasa',
    reading: 'Membaca',
    vocabulary: 'Kosakata',
    writing: 'Menulis',
  },
  sectionDescriptions: {
    grammar: 'Aturan inti kalimat dari A1 sampai C2 dengan studi kasus sehari-hari dan contoh jelas.',
    reading: 'Pahami ide utama, detail, inferensi, dan teks sehari-hari seperti pengumuman dan pemesanan.',
    vocabulary: 'Pelajari kata penting, kolokasi, dan topik sehari-hari seperti makanan, belanja, dan kerja.',
    writing: 'Susun paragraf jelas dan tulis chat, catatan, serta email sehari-hari.',
  },
  sectionModuleDescriptions: {
    grammar: 'Dasar-dasar kalimat dengan studi kasus sehari-hari untuk percakapan nyata.',
    reading: 'Teks pendek dan bacaan sehari-hari untuk melatih kemampuan membaca nyata.',
    vocabulary: 'Kata dan kolokasi yang sering dipakai dalam konteks sehari-hari.',
    writing: 'Pelajaran menulis praktis, dari paragraf jelas sampai chat dan email sehari-hari.',
  },
  tracks: {
    Beginner: 'Pemula',
    Intermediate: 'Menengah',
    Advanced: 'Lanjutan',
  },
  profileLabels: {
    'Basic Beginner': 'Pemula Dasar',
    Elementary: 'Dasar',
    Intermediate: 'Menengah',
    'Upper-Intermediate': 'Menengah Atas',
    Advanced: 'Lanjutan',
    'Proficient / Mastery': 'Mahir / Menguasai',
  },
  tasks: {
    title: 'Tugas harian',
    done: '{done}/{total} selesai',
    noTasks: 'Belum ada tugas',
    emptyTitle: 'Belum ada tugas harian',
    emptyDescription: 'Mulai satu modul bahasa Inggris agar kebiasaan belajar harian tetap jalan.',
    browse: 'Lihat Pelajaran',
    reminderOn: 'Pengingat harian aktif',
    reminderOff: 'Pengingat harian nonaktif',
    reminderTime: 'Waktu pengingat',
    titles: {
      'Complete 1 grammar lesson': 'Selesaikan 1 pelajaran tata bahasa',
      'Complete 1 English lesson': 'Selesaikan 1 pelajaran bahasa Inggris',
      'Score 80%+ on a mini quiz': 'Dapatkan skor 80%+ di kuis mini',
    },
    descriptions: {
      'Read a bite-sized module and finish its end-of-lesson mini quiz.':
        'Baca satu modul singkat dan selesaikan kuis mini di akhir pelajaran.',
      'Reinforce active recall and update your estimated CEFR score.':
        'Latih ingatan aktif dan perbarui perkiraan skor CEFR Anda.',
    },
  },
  landing: {
    heroTitle: 'Pelajari alasan kalimat bahasa Inggris benar, bukan hanya terdengar benar.',
    heroBody:
      '{count} modul gratis untuk tata bahasa, membaca, kosakata, dan menulis bagi mahasiswa dan pelajar mandiri. Baca pelajaran singkat, bandingkan contoh, kerjakan kuis 5 pertanyaan, dan pantau perkiraan skor CEFR dan TOEFL ITP.',
    startFree: 'Mulai Belajar Gratis',
    browseModules: 'Lihat {count} Modul',
    statModules: '{count} modul bahasa Inggris',
    statSections: '{count} bagian keterampilan',
    statBand: 'Kurikulum A1 sampai C2',
    statQuiz: '5 pertanyaan kuis per pelajaran',
    sampleTrackLabel: 'Contoh level pelajaran',
    sampleLesson: 'Contoh pelajaran',
    sampleFooter:
      'Setiap modul memadukan contoh langsung, kuis 5 pertanyaan, dan penjelasan instan.',
    whyTitle: 'Dibuat untuk dua kebutuhan belajar bahasa Inggris',
    whyDescription:
      'Tanpa bayar, tanpa video kuliah kaku, dan tanpa lembar kerja yang berserakan.',
    gap1Badge: 'B1 – C2',
    gap1Title: 'Anda bicara lewat rasa, bukan aturan',
    gap1Body:
      'Film dan game membangun kelancaran, tetapi esai dan ujian tata bahasa menanyakan alasan kalimat benar. Langsung masuk ke modul Menengah atau Lanjutan untuk menutup celah dengan cepat.',
    gap2Badge: 'A1 – A2',
    gap2Title: 'Mulai dari nol terasa membingungkan',
    gap2Body:
      'Kursus privat mahal dan video gratis jarang punya urutan. Ikuti pelajaran singkat untuk pemula dengan tugas harian agar semangat belajar tetap stabil.',
    sectionsTitle: 'Belajar bahasa Inggris dalam bagian yang terfokus',
    sectionsDescription:
      'Tata bahasa hanya awal. Latih membaca, kosakata, dan menulis di bagian terpisah, masing-masing dengan pelajaran jelas dan kuis ingatan singkat.',
    sectionModuleCount: '{count} modul',
    sectionSampleLabel: 'Berisi',
    curriculumTitle: 'Kurikulum bahasa Inggris lengkap {count} modul',
    curriculumDescription: 'Pilih bagian untuk melihat daftar pelajarannya.',
    curriculumFilterLabel: 'Filter kurikulum menurut bagian',
    trackFilterLabel: 'Filter modul tata bahasa menurut level',
    moduleCount: '{count} modul',
    scoringTitle: 'Skor referensi CEFR & TOEFL ITP yang transparan',
    scoringDescription:
      'Setiap kuis mini yang selesai menyumbang skor terbaik Anda dengan bobot tingkat kesulitan (Pemula 1.0, Menengah 1.5, Lanjutan 2.0). Mengulang kuis hanya mengganti catatan jika skor baru lebih tinggi.',
    disclaimer:
      'Penafian: Level CEFR dan rentang skor TOEFL ITP di Graflow adalah perkiraan referensi untuk belajar mandiri, bukan sertifikasi resmi.',
    tableCaption: 'Perkiraan level CEFR dan TOEFL ITP berdasarkan skor profisiensi berbobot.',
    tableScore: 'Skor (0–100)',
    tableCefr: 'CEFR',
    tableToefl: 'TOEFL ITP',
    tableProfile: 'Profil',
    ctaTitle: 'Siap mengukur kemampuan bahasa Inggris Anda?',
    ctaBody: 'Buat akun gratis untuk menyimpan skor kuis, tugas harian, dan perkiraan peringkat.',
    ctaStart: 'Mulai Belajar Gratis',
    ctaLogin: 'Masuk',
  },
  auth: {
    titleSignup: 'Buat akun gratis Anda',
    titleLogin: 'Selamat datang kembali',
    subtitleSignup: 'Simpan progres bahasa Inggris dan pantau perkiraan level CEFR Anda.',
    subtitleLogin: 'Masuk untuk melanjutkan pelajaran bahasa Inggris harian Anda.',
    accountMode: 'Mode akun',
    signup: 'Daftar',
    login: 'Masuk',
    fullName: 'Nama lengkap',
    fullNamePlaceholder: 'Nama Anda',
    email: 'Alamat email',
    emailPlaceholder: 'nama@kampus.ac.id',
    password: 'Kata sandi',
    passwordPlaceholder: 'Minimal 8 karakter',
    submitSignup: 'Mulai Belajar Gratis',
    submitLogin: 'Masuk ke Dashboard',
    submitForgot: 'Kirim Tautan Atur Ulang',
    submitReset: 'Perbarui Kata Sandi',
    fullNameError: 'Masukkan nama lengkap Anda (minimal 2 karakter).',
    emailError: 'Masukkan alamat email yang valid.',
    passwordError: 'Kata sandi harus minimal 8 karakter.',
    confirmPasswordError: 'Kata sandi belum sama. Ketik ulang kata sandi yang sama.',
    forgotPassword: 'Lupa kata sandi?',
    backToLogin: 'Kembali ke halaman masuk',
    useDifferentEmail: 'Pakai email lain',
    titleForgot: 'Atur ulang kata sandi',
    subtitleForgot:
      'Masukkan alamat email Anda. Graflow akan mengirim tautan untuk mengatur ulang kata sandi.',
    forgotSent:
      'Jika akun dengan email itu ada, tautan atur ulang sedang dikirim. Cek kotak masuk dan folder spam Anda.',
    titleReset: 'Buat kata sandi baru',
    subtitleReset: 'Masukkan kata sandi baru untuk akun Anda.',
    newPassword: 'Kata sandi baru',
    confirmPassword: 'Ulangi kata sandi baru',
    resetLinkInvalidTitle: 'Tautan atur ulang tidak valid atau kedaluwarsa',
    resetLinkInvalidBody: 'Minta tautan atur ulang baru untuk melanjutkan.',
    requestNewLink: 'Minta Tautan Baru',
    titleConfirm: 'Cek email Anda',
    subtitleConfirm: 'Kami mengirim tautan konfirmasi ke {email}. Buka tautan itu sebelum masuk.',
    confirmSteps: [
      'Buka email dari Graflow.',
      'Klik tautan konfirmasi di email itu.',
      'Kembali ke sini, lalu masuk dengan email dan kata sandi Anda.',
    ],
    confirmNeeded:
      'Email Anda belum dikonfirmasi. Buka tautan konfirmasi di kotak masuk, atau kirim ulang email di bawah.',
    resendConfirmation: 'Kirim Ulang Email Konfirmasi',
    resending: 'Mengirim...',
    resendSent: 'Email konfirmasi sudah dikirim lagi. Cek kotak masuk Anda.',
    resendError: 'Tidak bisa mengirim ulang email konfirmasi. Coba lagi sebentar lagi.',
    supabaseMissing:
      'Supabase belum dikonfigurasi. Salin .env.example ke .env, lalu isi VITE_SUPABASE_URL dan VITE_SUPABASE_ANON_KEY.',
    authError: 'Tidak bisa melakukan autentikasi sekarang.',
    authNote:
      'Proses masuk ditangani Supabase Auth. Progres pelajaran terikat ke akun privat Anda.',
    signingIn: 'Sedang masuk',
    authenticating: 'Autentikasi...',
    studyTitle: 'Pelajari bahasa Inggris dengan memahami alasannya.',
    studyBody:
      'Graflow memadukan penjelasan singkat dengan contoh benar dan salah, lalu menguji ingatan dengan kuis singkat yang memperbarui perkiraan peringkat Anda.',
    studyPoints: [
      '{count} modul bahasa Inggris gratis untuk tata bahasa, membaca, kosakata, dan menulis',
      'Kuis 5 pertanyaan setelah setiap pelajaran',
      'Aturan skor terbaik menyimpan hasil kuis tertinggi Anda',
    ],
    disclaimer:
      'Penafian: Level CEFR dan rentang skor TOEFL ITP adalah perkiraan referensi untuk belajar mandiri, bukan sertifikasi resmi.',
  },
  dashboard: {
    welcome: 'Selamat datang kembali, {name}',
    subtitle: 'Lanjutkan latihan lintas {count} modul bahasa Inggris gratis.',
    subtitleEmpty: 'Lanjutkan latihan lintas kurikulum bahasa Inggris gratis.',
    rankTitle: 'Perkiraan peringkat bahasa Inggris',
    nextUp: 'Pelajaran berikutnya',
    nextUpInProgress: 'Anda sudah membuka modul ini. Selesaikan kuis mini untuk mencatat skor.',
    nextUpStart: 'Mulai dari modul ini, lalu selesaikan kuis mini 5 pertanyaan untuk memperbarui perkiraan peringkat Anda.',
    nextUpReview: 'Semua modul sudah selesai. Ulangi pelajaran mana pun agar kemampuan tetap terjaga.',
    loadingNextUp: 'Memuat pelajaran berikutnya',
    loadingNextUpText: 'Memuat pelajaran berikutnya...',
    completed: '{completed}/{total} selesai',
    noModules: 'Belum ada modul dimuat',
    loadingRank: 'Memuat peringkat bahasa Inggris',
    loadingRankText: 'Memuat peringkat bahasa Inggris...',
    profile: 'Profil',
    weightedScore: 'Skor berbobot',
    proficiencyLabel: 'Kemampuan keseluruhan kurikulum',
    disclaimer:
      'Penafian: Level CEFR dan rentang TOEFL ITP adalah perkiraan referensi untuk belajar mandiri, bukan sertifikasi resmi.',
    loadingTasks: 'Memuat tugas harian',
    loadingTasksText: 'Memuat tugas harian...',
    catalogTitle: 'Katalog pelajaran',
    catalogLoading: 'Memuat modul bahasa Inggris...',
    catalogCount: '{count} modul ditampilkan',
    catalogCountOne: '1 modul ditampilkan',
    catalogGroupCount: '{count} modul',
    catalogGroupCountOne: '1 modul',
    filterDifficulty: 'Filter pelajaran menurut level',
    filterSection: 'Filter pelajaran menurut bagian',
    emptyNoCoursesTitle: 'Belum ada pelajaran tersedia',
    emptyNoCoursesDescription:
      'Jalankan supabase/schema.sql dan supabase/seed.sql di proyek Supabase untuk memuat modul bahasa Inggris gratis.',
    emptySectionTitle: 'Belum ada modul {section} yang dimuat',
    emptySectionDescription:
      'Modul {section} belum ada di database yang terhubung. Jalankan supabase/schema.sql dan supabase/seed.sql di Supabase untuk memuat semua {total} modul, atau lihat {loaded} modul yang sudah tersedia.',
    missingSectionsNotice:
      'Saat ini hanya {loaded} modul yang dimuat. Bagian yang belum ada: {sections}. Jalankan supabase/schema.sql dan supabase/seed.sql di Supabase untuk memuat kurikulum lengkap {total} modul.',
    emptyFilterTitle: 'Tidak ada pelajaran yang cocok',
    emptyFilterDescription:
      'Reset filter bagian dan level untuk melihat semua modul bahasa Inggris gratis.',
    reloadCourses: 'Muat Ulang Pelajaran',
    showAllCourses: 'Tampilkan Semua',
  },
  courseCard: {
    notStarted: 'Belum Dimulai',
    inProgress: 'Sedang Berjalan',
    completed: 'Selesai',
    bestScore: 'Skor kuis terbaik',
    min: '{count} menit',
    openedHint: 'Pelajaran dibuka. Selesaikan kuis mini untuk mencatat skor.',
    noScore: 'Belum ada skor kuis tercatat.',
    review: 'Ulangi Pelajaran',
    continue: 'Lanjutkan Pelajaran',
    start: 'Mulai Pelajaran',
  },
  lesson: {
    back: 'Kembali ke Dashboard',
    minRead: '{count} menit baca',
    module: 'Modul {number}',
    previousBest: 'Skor terbaik sebelumnya: {score}%',
    outline: 'Kerangka pelajaran',
    outlineLabel: 'Kerangka pelajaran',
    startQuiz: 'Mulai Kuis Mini',
    viewLabel: 'Tampilan pelajaran',
    materialTab: '1. Materi Pelajaran',
    quizTab: '2. Kuis Mini ({count})',
    correct: 'Benar',
    incorrect: 'Salah',
    passageLabel: 'Teks bacaan',
    keyPointsLabel: 'Poin penting',
    vocabularyLabel: 'Kosakata penting',
    examplesLabel: 'Contoh',
    readyTitle: 'Siap menguji pemahaman Anda?',
    readyBody: 'Selesaikan {count} pertanyaan ingatan singkat untuk memperbarui skor CEFR.',
    disclaimer:
      'Level CEFR dan rentang TOEFL ITP adalah perkiraan referensi untuk belajar mandiri, bukan sertifikasi resmi.',
  },
  quiz: {
    savingLabel: 'Menyimpan skor kuis',
    savingText: 'Menyimpan skor kuis dan menghitung ulang peringkat...',
    saveError: 'Tidak bisa menyimpan skor kuis. Coba lagi.',
    retrySave: 'Simpan Ulang',
    summary: 'Ringkasan kuis',
    scored: 'Skor Anda',
    correctCount: '({correct}/{total} benar)',
    newBest: 'Rekor pribadi baru tercatat! Perkiraan peringkat bahasa Inggris Anda sudah dihitung ulang.',
    keptBest: 'Skor terbaik sebelumnya {score}% tetap dipakai.',
    updatedRank: 'Perkiraan peringkat terbaru',
    estimatedNote: 'Perkiraan referensi untuk belajar mandiri, bukan sertifikasi resmi.',
    tasksUpdated: 'Tugas harian diperbarui',
    nextLesson: 'Pelajaran Berikutnya',
    backToDashboard: 'Kembali ke Dashboard',
    retake: 'Ulangi Kuis',
    noQuestionsTitle: 'Belum ada pertanyaan kuis',
    noQuestionsDescription:
      'Pelajaran ini belum punya pertanyaan ingatan. Kembali ke Dashboard untuk melihat modul lain.',
    backToDashboardCta: 'Kembali ke Dashboard',
    questionOf: 'Pertanyaan {current} dari {total}',
    correctSoFar: '{count} benar',
    selectError: 'Pilih satu jawaban sebelum lanjut.',
    notQuite: 'Belum tepat',
    nextQuestion: 'Pertanyaan Berikutnya',
    viewSummary: 'Lihat Ringkasan Skor',
  },
  meta: {
    landingTitle: 'Graflow: Latihan Tata Bahasa Inggris Gratis',
    landingDescription:
      'Modul bahasa Inggris gratis untuk tata bahasa, membaca, kosakata, dan menulis dari A1 sampai C2 dengan kuis 5 pertanyaan serta perkiraan skor CEFR dan TOEFL ITP.',
    authTitle: 'Daftar atau Masuk | Graflow',
    authDescription:
      'Buat akun Graflow gratis untuk menyimpan progres pelajaran bahasa Inggris, skor kuis, tugas harian, dan perkiraan peringkat Anda.',
    dashboardTitle: 'Dashboard | Graflow',
    dashboardDescription:
      'Pantau progres pelajaran bahasa Inggris, tugas harian, dan perkiraan skor CEFR dan TOEFL ITP Anda.',
    lessonTitle: 'Pelajaran Bahasa Inggris | Graflow',
    lessonDescription:
      'Baca pelajaran bahasa Inggris singkat dan selesaikan kuis 5 pertanyaan di Graflow.',
  },
  app: {
    setupRequired: 'Perlu pengaturan: ',
    setupMissing:
      'Variabel lingkungan Supabase belum ada. Tambahkan VITE_SUPABASE_URL dan VITE_SUPABASE_ANON_KEY ke .env lalu restart npm run dev.',
    loadingSession: 'Memuat sesi',
    checkingSession: 'Memeriksa sesi...',
    loadingLesson: 'Memuat pelajaran',
    loadingLessonText: 'Memuat pelajaran...',
    genericLoadError: 'Tidak bisa memuat data belajar dari Supabase.',
    signOutError: 'Tidak bisa keluar sekarang.',
    saveStartError: 'Gagal menyimpan awal pelajaran.',
    signInRequired: 'Anda harus masuk untuk menyimpan skor kuis.',
    taskUpdateFailed: 'Kuis tersimpan, tetapi progres tugas harian tidak bisa diperbarui.',
    taskToggleError: 'Gagal memperbarui tugas.',
    reminderError: 'Gagal memperbarui pengaturan pengingat.',
    reminderTimeError: 'Gagal memperbarui waktu pengingat.',
  },
};

const COPY: Record<Language, Copy> = { en, id };

export type CopyType = Copy;

interface LanguageContextValue {
  language: Language;
  setLanguage: (language: Language) => void;
  copy: Copy;
}

const LanguageContext = createContext<LanguageContextValue | null>(null);

function readStoredLanguage(): Language {
  try {
    const stored = window.localStorage.getItem(STORAGE_KEY);
    if (stored === 'id' || stored === 'en') return stored;
  } catch {
    // Ignore storage access errors.
  }
  return 'en';
}

export function LanguageProvider({ children }: { children: ReactNode }) {
  const [language, setLanguageState] = useState<Language>(readStoredLanguage);

  const setLanguage = useCallback((next: Language) => {
    setLanguageState(next);
    try {
      window.localStorage.setItem(STORAGE_KEY, next);
    } catch {
      // Ignore storage access errors.
    }
  }, []);

  useEffect(() => {
    document.documentElement.lang = language === 'id' ? 'id' : 'en';
  }, [language]);

  const value = useMemo(
    () => ({ language, setLanguage, copy: COPY[language] }),
    [language, setLanguage]
  );

  return <LanguageContext.Provider value={value}>{children}</LanguageContext.Provider>;
}

export function useLanguage(): LanguageContextValue {
  const value = useContext(LanguageContext);
  if (!value) {
    throw new Error('useLanguage must be used inside LanguageProvider.');
  }
  return value;
}
