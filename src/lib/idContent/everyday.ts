import type { IdCourseTranslation } from './types';

export const ID_EVERYDAY: Record<string, IdCourseTranslation> = {
  'grammar-everyday-1': {
    title: 'Tata Bahasa Sehari-hari: Memesan Makanan & Minuman',
    description:
      'Memesan makanan dan minuman dengan sopan memakai would like, kata benda yang bisa dihitung, dan permintaan sederhana.',
    sections: {
      'Ordering at a Café': {
        heading: 'Memesan di Kafe',
        body: 'Gunakan "I would like" atau bentuk singkatnya "I’d like" untuk memesan dengan sopan. Letakkan item setelah frasa itu, lalu tambahkan ukuran atau tambahan. Gunakan "Can I have" untuk permintaan sederhana.',
        notes: {
          'I’d like a large iced tea, please.':
            'Gunakan would like untuk memesan saat itu. Like menunjukkan kesukaan umum.',
          'Can I have the chicken rice without chili?':
            'Setelah can, gunakan kata kerja dasar have, bukan having.',
          'Could we get two glasses of water?':
            'Gunakan bentuk jamak glasses setelah two.',
        },
      },
      'Countable and Uncountable Orders': {
        heading: 'Pesanan yang Bisa dan Tidak Bisa Dihitung',
        body: 'Beberapa item menu bisa dihitung (one sandwich, two sandwiches). Beberapa tidak bisa dihitung (rice, water, coffee). Gunakan a cup of, a bowl of, atau a bottle of untuk menghitung item yang tidak bisa dihitung.',
        notes: {
          'I’d like a bowl of soup and two sandwiches.':
            'Bentuk jamak dari sandwich adalah sandwiches.',
          'We need three cups of coffee.':
            'Hitung coffee melalui wadahnya: cups of coffee.',
          'She ordered a slice of chocolate cake.':
            'Gunakan a slice of sebelum makanan penutup.',
        },
      },
    },
    quiz: {
      'grammar-everyday-1-q1': {
        prompt: 'Kalimat mana yang memesan dengan sopan?',
        explanation: 'Gunakan would like (I’d like) untuk memesan dengan sopan.',
      },
      'grammar-everyday-1-q2': {
        prompt: 'Pilih pertanyaan yang benar: "___ I have a glass of orange juice?"',
        explanation: 'Can I have ... adalah cara sederhana dan sopan untuk meminta sesuatu.',
      },
      'grammar-everyday-1-q3': {
        prompt: 'Kalimat mana yang memakai bentuk jamak dengan benar?',
        explanation: 'Bentuk jamak dari sandwich adalah sandwiches.',
      },
      'grammar-everyday-1-q4': {
        prompt: 'Frasa mana yang menghitung coffee yang tidak bisa dihitung dengan benar?',
        explanation: 'Hitung coffee melalui wadahnya: cups of coffee.',
      },
      'grammar-everyday-1-q5': {
        prompt: 'Anda tidak ingin ada bawang di makanan Anda. Permintaan mana yang paling sopan?',
        explanation: 'Could I have ... without ... bersifat sopan dan jelas.',
      },
    },
  },
  'grammar-everyday-2': {
    title: 'Tata Bahasa Sehari-hari: Membuat Rencana & Undangan',
    description:
      'Membahas rencana akhir pekan, mengundang teman, dan menjadwalkan ulang dengan sopan memakai frasa waktu yang jelas.',
    sections: {
      'Fixed Plans with Present Continuous': {
        heading: 'Rencana Pasti dengan Present Continuous',
        body: 'Gunakan present continuous (am/is/are + verb-ing) untuk rencana yang sudah Anda atur, dengan keterangan waktu. Bentuk ini terdengar lebih pasti daripada will. Pasangkan dengan "on Saturday" atau "at seven".',
        notes: {
          'We are meeting at the station at six.':
            'Gunakan present continuous untuk rencana yang sudah diatur dengan waktu pasti, bukan present simple.',
          'She is having dinner with her sister tonight.':
            'Gunakan verb-ing setelah is.',
          'Are you coming to the study group tomorrow?':
            'Bentuk pertanyaan: Are + subjek + verb-ing.',
        },
      },
      'Invite, Accept, and Reschedule': {
        heading: 'Mengundang, Menerima, dan Menjadwalkan Ulang',
        body: 'Mengundang dengan "Would you like to..." atau "Do you want to...". Terima dengan "I’d love to". Untuk menjadwalkan ulang, ucapkan maaf dan tawarkan waktu baru.',
        notes: {
          'Would you like to join us for lunch on Friday?':
            'Gunakan to + kata kerja dasar setelah would you like.',
          'I’m sorry, I can’t make it. Could we move it to Sunday?':
            'Sebutkan masalahnya dengan sopan dan sarankan waktu baru dengan could we.',
          'Let’s meet in front of the library at five.':
            'Gunakan in front of untuk titik temu dan at untuk jam.',
        },
      },
    },
    quiz: {
      'grammar-everyday-2-q1': {
        prompt: 'Teman Anda bertanya tentang rencana yang sudah diatur. Kalimat mana yang terbaik?',
        explanation: 'Present continuous menggambarkan rencana pasti dengan waktu yang telah ditetapkan.',
      },
      'grammar-everyday-2-q2': {
        prompt: 'Kalimat mana yang merupakan undangan sopan?',
        explanation: 'Would you like to ... adalah cara sopan untuk mengundang seseorang.',
      },
      'grammar-everyday-2-q3': {
        prompt: 'Anda tidak bisa hadir di makan malam. Balasan mana yang terbaik?',
        explanation: 'Minta maaf singkat dan tawarkan waktu baru.',
      },
      'grammar-everyday-2-q4': {
        prompt: 'Pilih bentuk pertanyaan yang benar.',
        explanation: 'Bentuk pertanyaan: Are + subjek + verb-ing?',
      },
      'grammar-everyday-2-q5': {
        prompt: 'Kalimat mana yang memakai frasa waktu dengan benar?',
        explanation: 'Gunakan at untuk jam.',
      },
    },
  },
  'reading-everyday-1': {
    title: 'Membaca Sehari-hari: Rambu, Pengumuman & Pesan',
    description:
      'Membaca rambu kampus, pengumuman singkat, dan pesan chat untuk menemukan waktu, tempat, dan aturan.',
    sections: {
      'Read a Campus Notice': {
        heading: 'Membaca Pengumuman Kampus',
        body: 'Pengumuman singkat memberi tahu apa, di mana, dan kapan. Baca judulnya dulu, lalu cari waktu, tempat, dan satu tindakan yang harus Anda lakukan.',
        keyPoints: [
          'Perpustakaan utama tutup pukul 20.00 pada hari Jumat.',
          'Mahasiswa bisa mengembalikan buku di kotak pengembalian dekat pintu depan.',
          'Ruang belajar di lantai dua tetap buka sampai pukul 22.00.',
        ],
      },
      'Read a Chat Message': {
        heading: 'Membaca Pesan Chat',
        body: 'Pesan sering memakai bentuk singkat. Cari permintaannya dan waktunya. Jangan berhenti di baris pertama; detail penting sering ada di baris kedua.',
        keyPoints: [
          'Dina meninggalkan buku catatannya di ruang 204.',
          'Dia butuh seseorang untuk menyimpannya sampai pukul 5.',
          'Dia akan mengambilnya di kafe pukul 5.',
        ],
      },
    },
    quiz: {
      'reading-everyday-1-q1': {
        prompt: 'Kapan perpustakaan utama tutup pada hari Jumat?',
        explanation: 'Pengumuman menyebut perpustakaan utama tutup pukul 20.00 pada hari Jumat.',
      },
      'reading-everyday-1-q2': {
        prompt: 'Di mana mahasiswa bisa mengembalikan buku perpustakaan pada hari Jumat?',
        explanation: 'Pengumuman menyebut kotak pengembalian dekat pintu depan.',
      },
      'reading-everyday-1-q3': {
        prompt: 'Di mana Dina meninggalkan buku catatannya?',
        explanation: 'Dina menulis bahwa dia meninggalkannya di ruang 204.',
      },
      'reading-everyday-1-q4': {
        prompt: 'Mengapa Dina mengirim pesan itu?',
        explanation: 'Dia bertanya apakah ada yang bisa menyimpan buku catatannya sampai pukul 5.',
      },
      'reading-everyday-1-q5': {
        prompt: 'Jam berapa Dina akan datang ke kafe?',
        explanation: 'Dia bilang akan datang ke kafe pukul 5.',
      },
    },
  },
  'reading-everyday-2': {
    title: 'Membaca Sehari-hari: Pemesanan & Konfirmasi Perjalanan',
    description:
      'Menemukan jam keberangkatan, nomor kursi, harga, dan aturan pengembalian dana dalam konfirmasi perjalanan.',
    sections: {
      'Scan a Booking Confirmation': {
        heading: 'Memindai Konfirmasi Pemesanan',
        body: 'Konfirmasi memakai label seperti Date, Time, Seat, dan Status. Pindai label yang Anda butuhkan dulu, lalu baca nilainya di sebelahnya. Jangan membaca setiap baris secara berurutan.',
        keyPoints: [
          'Bus berangkat pukul 07.30 pada hari Sabtu, 18 Mei.',
          'Datang ke gerbang 30 menit lebih awal, yaitu pukul 07.00.',
          'Pengembalian dana hanya bisa dilakukan lebih dari 12 jam sebelum keberangkatan.',
        ],
      },
      'Compare Two Options': {
        heading: 'Membandingkan Dua Pilihan',
        body: 'Saat membandingkan pilihan, temukan kolom yang paling penting: harga, waktu, atau aturan. Dua pesan bisa terlihat mirip tetapi mengubah biaya atau tenggat.',
        keyPoints: [
          'Hotel A lebih mahal per malam dan punya masa pembatalan gratis yang lebih pendek.',
          'Hotel B lebih murah dan sudah termasuk sarapan.',
          'Hotel B butuh pemberitahuan 48 jam untuk pembatalan gratis.',
        ],
      },
    },
    quiz: {
      'reading-everyday-2-q1': {
        prompt: 'Jam berapa bus berangkat?',
        explanation: 'Konfirmasi mencantumkan waktu keberangkatan 07.30.',
      },
      'reading-everyday-2-q2': {
        prompt: 'Berapa nomor kursi penumpang?',
        explanation: 'Pemesanan menunjukkan Seat: 14C.',
      },
      'reading-everyday-2-q3': {
        prompt: 'Kapan penumpang harus tiba di gerbang?',
        explanation: 'Datang 30 menit sebelum 07.30, yaitu pukul 07.00.',
      },
      'reading-everyday-2-q4': {
        prompt: 'Pernyataan mana tentang pengembalian dana yang benar?',
        explanation:
          'Tiket tidak bisa dikembalikan kurang dari 12 jam sebelum perjalanan, jadi lebih dari 12 jam diperbolehkan.',
      },
      'reading-everyday-2-q5': {
        prompt: 'Hotel mana yang memberi sarapan gratis dan masa pembatalan gratis yang lebih panjang?',
        explanation:
          'Hotel B termasuk sarapan dan menawarkan pembatalan gratis sampai 48 jam sebelum kedatangan.',
      },
    },
  },
  'vocabulary-everyday-1': {
    title: 'Kata Sehari-hari: Makanan, Belanja & Harga',
    description:
      'Memakai kata sehari-hari untuk makanan, belanja bahan pokok, struk, dan membayar di kasir.',
    sections: {
      'At the Café and Food Stall': {
        heading: 'Di Kafe dan Warung Makan',
        body: 'Pelajari lima kata yang Anda dengar setiap hari saat membeli makanan atau minuman. Latih setiap kata dalam kalimat pendek.',
        keyPoints: [
          'Menu mencantumkan makanan dan minuman yang dijual toko.',
          'Struk adalah bukti kertas bahwa Anda sudah membayar.',
          'Kembalian adalah uang yang Anda terima saat membayar lebih dari harganya.',
          'Takeaway adalah makanan yang dibeli lalu dibawa pergi untuk dimakan di tempat lain.',
        ],
        vocabulary: {
          menu: 'daftar makanan dan minuman yang dijual toko atau kafe',
          order: 'meminta makanan atau minuman; juga makanan yang Anda pesan',
          receipt: 'kertas kecil yang menunjukkan Anda sudah membayar',
          change: 'uang yang Anda terima saat membayar lebih dari harganya',
          takeaway: 'makanan yang dibeli lalu dibawa pergi untuk dimakan di tempat lain',
        },
      },
      'Use the Words in Daily Sentences': {
        heading: 'Memakai Kata dalam Kalimat Sehari-hari',
        body: 'Pilih kata yang cocok dengan kalimat dan situasinya. Baca kata di sekitar bagian kosong untuk petunjuk tentang uang atau makanan.',
        notes: {
          'Can I see the menu, please?':
            'Menu menunjukkan daftar makanan; Anda membacanya sebelum memesan.',
          'Keep the receipt in case you need to return the item.':
            'Struk adalah bukti pembelian; change hanya uang yang dikembalikan.',
          'The cashier gave me the wrong change.':
            'Change adalah uang yang dikembalikan setelah Anda membayar.',
        },
      },
    },
    quiz: {
      'vocabulary-everyday-1-q1': {
        prompt: 'Apa itu receipt?',
        explanation: 'Receipt adalah bukti kertas bahwa Anda sudah membayar.',
      },
      'vocabulary-everyday-1-q2': {
        prompt: 'Pilih kata terbaik: "Can I see the ___, please? I want to check the prices."',
        explanation: 'Anda membaca menu untuk memeriksa harga makanan sebelum memesan.',
      },
      'vocabulary-everyday-1-q3': {
        prompt: 'Apa nama uang yang Anda terima kembali?',
        explanation: 'Change adalah uang yang dikembalikan saat Anda membayar lebih dari harganya.',
      },
      'vocabulary-everyday-1-q4': {
        prompt: 'Kalimat mana yang memakai "takeaway" secara alami?',
        explanation: 'Takeaway adalah makanan yang dibawa pergi untuk dimakan di tempat lain.',
      },
      'vocabulary-everyday-1-q5': {
        prompt: 'Pilih kata terbaik: "The ___ gave me my change."',
        explanation: 'Kasir menangani pembayaran dan mengembalikan uang Anda.',
      },
    },
  },
  'vocabulary-everyday-2': {
    title: 'Kata Sehari-hari: Janji Temu, Email & Obrolan Kantor',
    description:
      'Mempelajari kata untuk jadwal, penjadwalan ulang, tenggat, dan tindak lanjut yang sopan di kerja dan kampus.',
    sections: {
      'Word Bank for Busy Days': {
        heading: 'Bank Kata untuk Hari Sibuk',
        body: 'Kata-kata ini muncul di email, grup chat, dan formulir janji temu. Baca setiap makna dan kalimat contohnya.',
        keyPoints: [
          'Janji temu (appointment) adalah waktu yang sudah disepakati untuk bertemu seseorang.',
          'Menjadwalkan ulang (reschedule) berarti mengubah pertemuan ke waktu baru.',
          'Tenggat (deadline) adalah hari atau waktu terakhir untuk menyelesaikan tugas.',
          'Menindaklanjuti (follow up) berarti memeriksa lagi setelah pesan pertama.',
        ],
        vocabulary: {
          appointment: 'waktu dan tempat yang sudah disepakati untuk bertemu seseorang',
          reschedule: 'mengubah waktu yang sudah direncanakan ke waktu baru',
          deadline: 'waktu atau hari terakhir untuk menyelesaikan sesuatu',
          'follow up': 'memeriksa lagi setelah pesan sebelumnya',
          confirmation: 'pesan yang menyatakan pemesanan atau permintaan diterima',
        },
      },
      'Choose the Accurate Word': {
        heading: 'Pilih Kata yang Tepat',
        body: 'Beberapa kata kerja terlihat mirip tetapi punya fungsi berbeda. Cocokkan kata dengan situasinya: waktu untuk bertemu, waktu untuk menyelesaikan, atau balasan yang masih Anda tunggu.',
        notes: {
          'I have a dentist appointment at four.':
            'Appointment adalah waktu pertemuan, bukan tenggat tugas.',
          'Can we reschedule the meeting to Friday?':
            'Reschedule berarti memindahkan pertemuan ke waktu baru.',
          'Please send a confirmation after you receive my payment.':
            'Confirmation menyatakan bahwa pemesanan atau pembayaran diterima.',
        },
      },
    },
    quiz: {
      'vocabulary-everyday-2-q1': {
        prompt: 'Kata mana yang berarti hari atau waktu terakhir untuk menyelesaikan tugas?',
        explanation: 'Deadline adalah waktu atau hari terakhir untuk menyelesaikan sesuatu.',
      },
      'vocabulary-everyday-2-q2': {
        prompt: 'Pilih kata terbaik: "I need to ___ our lunch to Monday because I have class."',
        explanation: 'Reschedule berarti mengubah waktu yang direncanakan ke waktu baru.',
      },
      'vocabulary-everyday-2-q3': {
        prompt: 'Dosen Anda belum membalas email Anda. Apa yang sebaiknya Anda lakukan?',
        explanation: 'Follow up berarti memeriksa lagi dengan sopan setelah pesan sebelumnya.',
      },
      'vocabulary-everyday-2-q4': {
        prompt: 'Apa itu appointment?',
        explanation: 'Appointment adalah waktu dan tempat yang sudah disepakati untuk bertemu seseorang.',
      },
      'vocabulary-everyday-2-q5': {
        prompt: 'Pilih kata terbaik: "The hotel sent a ___ to show my booking was accepted."',
        explanation: 'Confirmation menyatakan pemesanan atau permintaan diterima.',
      },
    },
  },
  'writing-everyday-1': {
    title: 'Menulis Sehari-hari: Chat & Catatan Singkat',
    description:
      'Menulis pesan singkat, pengingat, dan catatan yang jelas dan cepat dipahami teman serta teman sekelas.',
    sections: {
      'A Short Message Needs One Idea': {
        heading: 'Pesan Singkat Butuh Satu Gagasan',
        body: 'Pesan singkat yang baik menyebut siapa, apa, dan kapan dalam dua atau tiga baris. Letakkan permintaan di kalimat pertama agar pembaca tidak perlu mencarinya.',
        keyPoints: [
          'Mulai dengan permintaan atau kabarnya.',
          'Tambahkan satu waktu atau tempat yang jelas.',
          'Akhiri dengan pertanyaan atau ucapan terima kasih sederhana.',
        ],
        notes: {
          'Hi Rani, I will be 15 minutes late. Please start the group meeting without me.':
            'Pesan yang benar memberi fakta penting dan tindakan yang harus dilakukan Rani.',
          'Reminder: bring your student card to the library at 3.':
            'Pengingat yang jelas menyebut benda, tempat, dan waktunya.',
        },
      },
      'Write a Note That Says What to Do': {
        heading: 'Menulis Catatan yang Menyebut Apa yang Harus Dilakukan',
        body: 'Catatan yang ditinggalkan di meja atau pintu harus memberi tahu pembaca persis apa yang terjadi dan apa yang harus dilakukan berikutnya. Gunakan kalimat pendek dan satu tindakan.',
        notes: {
          'The water is finished. Please buy two bottles on your way home.':
            'Kalimat kedua menyebut bendanya dan jumlahnya.',
          'I borrowed your calculator for the quiz. You can take it back from my desk.':
            'Nyatakan faktanya dan cara pembaca mengambil kembali bendanya.',
        },
      },
    },
    quiz: {
      'writing-everyday-1-q1': {
        prompt: 'Pesan mana yang paling jelas?',
        explanation: 'Pesan itu memberi fakta penting dan tindakan yang harus dilakukan pembaca.',
      },
      'writing-everyday-1-q2': {
        prompt: 'Apa yang harus muncul pertama dalam pengingat singkat?',
        explanation: 'Letakkan permintaan atau fakta penting di awal agar langsung terlihat.',
      },
      'writing-everyday-1-q3': {
        prompt: 'Catatan mana yang memberi tahu pembaca apa yang harus dilakukan berikutnya?',
        explanation: 'Catatan itu menyebut bendanya dan meminta tindakan yang jelas.',
      },
      'writing-everyday-1-q4': {
        prompt: 'Pengingat mana yang menyebut benda, tempat, dan waktu?',
        explanation: 'Pengingat itu menyebut kartu mahasiswa, perpustakaan, dan pukul 3.',
      },
      'writing-everyday-1-q5': {
        prompt: 'Anda meminjam payung teman. Pesan mana yang paling jelas?',
        explanation: 'Pesan itu menyatakan fakta dan kapan teman Anda akan menerima payungnya kembali.',
      },
    },
  },
  'writing-everyday-2': {
    title: 'Menulis Sehari-hari: Email & Permintaan',
    description:
      'Menulis email sopan untuk meminta bantuan, memesan ruangan, atau mengubah rencana dengan baris subjek yang jelas.',
    sections: {
      'Subject Line, Greeting, Request': {
        heading: 'Baris Subjek, Salam, Permintaan',
        body: 'Email yang jelas memiliki baris subjek singkat, salam sopan, dan satu permintaan yang jelas. Sebutkan alasannya secara singkat, lalu sampaikan apa yang Anda butuhkan dan kapan. Tutup dengan ucapan terima kasih.',
        keyPoints: [
          'Subjek: sebutkan topiknya dalam beberapa kata.',
          'Salam: gunakan Dear Ms. Putri atau Hello Professor, lalu namanya.',
          'Permintaan: satu tindakan jelas dengan tenggat.',
          'Penutup: ucapkan terima kasih dan tulis nama Anda.',
        ],
        notes: {
          'Subject: Request to move Friday consultation\nDear Ms. Putri,\nI have a class conflict this Friday. Could I move our consultation to Monday at 10 a.m.? Thank you for your understanding.\nBest regards,\nAlya':
            'Email yang benar memberi topik yang jelas, alasannya, dan waktu baru dengan nada sopan.',
          'Subject: Booking a study room on Saturday\nHello Library Desk,\nCould we book room 3 for four students on Saturday from 9 to 11 a.m.? Please confirm if the room is free.\nThank you,\nBima':
            'Gunakan could we dan please agar permintaan sopan dan mudah diterima.',
        },
      },
      'Make a Request Polite and Clear': {
        heading: 'Buat Permintaan Sopan dan Jelas',
        body: 'Pilih frasa sopan seperti Could you please... atau Would it be possible to.... Hindari perintah langsung. Selalu sertakan tanggal, waktu, dan apa yang Anda ingin pembaca lakukan.',
        notes: {
          'Would it be possible to extend the deadline to Wednesday?':
            'Bertanya dengan would it be possible terdengar sopan dan memberi ruang untuk dibalas.',
          'Could you please confirm my booking for two seats on 18 May?':
            'Sebutkan pemesanan yang dimaksud dan tambahkan please agar nada tetap sopan.',
        },
      },
    },
    quiz: {
      'writing-everyday-2-q1': {
        prompt: 'Apa baris subjek terbaik untuk email yang meminta memindahkan konsultasi?',
        explanation: 'Baris subjek harus menyebut topiknya dalam beberapa kata yang jelas.',
      },
      'writing-everyday-2-q2': {
        prompt: 'Permintaan mana yang paling sopan?',
        explanation: 'Could you please ... membuat permintaan menjadi sopan.',
      },
      'writing-everyday-2-q3': {
        prompt: 'Email mana yang paling jelas untuk dosen?',
        explanation: 'Email itu menyatakan permintaan, waktu baru yang spesifik, dan alasannya.',
      },
      'writing-everyday-2-q4': {
        prompt: 'Frasa mana yang membuat permintaan sopan?',
        explanation: 'Would it be possible to ... adalah cara sopan untuk meminta.',
      },
      'writing-everyday-2-q5': {
        prompt: 'Detail apa yang harus ada dalam email pemesanan?',
        explanation: 'Permintaan pemesanan membutuhkan tanggal, waktu, dan tindakan yang jelas.',
      },
    },
  },
};
