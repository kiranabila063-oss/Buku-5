
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Plagiarisme | E-Book Kirana Bila</title>

<!-- BOOTSTRAP -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- ICON -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<!-- FONT -->
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700;800&display=swap" rel="stylesheet">

<style>
:root {
    --navy: #14243a;
    --navy-light: #243e5c;
    --gold: #c9a86a;
    --cream: #fbf8f0;
    --text: #344054;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    min-height: 100vh;
    font-family: 'DM Sans', sans-serif;
    color: var(--text);
    background:
        radial-gradient(circle at 15% 15%, #405a78 0, transparent 35%),
        linear-gradient(135deg, #101c2d, #1c3048 60%, #101c2d);
}

/* HEADER */

.top-header {
    padding: 30px 15px 15px;
    text-align: center;
    color: white;
}

.top-header .label {
    color: var(--gold);
    letter-spacing: 4px;
    font-size: 11px;
    font-weight: 700;
    text-transform: uppercase;
}

.top-header h1 {
    font-family: 'Playfair Display', serif;
    font-size: clamp(25px, 5vw, 38px);
    margin: 10px 0;
}

.top-header p {
    color: #bdc9d8;
    font-size: 13px;
}

/* READER */

.reader {
    width: min(1000px, 96%);
    margin: 15px auto 35px;
}

.reader-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    flex-wrap: wrap;
    color: white;
    margin-bottom: 15px;
}

.reader-top .small-label {
    font-size: 12px;
    color: #d6dfeb;
}

.reader-top button {
    border-radius: 30px;
    padding: 9px 18px;
    font-size: 13px;
}

.progress-area {
    margin-bottom: 18px;
}

.progress {
    height: 5px;
    background: rgba(255,255,255,.15);
    border-radius: 10px;
}

.progress-bar {
    background: var(--gold);
    transition: width .4s ease;
}

/* BOOK */

.book-stage {
    perspective: 2200px;
    width: 100%;
    height: min(680px, 76vh);
    min-height: 550px;
}

.book {
    width: 100%;
    height: 100%;
    position: relative;
    transform-style: preserve-3d;
    filter: drop-shadow(0 25px 30px rgba(0,0,0,.35));
}

.page {
    position: absolute;
    inset: 0;
    background: var(--cream);
    border-radius: 5px 13px 13px 5px;
    border-left: 8px solid #e3dac7;
    transform-origin: left center;
    transform-style: preserve-3d;
    transition: transform .9s cubic-bezier(.2,.65,.25,1);
    backface-visibility: hidden;
    overflow: hidden;
}

.page.flipped {
    transform: rotateY(-180deg);
}

.page::after {
    content: "";
    position: absolute;
    top: 0;
    bottom: 0;
    left: 8px;
    width: 1px;
    background: rgba(90,70,40,.12);
}

.page-content {
    height: 100%;
    overflow-y: auto;
    padding: clamp(25px, 5vw, 55px);
    scrollbar-width: thin;
    scrollbar-color: #c9a86a transparent;
}

.page-content::-webkit-scrollbar {
    width: 5px;
}

.page-content::-webkit-scrollbar-thumb {
    background: #c9a86a;
    border-radius: 10px;
}

.page-content h2 {
    font-family: 'Playfair Display', serif;
    color: var(--navy);
    font-size: clamp(24px, 4vw, 34px);
    padding-bottom: 13px;
    margin-bottom: 24px;
    border-bottom: 2px solid var(--gold);
}

.page-content h3 {
    font-size: 16px;
    font-weight: 700;
    color: #243e5c;
    margin-top: 23px;
    margin-bottom: 10px;
}

.page-content p,
.page-content li {
    font-size: 13px;
    line-height: 1.9;
    text-align: justify;
}

.page-content li {
    margin-bottom: 7px;
}

.chapter-label {
    font-size: 11px;
    letter-spacing: 3px;
    color: #a88951;
    font-weight: 700;
    text-transform: uppercase;
    margin-bottom: 10px;
}

.page-number {
    position: absolute;
    right: 25px;
    bottom: 15px;
    color: #a49a87;
    font-size: 11px;
}

/* COVER */

.cover {
    background:
        radial-gradient(circle at 80% 20%, rgba(201,168,106,.18), transparent 35%),
        linear-gradient(145deg, #101e31, #274766 60%, #102037);
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    position: relative;
    overflow: hidden;
}

.cover::before {
    content: "";
    position: absolute;
    width: 350px;
    height: 350px;
    border: 1px solid rgba(201,168,106,.4);
    border-radius: 50%;
    top: -170px;
    right: -100px;
}

.cover::after {
    content: "";
    position: absolute;
    width: 400px;
    height: 400px;
    border: 1px solid rgba(201,168,106,.3);
    border-radius: 50%;
    bottom: -220px;
    left: -120px;
}

.cover-inner {
    position: relative;
    z-index: 2;
    padding: 25px;
    max-width: 650px;
}

.cover-label {
    color: var(--gold);
    letter-spacing: 5px;
    font-size: 11px;
    font-weight: 700;
}

.cover h1 {
    font-family: 'Playfair Display', serif;
    font-size: clamp(45px, 8vw, 82px);
    font-weight: 800;
    line-height: 1;
    margin: 30px 0 20px;
    color: #fff;
}

.cover-subtitle {
    color: #d9e2ed;
    font-size: 14px;
    line-height: 1.9;
}

.gold-line {
    width: 75px;
    height: 3px;
    background: var(--gold);
    margin: 27px auto;
}

.cover-author {
    color: #fff;
    letter-spacing: 1px;
}

.cover-year {
    color: #c4cbd5;
    font-size: 12px;
    margin-top: 30px;
}

/* COMPONENTS */

.quote-box {
    padding: 18px 20px;
    background: #f1ebde;
    border-left: 4px solid var(--gold);
    border-radius: 0 8px 8px 0;
    margin: 22px 0;
    font-size: 13px;
    line-height: 1.8;
    font-style: italic;
}

.info-box {
    padding: 17px;
    border: 1px solid #e7dcc6;
    background: #fffaf0;
    border-radius: 10px;
    margin: 18px 0;
}

.info-box strong {
    color: #243e5c;
}

.chapter-card {
    padding: 15px;
    border: 1px solid #e7dfd1;
    border-radius: 10px;
    margin-bottom: 12px;
    display: flex;
    gap: 15px;
    align-items: center;
}

.chapter-card .number {
    color: #a88951;
    font-family: 'Playfair Display', serif;
    font-size: 23px;
    font-weight: bold;
}

.chapter-card span {
    font-size: 12px;
    color: #35445a;
}

/* FOOTER */

.site-footer {
    text-align: center;
    color: #cbd5e1;
    font-size: 12px;
    padding: 20px 10px 30px;
}

.site-footer a {
    color: var(--gold);
    text-decoration: none;
}

.site-footer a:hover {
    text-decoration: underline;
}

.mobile-note {
    color: #bdc9d8;
    text-align: center;
    font-size: 11px;
    margin: 15px 0;
}

/* MOBILE */

@media(max-width: 600px) {
    .book-stage {
        height: 74vh;
        min-height: 530px;
    }

    .page-content {
        padding: 25px 22px 40px;
    }

    .page-content p,
    .page-content li {
        font-size: 12px;
    }

    .page-content h3 {
        font-size: 14px;
    }

    .reader-top {
        justify-content: center;
    }

    .reader-top button {
        padding: 8px 12px;
        font-size: 11px;
    }
}

@media(prefers-reduced-motion: reduce) {
    .page {
        transition: none;
    }
}
</style>
</head>

<body>

<!-- HEADER -->
<header class="top-header">
    <div class="label">Digital Library • 2026</div>
    <h1>Ruang Baca Digital</h1>
    <p>Temukan pengetahuan, bangun pemikiran, dan hargai karya.</p>
</header>

<main class="reader">

    <!-- NAVIGASI -->
    <div class="reader-top">
        <button class="btn btn-outline-light" id="prevBtn">
            <i class="bi bi-arrow-left"></i> Sebelumnya
        </button>

        <div class="text-center">
            <div class="fw-semibold" id="pageCounter">Halaman 1 dari 12</div>
            <div class="small-label">E-Book Plagiarisme</div>
        </div>

        <button class="btn btn-warning" id="nextBtn">
            Berikutnya <i class="bi bi-arrow-right"></i>
        </button>
    </div>

    <!-- PROGRESS -->
    <div class="progress-area">
        <div class="progress">
            <div class="progress-bar" id="progressBar" style="width:8.33%"></div>
        </div>
    </div>

    <!-- BUKU -->
    <div class="book-stage">
        <div class="book" id="book">

            <!-- 1. COVER -->
            <section class="page" style="z-index:12">
                <div class="page-content cover">
                    <div class="cover-inner">
                        <div class="cover-label">E-BOOK EDUKASI</div>

                        <h1>PLAGIARISME</h1>

                        <p class="cover-subtitle">
                            MEMAHAMI, MENCEGAH, DAN MEMBANGUN
                            BUDAYA KEJUJURAN AKADEMIK
                        </p>

                        <div class="gold-line"></div>

                        <p class="cover-author">
                            DISUSUN OLEH<br>
                            <strong>KIRANA BILA</strong>
                        </p>

                        <div class="cover-year">2026</div>
                    </div>
                </div>
            </section>

            <!-- 2. KATA PENGANTAR -->
            <section class="page" style="z-index:11">
                <div class="page-content">
                    <div class="chapter-label">Pengantar</div>
                    <h2>Kata Pengantar</h2>

                    <p>
                        Puji syukur ke hadirat Tuhan Yang Maha Esa
                        karena atas rahmat dan karunia-Nya, e-book
                        berjudul "Plagiarisme: Memahami, Mencegah,
                        dan Membangun Budaya Kejujuran Akademik"
                        dapat disusun dengan baik.
                    </p>

                    <p>
                        Perkembangan teknologi informasi telah
                        memberikan kemudahan bagi masyarakat untuk
                        memperoleh berbagai informasi. Internet,
                        jurnal elektronik, buku digital, dan
                        kecerdasan buatan dapat membantu seseorang
                        dalam proses belajar dan mengembangkan
                        pengetahuan.
                    </p>

                    <p>
                        Namun, kemudahan tersebut juga dapat
                        menimbulkan permasalahan, salah satunya
                        adalah plagiarisme. Plagiarisme merupakan
                        tindakan menggunakan karya atau gagasan
                        orang lain tanpa memberikan pengakuan
                        yang semestinya.
                    </p>

                    <p>
                        E-book ini disusun untuk memberikan
                        pemahaman mengenai pengertian, bentuk,
                        penyebab, dampak, serta cara mencegah
                        plagiarisme, khususnya dalam dunia pendidikan.
                    </p>

                    <p>
                        Penulis menyadari bahwa e-book ini masih
                        memiliki kekurangan. Oleh karena itu,
                        kritik dan saran yang membangun sangat
                        diharapkan demi penyempurnaan materi ini.
                    </p>

                    <p>
                        Semoga e-book ini dapat memberikan manfaat
                        dan meningkatkan kesadaran pembaca tentang
                        pentingnya kejujuran akademik.
                    </p>

                    <p class="text-end mt-4">
                        Hormat penulis,<br><strong>Kirana Bila</strong>
                    </p>
                </div>
                <span class="page-number">01</span>
            </section>

            <!-- 3. DAFTAR ISI -->
            <section class="page" style="z-index:10">
                <div class="page-content">
                    <div class="chapter-label">Panduan Membaca</div>
                    <h2>Daftar Isi</h2>

                    <div class="chapter-card">
                        <div class="number">01</div>
                        <span><b>Bab I - Pendahuluan</b><br>
                        Pengertian, latar belakang, dan tujuan.</span>
                    </div>

                    <div class="chapter-card">
                        <div class="number">02</div>
                        <span><b>Bab II - Bentuk dan Penyebab</b><br>
                        Jenis plagiarisme dan faktor penyebabnya.</span>
                    </div>

                    <div class="chapter-card">
                        <div class="number">03</div>
                        <span><b>Bab III - Dampak dan Konsekuensi</b><br>
                        Pengaruh terhadap individu dan pendidikan.</span>
                    </div>

                    <div class="chapter-card">
                        <div class="number">04</div>
                        <span><b>Bab IV - Pencegahan Plagiarisme</b><br>
                        Kutipan, parafrasa, dan daftar pustaka.</span>
                    </div>

                    <div class="chapter-card">
                        <div class="number">05</div>
                        <span><b>Bab V - Teknologi dan AI</b><br>
                        Penggunaan teknologi secara bertanggung jawab.</span>
                    </div>

                    <div class="chapter-card">
                        <div class="number">06</div>
                        <span><b>Daftar Pustaka dan Penutup</b><br>
                        Referensi dan informasi penulis.</span>
                    </div>
                </div>
                <span class="page-number">02</span>
            </section>

            <!-- 4. BAB I -->
            <section class="page" style="z-index:9">
                <div class="page-content">
                    <div class="chapter-label">Bab I • Pendahuluan</div>
                    <h2>Mengenal Plagiarisme</h2>

                    <h3>1.1 Pengertian Plagiarisme</h3>
                    <p>
                        Plagiarisme adalah tindakan mengambil,
                        menyalin, atau menggunakan ide, tulisan,
                        data, gambar, maupun karya orang lain tanpa
                        memberikan pengakuan atau mencantumkan
                        sumber yang semestinya. Tindakan tersebut
                        membuat karya orang lain seolah-olah
                        merupakan hasil pemikiran sendiri.
                    </p>

                    <p>
                        Plagiarisme tidak hanya berkaitan dengan
                        penyalinan tulisan. Penggunaan foto,
                        ilustrasi, desain, musik, hasil penelitian,
                        dan gagasan juga dapat menjadi masalah
                        apabila dilakukan tanpa atribusi atau izin
                        yang diperlukan.
                    </p>

                    <h3>1.2 Latar Belakang</h3>
                    <p>
                        Saat ini, perkembangan teknologi digital
                        membuat informasi dapat diperoleh dengan
                        sangat mudah. Seseorang dapat menemukan
                        berbagai materi melalui mesin pencari,
                        media sosial, jurnal, dan situs pendidikan.
                    </p>

                    <p>
                        Di sisi lain, kemudahan tersebut dapat
                        mendorong kebiasaan mengambil informasi
                        tanpa memahami atau mengakui sumbernya.
                        Karena itu, pemahaman tentang plagiarisme
                        menjadi penting bagi setiap pelajar dan
                        mahasiswa.
                    </p>

                    <h3>1.3 Tujuan Penulisan</h3>
                    <ul>
                        <li>Memahami pengertian plagiarisme.</li>
                        <li>Mengenali berbagai bentuk plagiarisme.</li>
                        <li>Mengetahui penyebab dan dampaknya.</li>
                        <li>Memahami cara mengutip dan memparafrasakan sumber.</li>
                        <li>Membangun sikap jujur dan bertanggung jawab.</li>
                    </ul>
                </div>
                <span class="page-number">03</span>
            </section>

            <!-- 5. BAB II -->
            <section class="page" style="z-index:8">
                <div class="page-content">
                    <div class="chapter-label">Bab II • Bentuk dan Penyebab</div>
                    <h2>Bentuk-Bentuk Plagiarisme</h2>

                    <h3>2.1 Plagiarisme Langsung</h3>
                    <p>
                        Plagiarisme langsung terjadi ketika
                        seseorang menyalin tulisan atau kalimat
                        dari sumber lain secara persis tanpa
                        menggunakan tanda kutip dan tanpa
                        mencantumkan sumber.
                    </p>

                    <h3>2.2 Plagiarisme Parafrasa</h3>
                    <p>
                        Plagiarisme parafrasa terjadi ketika
                        seseorang mengubah beberapa kata atau
                        susunan kalimat dari sumber asli, tetapi
                        tidak mencantumkan sumber gagasan tersebut.
                        Mengganti beberapa kata saja tidak cukup
                        untuk menjadikan tulisan sebagai karya asli.
                    </p>

                    <h3>2.3 Plagiarisme Ide</h3>
                    <p>
                        Bentuk ini terjadi ketika seseorang
                        menggunakan gagasan, teori, metode,
                        atau hasil pemikiran orang lain tanpa
                        memberikan pengakuan yang tepat.
                    </p>

                    <h3>2.4 Plagiarisme Diri Sendiri</h3>
                    <p>
                        Plagiarisme diri sendiri atau
                        <i>self-plagiarism</i> berkaitan dengan
                        penggunaan kembali karya yang pernah
                        diserahkan atau diterbitkan tanpa
                        keterbukaan, ketika aturan tugas atau
                        penerbit tidak mengizinkannya.
                    </p>

                    <h3>2.5 Plagiarisme Digital</h3>
                    <p>
                        Plagiarisme digital terjadi ketika
                        seseorang mengambil konten dari internet,
                        seperti artikel, foto, desain, video,
                        atau materi digital lainnya tanpa
                        atribusi yang sesuai.
                    </p>

                    <div class="quote-box">
                        Mengakui sumber bukan berarti mengurangi
                        kualitas karya. Justru hal tersebut
                        menunjukkan tanggung jawab dan kejujuran.
                    </div>
                </div>
                <span class="page-number">04</span>
            </section>

            <!-- 6. PENYEBAB -->
            <section class="page" style="z-index:7">
                <div class="page-content">
                    <div class="chapter-label">Bab II • Lanjutan</div>
                    <h2>Penyebab Plagiarisme</h2>

                    <h3>2.6 Faktor Penyebab</h3>
                    <p>
                        Plagiarisme dapat terjadi karena berbagai
                        faktor, baik dari diri sendiri maupun
                        lingkungan. Beberapa penyebabnya adalah:
                    </p>

                    <ul>
                        <li>
                            <b>Kurangnya pemahaman:</b>
                            seseorang belum memahami aturan
                            kutipan, parafrasa, dan penulisan
                            daftar pustaka.
                        </li>
                        <li>
                            <b>Keterbatasan waktu:</b>
                            tugas dikerjakan mendekati tenggat
                            sehing
