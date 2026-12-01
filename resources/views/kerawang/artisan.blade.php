@extends('layouts.app')

@section('content')
<style>
    .kg-profile-page{background:#f5f7fb;color:#0f172a;min-height:70vh;padding:3rem 0 5rem}
    .kg-products-card{background:#fff;border:1px solid #e6eef7;border-radius:18px;box-shadow:0 12px 32px #0f172a0d}
    .kg-product-card{height:100%;overflow:hidden;border:1px solid #e6eef7;border-radius:14px;background:#fff}
    .kg-product-photo{width:100%;height:190px;object-fit:cover;background:#eef2ff}
    .kg-product-body{padding:1rem}
    .kg-product-body h3{font-family:Georgia,serif;font-size:1.2rem}
    .kg-profile-link{color:#1d4ed8;font-weight:700;text-decoration:none}
    .kg-profile-link:hover{text-decoration:underline}
</style>

<main class="kg-profile-page">
    <div class="container">
        <a class="kg-profile-link d-inline-block mb-3" href="{{ route('kerawang.index') }}#pengrajin">
            <i class="fas fa-arrow-left me-2"></i>Kembali ke direktori pengrajin
        </a>

        <section>
            <div class="mb-4">
                <span class="text-primary text-uppercase small fw-bold">Karya pengrajin</span>
                <h2 class="h2 mt-2">Produk yang dibuat {{ $artisan->name }}</h2>
            </div>
            <div class="row g-4">
                @forelse ($artisan->products as $product)
                    <div class="col-sm-6 col-lg-4">
                        <article class="kg-product-card">
                            @if ($product->image_path)
                                <img class="kg-product-photo" src="{{ asset('storage/'.$product->image_path) }}" alt="{{ $product->name }}" loading="lazy">
                            @elseif ($product->image_url)
                                <img class="kg-product-photo" src="{{ $product->image_url }}" alt="{{ $product->name }}" loading="lazy">
                            @else
                                <div class="kg-product-photo d-grid place-items-center" style="display:grid;place-items:center;color:#2563eb;font-size:3rem">
                                    <i class="fas fa-shirt"></i>
                                </div>
                            @endif
                            <div class="kg-product-body">
                                @if ($product->category)
                                    <span class="badge rounded-pill text-bg-primary mb-2">{{ $product->category }}</span>
                                @endif
                                <h3>{{ $product->name }}</h3>
                                <p class="text-secondary">{{ \Illuminate\Support\Str::limit($product->description, 130) }}</p>
                                <a class="kg-profile-link" href="{{ route('kerawang.products.show', $product) }}">Lihat detail produk <i class="fas fa-arrow-right ms-1"></i></a>
                            </div>
                        </article>
                    </div>
                @empty
                    <div class="col-12">
                        <div class="kg-products-card text-center p-5 text-secondary">
                            Produk pengrajin ini belum ditambahkan. Admin dapat menghubungkan produk melalui form katalog.
                        </div>
                    </div>
                @endforelse
            </div>
        </section>
    </div>
</main>
@endsection
