/// Semua teks yang dilihat pengguna. Bahasa Indonesia sederhana untuk anak.
abstract final class AppStrings {
  static const String appTitle = 'Jelajah Kisah';

  // Profil (PRO-01, PRO-02)
  static const String profileTitle = 'Siapa yang mau membaca?';
  static const String startReading = 'Mulai';
  static const String profileAdd = 'Tambah teman baru';
  static const String profileFull = 'Sudah ada 6 profil. Pilih salah satu, ya.';
  static const String profileSwitch = 'Ganti pembaca';
  static const String profileNewTitle = 'Buat profil baru';
  static const String profileNickname = 'Siapa nama panggilanmu?';
  static const String profileNicknameHint = 'Nama panggilan';
  static const String profileAvatar = 'Pilih gambar dirimu';
  static String profileAvatarLabel(int n) => 'Gambar $n';
  static const String profileGrade = 'Kamu kelas berapa?';
  static const String gradeKindergarten = 'TK';
  static String gradeLabel(int grade) =>
      grade == 0 ? gradeKindergarten : 'Kelas $grade';
  static const String profileSave = 'Simpan';
  static const String profileCancel = 'Batal';
  static String profileSelect(String nickname) => 'Pilih $nickname';

  // Tab bawah (BRD-05)
  static const String tabMap = 'Peta';
  static const String tabLibrary = 'Rak Buku';
  static const String tabCollection = 'Koleksi';

  // Peta, provinsi, detail cerita (BRD-01, BRD-03)
  static const String mapTitle = 'Peta Nusantara';
  static const String mapIntro = 'Ketuk provinsi untuk melihat ceritanya.';
  static const String mapIllustration = 'Peta Indonesia';
  static const String mapEmpty = 'Belum ada cerita di peta.';
  static String provinceDone(String name) => '$name, sudah dijelajahi';
  static String provinceNotYet(String name) => '$name, belum dijelajahi';
  static const String provinceDoneBadge = 'Sudah dijelajahi';
  static const String provinceEmpty = 'Belum ada cerita di provinsi ini.';
  static const String challenge = 'Tantangan';
  static String levelLabel(String code) => 'Jenjang $code';
  static String durationLabel(int minutes) => '$minutes menit';
  static const String storyDone = 'Sudah selesai';
  static const String storyChooseMode = 'Mau dibaca bagaimana?';
  static const String storyContinue = 'Lanjutkan membaca';
  static const String storyCover = 'Sampul cerita';

  // Rak Buku
  static const String libraryContinue = 'Lanjutkan membaca';
  static const String libraryFinished = 'Sudah selesai';
  static const String libraryEmpty =
      'Rak Bukumu masih kosong. Pilih cerita di peta, yuk!';
  static const String libraryNoneInProgress = 'Belum ada cerita yang sedang dibaca.';
  static const String libraryNoneFinished = 'Belum ada cerita yang selesai.';
  static const String listen = 'Dengarkan';

  // Isi sementara layar yang belum dibuat
  static const String comingSoon = 'Sebentar lagi ada di sini.';

  // Pembaca
  static const String readerNext = 'Lanjut';
  static const String readerBack = 'Kembali';
  static const String readerClose = 'Tutup cerita';
  static const String readerToQuiz = 'Main kuis';
  static const String readerTheEnd = 'Tamat';
  static const String readerIllustration = 'Gambar cerita';
  static const String readerLoading = 'Membuka cerita...';
  static const String backToMap = 'Kembali ke peta';

  // Narasi dan pengaturan baca (BCA-01, BCA-02, BCA-07)
  static const String narrationPlay = 'Putar suara';
  static const String narrationPause = 'Jeda suara';
  static const String narrationReplay = 'Ulangi suara';
  static const String narrationFailed =
      'Suaranya belum bisa diputar. Kamu bisa baca sendiri, ya.';
  static const String ttsUnavailable =
      'Suara pembaca belum ada di HP ini. Kamu bisa baca sendiri, ya.';
  static const String settingsOpen = 'Pengaturan baca';
  static const String settingsMode = 'Cara membaca';
  static const String modeReadAloud = 'Dibacakan';
  static const String modeSelfRead = 'Baca sendiri';
  static const String settingsFontSize = 'Ukuran huruf';
  static const String fontNormal = 'Biasa';
  static const String fontLarge = 'Besar';
  static const String fontLarger = 'Lebih besar';
  static const String settingsSpeed = 'Kecepatan suara';
  static const String speedSlow = '0,75x';
  static const String speedNormal = '1x';
  static const String speedFast = '1,25x';

  // Kamus sentuh dan hotspot (BCA-03, BCA-04)
  static const String dictionaryListen = 'Dengar';
  static const String hotspotLabel = 'Sentuh gambar ini';

  // Kuis (KUI-01 s.d. KUI-03). Tanpa kata "Salah" (D-006).
  static const String quizTitle = 'Kuis';
  static String quizProgress(int current, int total) => 'Soal $current dari $total';
  static const String quizListen = 'Dengarkan soal';
  static const String quizCorrect = 'Hebat! Jawabanmu tepat.';
  static const String quizTryAgain = 'Hmm, belum tepat. Ayo coba sekali lagi.';
  static const String quizRevealIntro = 'Jawabannya adalah';
  static const String quizRevealEncourage = 'Kamu sudah berusaha. Hebat!';
  static const String quizThanks = 'Terima kasih sudah bercerita!';
  static const String quizHint = 'Lihat halaman petunjuk';
  static const String quizNext = 'Soal berikutnya';
  static const String quizFinish = 'Lihat hadiah';
  static const String quizAlreadyTried = 'Sudah dicoba';
  static const String quizRightAnswer = 'Jawaban yang tepat';

  // Hadiah dan Koleksi (KOL-01)
  static const String rewardTitle = 'Kamu dapat kartu tokoh!';
  static const String rewardAlreadyOwned = 'Kartu ini sudah ada di koleksimu';
  static const String rewardNotYet = 'Selesaikan kuisnya dulu untuk mendapat kartu.';
  static const String rewardToCollection = 'Lihat koleksi';
  static const String rewardReadAgain = 'Baca lagi';
  static const String collectionEmpty =
      'Belum ada kartu. Selesaikan cerita dan kuisnya untuk mendapat kartu tokoh.';
  static const String collectionLocked = 'Belum didapat';

  // Mini-game urutkan kejadian (BCA-06)
  static const String sequenceTitle = 'Ayo urutkan!';
  static const String sequenceClose = 'Kembali ke cerita';
  static const String sequenceListen = 'Dengarkan perintah';
  static const String sequenceDone = 'Hebat! Urutannya sudah tepat.';
  static const String sequenceContinue = 'Lanjut membaca';
  static const String sequenceHint = 'Coba kartu ini';
  static String sequencePlaced(String label, int number) => '$label, nomor $number';

  // Pesan error yang menenangkan, tanpa detail teknis
  static const String errorGeneric = 'Ups, ada yang belum siap. Coba lagi, ya.';
  static const String errorStoryLoad =
      'Cerita ini belum bisa dibuka. Coba cerita lain dulu, ya.';
  static const String retry = 'Coba lagi';
}
