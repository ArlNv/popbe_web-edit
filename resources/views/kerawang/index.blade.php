@extends('layouts.app')

@section('content')
<style>
    .kg-page{--kg-ink:#0f172a;--kg-blue:#2563eb;--kg-cyan:#0ea5e9;--kg-muted:#64748b;--kg-border:#e6eef7;color:var(--kg-ink);margin:-24px 0 0;font-family:inherit;background:#f5f7fb}
    .kg-hero{min-height:560px;display:flex;align-items:center;position:relative;overflow:hidden;color:white;background:linear-gradient(90deg,rgba(15,23,42,.88),rgba(30,58,138,.64)),url('{{ asset('images/kerawang-banner.jfif') }}') center/cover,#1e3a8a}
    .kg-hero:after{content:"";position:absolute;inset:0;opacity:.17;background-image:repeating-linear-gradient(45deg,transparent 0 20px,#7dd3fc 21px 23px,transparent 24px 44px),repeating-linear-gradient(-45deg,transparent 0 20px,#60a5fa 21px 23px,transparent 24px 44px);mask-image:linear-gradient(90deg,transparent 35%,black)}
    .kg-hero .container{position:relative;z-index:1;padding-top:5rem;padding-bottom:5rem}.kg-kicker{text-transform:uppercase;letter-spacing:.18em;color:#bfdbfe;font-size:.75rem;font-weight:700}
    .kg-logo-strip{display:flex;flex-wrap:wrap;gap:12px;align-items:center;justify-content:center;margin-bottom:24px}.kg-logo-img{max-height:48px;background:rgba(255,255,255,.9);border:1px solid #e5e7eb;border-radius:999px;padding:8px 14px;box-shadow:0 10px 24px rgba(15,23,42,.12);backdrop-filter:blur(6px)}
    .kg-hero h1{font-family:Georgia,serif;font-size:clamp(2.8rem,6vw,5.3rem);max-width:760px;line-height:1.05;margin:1rem 0}.kg-hero p{max-width:590px;color:#eff6ff;font-size:1.08rem;line-height:1.8}
    .kg-btn{display:inline-block;background:linear-gradient(135deg,#2563eb,#0ea5e9);color:#fff;text-decoration:none;border-radius:999px;padding:.85rem 1.4rem;font-weight:700;box-shadow:0 8px 24px #0f172a33}.kg-btn:hover{background:linear-gradient(135deg,#1d4ed8,#0284c7);color:white}
    .kg-section{padding:5rem 0;scroll-margin-top:90px}.kg-section:nth-of-type(even){background:#eef2ff}.kg-heading{font-family:Georgia,serif;font-size:clamp(2rem,4vw,3rem);color:#0f172a}.kg-lead{max-width:700px;color:#64748b;line-height:1.8}
    .kg-card{height:100%;border:1px solid #e6eef7;border-radius:18px;overflow:hidden;background:white;box-shadow:0 12px 32px #0f172a0d;transition:transform .2s}.kg-card:hover{transform:translateY(-4px)}
    .kg-card{position:relative}.kg-card-detail-link{position:absolute;inset:0;z-index:1;border-radius:inherit}.kg-card-detail-link:focus-visible{outline:3px solid #2563eb;outline-offset:-4px}
    .kg-card img{width:100%;height:230px;object-fit:cover;background:#eef2ff}.kg-card-body{padding:1.3rem}.kg-card h3{font-family:Georgia,serif;font-size:1.3rem}.kg-pill{background:#eef2ff;color:#1d4ed8;border-radius:999px;padding:.3rem .7rem;font-size:.78rem;font-weight:700}
    .kg-link{color:#1d4ed8;font-weight:700;text-decoration:none}.kg-link:hover{color:#0ea5e9;text-decoration:underline}.kg-maker{height:100%;border-radius:16px;background:#fff;overflow:hidden;border:1px solid #e6eef7;box-shadow:0 12px 32px #0f172a0d}.kg-maker-photo{width:100%;height:220px;object-fit:cover;background:#eef2ff}.kg-maker-placeholder{height:220px;display:grid;place-items:center;background:linear-gradient(135deg,#1e3a8a,#0ea5e9);color:#dbeafe;font-size:3.5rem}.kg-maker-body{padding:1.4rem}
    .kg-maker{position:relative;transition:transform .2s,box-shadow .2s}.kg-maker:hover{transform:translateY(-3px);box-shadow:0 16px 36px #0f172a18}.kg-maker-detail-link{position:absolute;inset:0;z-index:1;border-radius:inherit}.kg-maker-detail-link:focus-visible{outline:3px solid #2563eb;outline-offset:-4px}.kg-maker-photo,.kg-maker-placeholder{height:185px}.kg-maker-placeholder{font-size:3rem}.kg-maker-body{padding:1.1rem}.kg-maker-body .kg-maker-contact{position:relative;z-index:2}
    .kg-topic{padding:1.4rem;height:100%;background:#fff;border:1px solid #e6eef7;border-radius:16px}.kg-topic i{font-size:1.3rem;color:#2563eb}.kg-topic h3{font-family:Georgia,serif;font-size:1.25rem;margin:.8rem 0}.kg-topic p{color:#64748b;line-height:1.7;margin:0}
    .kg-quote{background:linear-gradient(145deg,#0f172a,#2563eb);color:#eff6ff;border-radius:20px;padding:2rem;font-family:Georgia,serif;font-size:1.35rem}
    .kg-reveal{opacity:0;transform:translateY(28px);transition:opacity .65s ease,transform .65s cubic-bezier(.2,.7,.2,1);transition-delay:var(--kg-delay,0ms)}.kg-reveal.is-visible{opacity:1;transform:translateY(0)}
    .kg-reveal.is-hidden{opacity:0;transform:translateY(-22px);transition-delay:0ms}
    @media(prefers-reduced-motion:reduce){.kg-reveal{transition:none;opacity:1;transform:none}}
    @media(max-width:768px){.kg-hero{min-height:490px}.kg-section{padding:3.5rem 0}}
</style>

<div class="kg-page">
    <section class="kg-hero" id="beranda">
        <div class="container">
            <div class="kg-logo-strip">
                <img class="kg-logo-img" src="{{ asset('images/logos/IACBE-Member-with-Accredited-Programs-New-Logo-2024.png') }}" alt="IACBE">
                <img class="kg-logo-img" src="{{ asset('images/logos/logo-bima-21.09.2022.11.56.32.png') }}" alt="BiMA">
                <img class="kg-logo-img" src="{{ asset('images/logos/diktisaintek-berdampak.a30b8719.png') }}" alt="Diktisaintek Berdampak">
                <img class="kg-logo-img" src="{{ asset('images/logos/unimal.png') }}" alt="Universitas Malikussaleh">
                <img class="kg-logo-img" src="{{ asset('images/logos/Logo%20BLU%20Speed.png') }}" alt="BLU">
                <img class="kg-logo-img" src="{{ asset('images/logos/tut-wuri-handayani-logo-with-white-text-png-b461.png') }}" alt="Kemendikbud">
            </div>
            <span class="kg-kicker">Warisan budaya Tanoh Gayo</span>
            <h1>Keindahan yang dirajut dari alam dan kehidupan</h1>
            <p>Kenali Kerawang Gayo, seni hias khas Gayo yang tumbuh dari kedekatan masyarakat dengan alam, kebersamaan, dan nilai-nilai kehidupan.</p>
            <a class="kg-btn" href="#mengenal">Jelajahi kisahnya <i class="fas fa-arrow-down ms-2"></i></a>
        </div>
    </section>

    <section class="kg-section" id="katalog">
        <div class="container">
            <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-4"><div><span class="kg-kicker" style="color:#2563eb">Karya pilihan</span><h2 class="kg-heading mt-2 mb-2">Katalog kerajinan</h2><p class="kg-lead mb-0">Karya Kerawang Gayo yang dibuat dengan ketelitian dan keterampilan para pengrajin.</p></div></div>
            <div class="row g-4">
                @forelse($products as $product)
                    <div class="col-sm-6 col-lg-4 kg-reveal" style="--kg-delay:{{ ($loop->index % 3) * 100 }}ms"><article class="kg-card">
                        <a class="kg-card-detail-link" href="{{ route('kerawang.products.show', $product) }}" aria-label="Lihat detail {{ $product->name }}"></a>
                        @if($product->image_path)<img src="{{ asset('storage/'.$product->image_path) }}" alt="{{ $product->name }}">@elseif($product->image_url)<img src="{{ $product->image_url }}" alt="{{ $product->name }}" loading="lazy">@else<div style="height:230px;background:linear-gradient(135deg,#1e3a8a,#0ea5e9);display:grid;place-items:center;color:#dbeafe;font-size:3rem"><i class="fas fa-shirt"></i></div>@endif
                        <div class="kg-card-body">@if($product->category)<span class="kg-pill">{{ $product->category }}</span>@endif<h3 class="mt-3">{{ $product->name }}</h3><p class="text-secondary mb-0">{{ \Illuminate\Support\Str::limit($product->description, 115) }}</p></div>
                    </article></div>
                @empty
                    <div class="col-12"><div class="p-5 text-center rounded-4" style="background:#eef2ff;color:#64748b">Katalog sedang disiapkan. Karya pengrajin akan segera ditampilkan di sini.</div></div>
                @endforelse
            </div>
        </div>
    </section>

    <section class="kg-section" id="pengrajin">
        <div class="container"><span class="kg-kicker" style="color:#2563eb">Di balik setiap karya</span><h2 class="kg-heading mt-2">Direktori pengrajin</h2><p class="kg-lead mb-4">Temukan dan hubungi para pengrajin untuk mengenal karya mereka lebih dekat.</p>
            <div class="row g-4">
                @forelse($artisans as $artisan)
                    <div class="col-sm-6 col-lg-4 kg-reveal" style="--kg-delay:{{ ($loop->index % 3) * 100 }}ms"><article class="kg-maker">
                        @php($waPhone = preg_replace('/\D+/', '', $artisan->phone ?? ''))
                        @if(str_starts_with($waPhone, '0')) @php($waPhone = '62'.substr($waPhone, 1)) @endif
                        <a class="kg-maker-detail-link" href="{{ route('kerawang.artisans.show', $artisan) }}" aria-label="Lihat profil dan produk {{ $artisan->name }}"></a>
                        @if($artisan->image_path)<img class="kg-maker-photo" src="{{ asset('storage/'.$artisan->image_path) }}" alt="Foto {{ $artisan->name }}" loading="lazy">@else<div class="kg-maker-placeholder"><i class="fas fa-user"></i></div>@endif
                        <div class="kg-maker-body"><h3 class="h5 fw-bold">{{ $artisan->name }}</h3>@if($artisan->location)<p class="text-secondary mb-2"><i class="fas fa-location-dot me-2"></i>{{ $artisan->location }}</p>@endif
                        @if($artisan->description)<p class="text-secondary">{{ $artisan->description }}</p>@endif
                        @if($artisan->phone)<a class="kg-link kg-maker-contact d-block mb-1" href="https://wa.me/{{ $waPhone }}" target="_blank" rel="noopener"><i class="fab fa-whatsapp me-2"></i>{{ $artisan->phone }}</a>@endif
                        @if($artisan->email)<a class="kg-link kg-maker-contact" href="mailto:{{ $artisan->email }}"><i class="fas fa-envelope me-2"></i>{{ $artisan->email }}</a>@endif</div>
                    </article></div>
                @empty
                    <div class="col-12"><div class="p-5 text-center rounded-4" style="background:#eef2ff;color:#64748b">Direktori pengrajin akan segera tersedia.</div></div>
                @endforelse
            </div>
        </div>
    </section>

    <section class="kg-section" id="mengenal">
        <div class="container"><div class="row align-items-center g-5 mb-5"><div class="col-lg-7"><span class="kg-kicker" style="color:#2563eb">Mengenal Kerawang Gayo</span><h2 class="kg-heading mt-2">Motif yang menyimpan cerita</h2><p class="kg-lead">Kerawang Gayo adalah seni hias tradisional masyarakat Gayo di dataran tinggi Aceh. Ragam hiasnya hadir pada kain dan berbagai benda, diwariskan melalui keterampilan tangan serta pengetahuan antargenerasi. Setiap karya menghubungkan keindahan dengan identitas dan kehidupan masyarakat.</p></div><div class="col-lg-5"><div class="kg-quote kg-reveal" style="--kg-delay:100ms">“Dalam setiap garis dan warna, tersimpan cara masyarakat Gayo memandang alam, sesama, dan kehidupan.”</div></div></div>
            <div class="row g-3">
                <div class="col-md-6 col-lg-4 kg-reveal" style="--kg-delay:0ms"><article class="kg-topic"><i class="fas fa-book-open"></i><h3>Sejarah</h3><p>Kerawang dikenal sebagai motif hias etnis Gayo. Ragam hiasnya hadir pada kain serta benda seperti kayu, anyaman, dan logam, lalu diwariskan sebagai bagian dari ekspresi budaya masyarakat.</p></article></div>
                <div class="col-md-6 col-lg-4 kg-reveal" style="--kg-delay:100ms"><article class="kg-topic"><i class="fas fa-heart"></i><h3>Filosofi</h3><p>Ragam hiasnya kerap dimaknai sebagai pengingat hubungan manusia dengan alam, kebersamaan, keteguhan, dan tata kehidupan yang dijunjung masyarakat.</p></article></div>
                <div class="col-md-6 col-lg-4 kg-reveal" style="--kg-delay:200ms"><article class="kg-topic"><i class="fas fa-shapes"></i><h3>Motif</h3><p>Motif yang dikenal antara lain emun berangkat (awan berarak), pucuk ni tuwis (pucuk rebung), ulen-ulen (bulan-bulan), puter tali, dan tapak seleman. Makna dan penamaannya dapat berbeda menurut bahan, penutur, dan daerah.</p></article></div>
                <div class="col-md-6 col-lg-4 kg-reveal" style="--kg-delay:0ms"><article class="kg-topic"><i class="fas fa-palette"></i><h3>Warna</h3><p>Merah, kuning, hijau, hitam, dan putih sering hadir dalam karya Kerawang. Pilihan warna membawa kesan dan tafsir budaya yang dapat berbeda pada tiap konteks.</p></article></div>
                <div class="col-md-6 col-lg-4 kg-reveal" style="--kg-delay:100ms"><article class="kg-topic"><i class="fas fa-hands"></i><h3>Teknik</h3><p>Motif Kerawang diterapkan pada berbagai bahan melalui teknik hias yang sesuai, termasuk sulaman atau jahit hias pada kain. Ketelitian menjaga bentuk motif dan kerapian benang menjadi bagian penting keterampilan pengrajin.</p></article></div>
                <div class="col-md-6 col-lg-4 kg-reveal" style="--kg-delay:200ms"><article class="kg-topic"><i class="fas fa-people-group"></i><h3>Nilai budaya</h3><p>Kerawang menjadi penanda identitas, kebanggaan, dan kesinambungan tradisi. Pelestariannya turut menjaga keterampilan pengrajin dan ruang bagi generasi muda untuk belajar.</p></article></div>
            </div>
            <p class="small text-secondary mt-4">Rujukan pengenalan: <a href="https://repositori.kemendikdasmen.go.id/12378/1/Buku%20Panduan%20Penetapan%20Warisan%20Budaya%20Takbenda%20Indonesia%20Tahun%202014.pdf" target="_blank" rel="noopener">Warisan Budaya Takbenda Indonesia</a> dan <a href="https://museumgayo.acehtengahkab.go.id/berita/kategori/kunjungan-museum/museum-negeri-gayo" target="_blank" rel="noopener">Museum Negeri Gayo</a>. Tafsir motif dan warna dapat berbeda menurut konteks budaya.</p>
        </div>
    </section>
</div>
<script>
    (() => {
        const revealItems = document.querySelectorAll('.kg-reveal');
        if ('IntersectionObserver' in window) {
            const observer = new IntersectionObserver(entries => {
                entries.forEach(entry => {
                    entry.target.classList.toggle('is-visible', entry.isIntersecting);
                    entry.target.classList.toggle('is-hidden', !entry.isIntersecting);
                });
            }, { threshold: 0.12, rootMargin: '0px 0px -35px 0px' });
            revealItems.forEach(item => observer.observe(item));
        } else {
            revealItems.forEach(item => item.classList.add('is-visible'));
        }
    })();
</script>
@endsection
