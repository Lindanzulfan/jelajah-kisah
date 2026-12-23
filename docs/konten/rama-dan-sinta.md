# Rama dan Sinta

Naskah ini adalah draf. Isinya belum lolos tinjauan pedagogi dan tinjauan budaya.

Sumber data aplikasi: `assets/stories/rama-dan-sinta/story.json` dan `quiz.json`. Jika naskah di sini berbeda dengan file JSON, file JSON yang berlaku.

| | |
|---|---|
| ID | `rama-dan-sinta` |
| Provinsi | Bali |
| Jenjang | C (Pembaca Semenjana, kelas 4–6) |
| Halaman | 18 total. Setiap jalur 16 halaman, dan semua jalur bertemu lagi sebelum akhir yang sama. |
| Perkiraan durasi | 15 menit |
| Kartu tokoh | Hanoman (`hanoman`) |
| Narasi | TTS bahasa Indonesia (belum ada rekaman) |
| Versi cerita | Kisah Ramayana. Aslinya dari India, lalu dikenal di Nusantara lewat Kakawin Ramayana berbahasa Jawa Kuno, relief Candi Prambanan, wayang, Sendratari Ramayana, dan Tari Kecak di Bali. Nama tokoh mengikuti versi Jawa dan Bali. |

## Catatan untuk Peninjau

1. Ramayana berasal dari India (karya Walmiki), bukan cerita rakyat asli Nusantara. Naskah menjelaskannya di p16. Pemilik proyek perlu memutuskan apakah kisah ini masuk koleksi cerita Nusantara.
2. Provinsi: dipasang di Bali karena Ramayana hidup dalam Tari Kecak dan wayang Bali, dan supaya pin peta tersebar. Pilihan lain: Jawa Tengah atau DI Yogyakarta (relief Candi Prambanan dan Sendratari Ramayana).
3. Cabang di p09 adalah cabang sudut pandang: mengikuti Hanoman ke Alengka atau Rama membangun jembatan. Keduanya sesuai kisah aslinya dan bertemu lagi di p12, jadi cerita hanya punya satu akhir.
4. Alasan pengasingan Rama diringkas menjadi 'sebuah janji yang pernah dibuat ayahnya'. Kisah Sugriwa dan Subali tidak diceritakan.
5. Lingkaran sakti Laksmana mengikuti versi yang dikenal di Indonesia.
6. Bagian Sinta membuktikan kesuciannya di dalam api (Sinta Obong) tidak dimasukkan. Peninjau perlu memutuskan apakah bagian ini perlu ada.
7. Kekalahan Rahwana diringkas. Dalam wayang Jawa, Rahwana tidak bisa mati dan akhirnya dihimpit gunung oleh Hanoman.
8. Ilustrasi sebaiknya memakai gaya wayang atau seni Bali. Perlu dicek peninjau dari Bali.

## Naskah per Halaman

Kata **tebal** bisa diketuk anak untuk membuka kamus. Zona hotspot memakai pecahan 0–1 dari lebar (x) dan tinggi (y) gambar, dihitung dari kiri atas. Ilustrator perlu meletakkan objek hotspot di dalam zona itu.

### p01

Dahulu kala, di Kerajaan Ayodya, hiduplah seorang pangeran yang bijaksana bernama Rama. Ia menikah dengan Dewi Sinta, seorang putri yang cantik dan baik hati. Rakyat Ayodya sangat menyayangi mereka. Rama memiliki seorang adik yang setia bernama Laksmana. Karena sebuah janji yang pernah dibuat ayahnya, Rama harus meninggalkan istana dan tinggal di hutan selama empat belas tahun. Sinta dan Laksmana memilih ikut menemaninya.

- **Ilustrasi `img/p01.webp`:** Rama, Sinta, dan Laksmana berjalan meninggalkan gerbang istana Ayodya menuju hutan. Pakaian bergaya wayang Bali dan Jawa.

### p02

Di hutan, mereka tinggal di sebuah pondok sederhana. Mereka hidup tenang di antara pepohonan dan suara burung. Sementara itu, di seberang lautan, ada sebuah kerajaan bernama Alengka. Rajanya adalah Rahwana, raksasa sakti yang juga disebut Dasamuka karena memiliki sepuluh wajah. Rahwana mendengar tentang kecantikan Sinta dan ingin menjadikannya istri. Ia pun menyusun rencana jahat. Ia menyuruh pengikutnya, raksasa bernama Marica, untuk menyamar menjadi seekor kijang.

- **Ilustrasi `img/p02.webp`:** Kiri: pondok di hutan. Kanan, di seberang laut: istana Alengka dan Rahwana bermahkota dengan sepuluh wajah bergaya wayang, tidak menakutkan berlebihan.

### p03

Suatu pagi, Sinta melihat seekor kijang yang sangat indah di dekat pondok. Bulunya berkilauan seperti emas. Kijang itu melompat-lompat dengan lincah di antara semak-semak. Itulah Kijang **Kencana,** jelmaan Marica. "Kakanda Rama, tangkaplah kijang itu untukku," pinta Sinta. Rama tidak tega menolak permintaan istrinya. Ia mengambil busur dan anak panahnya. Sebelum pergi, ia berpesan kepada Laksmana, "Jagalah Sinta baik-baik. Jangan tinggalkan dia sendirian."

- **Ilustrasi `img/p03.webp`:** Kijang Kencana berkilau di tengah, di antara pepohonan. Sinta menunjuk dengan gembira. Rama mengambil busur.
- **Hotspot:** Kijang Kencana di tengah (x 0.35–0.65, y 0.30–0.75), memutar `audio/sfx-kilau.m4a`.

### p04

Rama mengejar kijang itu jauh ke dalam hutan. Kijang itu sangat lincah dan sulit ditangkap. Setiap kali Rama mendekat, kijang itu melompat menjauh. Akhirnya, Rama memanahnya. Seketika, kijang itu berubah kembali menjadi raksasa. Sebelum kalah, raksasa itu berteriak menirukan suara Rama, "Tolong, Laksmana! Tolong aku!" Di pondok, Sinta mendengar teriakan itu dan sangat cemas. Ia memaksa Laksmana untuk segera menolong Rama.

- **Ilustrasi `img/p04.webp`:** Hutan lebat. Rama menarik busur ke arah kijang yang mulai berubah wujud. Di sudut kecil, Sinta mendengar dengan cemas.

### p05

Laksmana sebenarnya yakin bahwa Rama tidak mungkin kalah. Namun, Sinta terus mendesaknya. "Cepatlah, Laksmana! Kakanda Rama dalam bahaya!" seru Sinta. Sebelum pergi, Laksmana membuat sebuah lingkaran sakti di sekeliling pondok. "Kakak, jangan keluar dari lingkaran ini. Selama berada di dalamnya, Kakak akan aman," pesannya. Setelah itu, Laksmana pergi mencari Rama. Ia berlari secepat mungkin ke dalam hutan. Kini Sinta tinggal sendirian di dalam pondok, dikelilingi hutan yang sunyi.

- **Ilustrasi `img/p05.webp`:** Laksmana menggoreskan lingkaran bercahaya di tanah sekeliling pondok. Sinta berdiri di ambang pintu.

### p06

Tak lama kemudian, datanglah seorang pertapa tua yang tampak lemah. Ia berdiri di luar lingkaran dan meminta sedikit makanan. Sinta merasa kasihan. Pertapa itu tampak lapar dan sangat lelah. Sinta lupa pada pesan Laksmana dan melangkah keluar lingkaran untuk memberinya makanan. Seketika, pertapa itu berubah menjadi Rahwana! Rahwana langsung **menculik** Sinta dan membawanya terbang menuju Alengka. Sinta menjerit meminta tolong. Jeritannya terdengar sampai jauh.

- **Ilustrasi `img/p06.webp`:** Pertapa tua membungkuk di luar lingkaran bercahaya. Sinta melangkah keluar membawa makanan. Bayangan Rahwana samar di belakang pertapa.

### p07

Di angkasa, seekor burung tua yang gagah bernama Jatayu mendengar jeritan Sinta. Jatayu adalah sahabat ayah Rama. Ia segera terbang mengejar Rahwana dan menyerangnya dengan paruh dan cakarnya yang tajam. Mereka bertarung dengan sengit di udara. Bulu-bulu Jatayu berhamburan, tetapi ia terus melawan. Namun, Rahwana terlalu kuat. Jatayu terluka parah dan jatuh ke tanah. Rahwana pun melanjutkan perjalanannya ke Alengka. Sinta hanya bisa menangis.

- **Ilustrasi `img/p07.webp`:** Langit biru. Jatayu, burung besar berbulu cokelat keemasan, terbang menghadang Rahwana di kanan atas. Tidak menampilkan darah.
- **Hotspot:** Jatayu di kanan atas (x 0.50–0.95, y 0.00–0.45), memutar `audio/sfx-elang.m4a`.

### p08

Rama dan Laksmana kembali ke pondok, tetapi Sinta sudah tidak ada. Mereka sangat sedih dan mencarinya ke mana-mana. Rama memanggil nama Sinta berkali-kali, tetapi tidak ada jawaban. Di tengah hutan, mereka menemukan Jatayu yang terluka parah. Dengan suara lemah, Jatayu bercerita, "Rahwana membawa Sinta ke Alengka." Setelah menyampaikan pesan itu, Jatayu mengembuskan napas terakhirnya. Rama sangat berterima kasih atas keberanian Jatayu. Ia tidak akan pernah melupakan jasanya.

- **Ilustrasi `img/p08.webp`:** Rama berlutut di samping Jatayu yang berbaring lemah di bawah pohon. Laksmana menunduk sedih.

### p09

Dalam perjalanan mencari Sinta, Rama bertemu dengan Sugriwa, raja bangsa kera. Rama menolong Sugriwa merebut kembali kerajaannya. Sebagai balasan, Sugriwa dan pasukan keranya berjanji membantu Rama. Ribuan kera siap berangkat bersama Rama. Salah satu anggota pasukan itu adalah Hanoman, kera putih yang sangat sakti. Hanoman bisa melompat sangat jauh, bahkan terbang. Rama **mengutus** Hanoman pergi ke Alengka untuk mencari Sinta. Sementara itu, Rama dan pasukan kera berangkat menuju pantai.

- **Ilustrasi `img/p09.webp`:** Rama dan Sugriwa berjabat tangan. Hanoman, kera putih yang gagah, berlutut siap menerima tugas. Pasukan kera di belakang.
- **Pilihan cabang:** "Siapa yang ingin kamu ikuti?"
  - Hanoman ke Alengka → `p10a`
  - Rama dan pasukan kera → `p10b`

### p10a (jalur Hanoman)

Hanoman melompat tinggi dan terbang melintasi lautan yang luas. Ia tiba di Alengka saat malam hari. Istana Alengka sangat megah dan dijaga banyak prajurit. Diam-diam, ia mencari Sinta di setiap sudut istana. Akhirnya, ia menemukan Sinta di sebuah taman bernama Taman Argasoka. Sinta tampak sedih, tetapi ia tetap setia menunggu Rama. Hanoman memperlihatkan cincin pemberian Rama sebagai tanda bahwa ia adalah utusan Rama.

- **Ilustrasi `img/p10a.webp`:** Malam di Taman Argasoka. Hanoman bertengger di dahan pohon di kanan, memperlihatkan cincin kepada Sinta yang duduk di bawah.
- **Hotspot:** Hanoman di dahan pohon di kanan, animasi melompat (x 0.55–0.95, y 0.10–0.65), memutar `anim/hanoman.riv`.

### p11a (jalur Hanoman)

Sinta sangat gembira mendengar kabar dari Rama. Namun, sebelum Hanoman pergi, para prajurit Alengka menangkapnya. Rahwana memerintahkan agar ekor Hanoman dibakar. Para prajurit pun menyalakan api di ujung ekornya. Bukannya takut, Hanoman justru melompat dari satu atap ke atap lain dengan ekornya yang menyala. Api pun menyebar ke banyak bangunan di Alengka. Para raksasa berlarian memadamkan api. Setelah itu, Hanoman terbang kembali untuk melaporkan semuanya kepada Rama.

- **Ilustrasi `img/p11a.webp`:** Hanoman melompat di atas atap-atap istana Alengka dengan ekor menyala. Tidak menampilkan orang terluka.
- **Hotspot:** Hanoman dengan ekor menyala di tengah atas (x 0.25–0.75, y 0.15–0.65), memutar `audio/sfx-api.m4a`.
- **Jalur ini bergabung lagi** di `p12`.

### p10b (jalur Rama)

Rama dan pasukan kera tiba di tepi laut. Di seberang laut itulah Kerajaan Alengka berada. Namun, tidak ada perahu yang cukup untuk membawa semua pasukan. Rama lalu memerintahkan pasukan kera untuk membangun sebuah jembatan. Ribuan kera bekerja bersama-sama. Tidak ada yang mengeluh, walaupun pekerjaan itu sangat berat. Mereka mengangkat batu-batu besar dan menyusunnya di atas laut, satu demi satu, siang dan malam.

- **Ilustrasi `img/p10b.webp`:** Pantai luas. Ribuan kera mengangkat dan menyusun batu menjadi jembatan yang memanjang ke laut di kanan.
- **Hotspot:** jembatan batu di kanan bawah (x 0.45–0.95, y 0.40–0.90), memutar `audio/sfx-batu-air.m4a`.

### p11b (jalur Rama)

Jembatan batu itu semakin panjang hingga mencapai Alengka. Pasukan kera bersorak gembira melihat hasil kerja mereka. Sementara itu, Hanoman kembali dari Alengka. Ia melapor bahwa Sinta selamat dan tetap setia menunggu. Hanoman juga bercerita bahwa ia telah membakar sebagian Alengka setelah ekornya dibakar oleh prajurit Rahwana. Rama lega mendengarnya. Ia memuji keberanian dan kecerdikan Hanoman. "Saatnya kita menjemput Sinta," katanya kepada seluruh pasukan.

- **Ilustrasi `img/p11b.webp`:** Hanoman mendarat di depan Rama dan melapor. Di belakang, jembatan batu panjang membentang ke cakrawala.
- **Jalur ini bergabung lagi** di `p12`.

### p12

Rama dan pasukan kera menyeberangi jembatan batu yang mereka bangun di atas laut. Akhirnya, mereka tiba di Alengka. Rahwana mengerahkan seluruh prajurit raksasanya. Suara genderang perang terdengar di mana-mana. Perang besar pun terjadi. Pasukan kera bertempur dengan gagah berani melawan para raksasa. Hanoman, Sugriwa, dan Laksmana berada di barisan terdepan. Mereka saling melindungi satu sama lain. Pertempuran berlangsung berhari-hari, dan kedua pihak tidak mau menyerah.

- **Ilustrasi `img/p12.webp`:** Pasukan kera menyeberangi jembatan batu menuju Alengka. Di kejauhan, pasukan raksasa berbaris. Gaya dinamis seperti adegan wayang, tanpa korban.

### p13

Akhirnya, Rama berhadapan langsung dengan Rahwana. Rahwana sangat sakti, dan pertarungan mereka berlangsung lama. Keduanya saling menyerang tanpa henti. Rama tidak menyerah. Ia teringat pada Sinta yang sedang menunggunya. Ia memusatkan pikirannya, lalu melepaskan panah saktinya. Panah itu melesat dan mengenai Rahwana. Cahaya terang memenuhi medan perang. Raja raksasa yang sombong itu pun kalah. Para raksasa yang tersisa menyerah, dan perang yang panjang itu akhirnya berakhir.

- **Ilustrasi `img/p13.webp`:** Rama menarik busur dengan panah bercahaya. Rahwana di kanan mundur. Tidak menampilkan darah.

### p14

Rama bergegas ke Taman Argasoka. Di sana, Sinta sudah menunggu. Mereka berpelukan dengan bahagia setelah sekian lama berpisah. Air mata bahagia mengalir di pipi Sinta. Sinta berterima kasih kepada Hanoman, Sugriwa, Laksmana, dan seluruh pasukan kera. "Tanpa bantuan kalian, aku tidak akan bisa bertemu Kakanda Rama lagi," katanya. Hanoman membungkuk dengan hormat. Rama juga mengenang jasa Jatayu yang telah berkorban demi menolong Sinta.

- **Ilustrasi `img/p14.webp`:** Rama dan Sinta bertemu di Taman Argasoka. Hanoman dan pasukan kera bersorak di sekeliling.

### p15

Masa empat belas tahun di hutan pun berakhir. Mereka meninggalkan hutan yang selama ini menjadi rumah mereka. Rama, Sinta, dan Laksmana pulang ke Ayodya bersama sahabat-sahabat mereka. Rakyat menyambut dengan sukacita. Mereka sudah lama menunggu kepulangan Rama. Jalan-jalan dihiasi bunga, dan pesta digelar di mana-mana. Rama kemudian **dinobatkan** menjadi raja Ayodya. Ia memimpin dengan adil dan bijaksana, dan rakyatnya hidup makmur dan bahagia.

- **Ilustrasi `img/p15.webp`:** Arak-arakan memasuki Ayodya yang dihias bunga. Rama bermahkota di samping Sinta. Rakyat bersorak.
- **Mini-game setelah halaman ini:** "Urutkan kejadian dalam kisah Rama dan Sinta!" Urutan benar: Kijang Kencana muncul, Rahwana menculik Sinta, Jatayu memberi kabar kepada Rama, Rama mengalahkan Rahwana.

### p16

Kisah Rama dan Sinta disebut Ramayana. Kisah ini berasal dari India, lalu dikenal di Nusantara sejak lebih dari seribu tahun lalu. Di Jawa, kisahnya ditulis ulang dalam bahasa Jawa Kuno dan dipahat sebagai **relief** di dinding Candi Prambanan. Di Bali, kisah ini dipentaskan dalam Tari Kecak dan wayang kulit. Sampai sekarang, banyak orang masih menonton dan mempelajarinya. Kisah ini mengajarkan kesetiaan, keberanian, dan persahabatan. Tamat.

- **Ilustrasi `img/p16.webp`:** Pertunjukan Tari Kecak di Bali saat senja, penari duduk melingkar. Di sudut, gambar kecil relief Ramayana di Candi Prambanan.
- **Akhir cerita.** Setelah halaman ini, kuis dimulai.

## Kamus

| Kata | Arti | Gambar | Isi gambar |
|---|---|---|---|
| kencana | Emas. Kijang Kencana berarti kijang emas. | `img/dict/kencana.webp` | Kijang berbulu emas berkilauan |
| menculik | Membawa pergi seseorang secara paksa. | `img/dict/menculik.webp` | Bayangan raksasa terbang membawa seorang putri |
| mengutus | Menyuruh seseorang pergi untuk menjalankan tugas. | `img/dict/mengutus.webp` | Raja menunjuk ke kejauhan, seekor kera berlutut |
| dinobatkan | Diangkat secara resmi menjadi raja. | `img/dict/dinobatkan.webp` | Mahkota diletakkan di kepala seorang pangeran |
| relief | Gambar timbul yang dipahat pada dinding batu, misalnya di candi. | `img/dict/relief.webp` | Pahatan batu bergambar kera dan ksatria |

## Kuis

| No | Jenis | Pertanyaan | Pilihan (jawaban benar ditandai ✓) | Petunjuk halaman |
|---|---|---|---|---|
| q1 | Literal | Hewan apa yang membuat Sinta tertarik? | Kijang Kencana ✓ / Burung Jatayu / Kera putih | p03 |
| q2 | Literal | Siapa yang memberi tahu Rama bahwa Sinta dibawa ke Alengka? | Jatayu ✓ / Laksmana / Sugriwa | p08 |
| q3 | Inferensial | Mengapa Rahwana menyamar menjadi pertapa tua? | Agar Sinta mau keluar dari lingkaran sakti ✓ / Agar ia bisa beristirahat / Agar Rama tidak marah | p06 |
| q4 | Inferensial | Bagaimana Rama dan pasukannya bisa sampai ke Alengka? | Mereka menyeberangi jembatan batu yang mereka bangun ✓ / Mereka menumpang kapal Rahwana / Hanoman menggendong mereka semua | p12 |
| q5 | Reflektif | Siapa tokoh yang paling kamu kagumi dalam cerita ini? | Rama / Hanoman / Jatayu (semua diterima) | - |

## Daftar Aset

Semua path relatif terhadap `assets/stories/rama-dan-sinta/`. Spesifikasi teknis ada di [README.md](README.md#spesifikasi-file).

| File | Jenis | Status |
|---|---|---|
| `anim/hanoman.riv` | Animasi hotspot | belum |
| `audio/sfx-api.m4a` | Efek suara hotspot | belum |
| `audio/sfx-batu-air.m4a` | Efek suara hotspot | belum |
| `audio/sfx-elang.m4a` | Efek suara hotspot | belum |
| `audio/sfx-kilau.m4a` | Efek suara hotspot | belum |
| `img/card.webp` | Kartu tokoh | belum |
| `img/cover.webp` | Sampul cerita | belum |
| `img/dict/dinobatkan.webp` | Gambar kamus | belum |
| `img/dict/kencana.webp` | Gambar kamus | belum |
| `img/dict/menculik.webp` | Gambar kamus | belum |
| `img/dict/mengutus.webp` | Gambar kamus | belum |
| `img/dict/relief.webp` | Gambar kamus | belum |
| `img/mg/culik.webp` | Benda mini-game | belum |
| `img/mg/jatayu.webp` | Benda mini-game | belum |
| `img/mg/kijang.webp` | Benda mini-game | belum |
| `img/mg/menang.webp` | Benda mini-game | belum |
| `img/p01.webp` | Ilustrasi halaman | belum |
| `img/p02.webp` | Ilustrasi halaman | belum |
| `img/p03.webp` | Ilustrasi halaman | belum |
| `img/p04.webp` | Ilustrasi halaman | belum |
| `img/p05.webp` | Ilustrasi halaman | belum |
| `img/p06.webp` | Ilustrasi halaman | belum |
| `img/p07.webp` | Ilustrasi halaman | belum |
| `img/p08.webp` | Ilustrasi halaman | belum |
| `img/p09.webp` | Ilustrasi halaman | belum |
| `img/p10a.webp` | Ilustrasi halaman | belum |
| `img/p10b.webp` | Ilustrasi halaman | belum |
| `img/p11a.webp` | Ilustrasi halaman | belum |
| `img/p11b.webp` | Ilustrasi halaman | belum |
| `img/p12.webp` | Ilustrasi halaman | belum |
| `img/p13.webp` | Ilustrasi halaman | belum |
| `img/p14.webp` | Ilustrasi halaman | belum |
| `img/p15.webp` | Ilustrasi halaman | belum |
| `img/p16.webp` | Ilustrasi halaman | belum |

Total 34 file: 1 animasi hotspot, 4 efek suara hotspot, 1 kartu tokoh, 1 sampul cerita, 5 gambar kamus, 4 benda mini-game, 18 ilustrasi halaman.
