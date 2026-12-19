/// Semua teks yang dilihat pengguna. Bahasa Indonesia sederhana untuk anak.
abstract final class AppStrings {
  static const String appTitle = 'Jelajah Kisah';

  // Profil
  static const String profileTitle = 'Siapa yang mau membaca?';
  static const String startReading = 'Mulai';

  // Tab bawah (BRD-05)
  static const String tabMap = 'Peta';
  static const String tabLibrary = 'Rak Buku';
  static const String tabCollection = 'Koleksi';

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

  // Pesan error yang menenangkan, tanpa detail teknis
  static const String errorGeneric = 'Ups, ada yang belum siap. Coba lagi, ya.';
  static const String errorStoryLoad =
      'Cerita ini belum bisa dibuka. Coba cerita lain dulu, ya.';
  static const String retry = 'Coba lagi';
}
