@extends('layouts.admin')
@section('page-title', $editing ? 'Edit Produk Katalog' : 'Tambah Produk Katalog')
@section('content')
<div class="container-fluid"><div class="card border-0 shadow-sm"><div class="card-body">
<form method="POST" enctype="multipart/form-data" action="{{ $editing ? route('admin.kerawang.products.update', $product) : route('admin.kerawang.products.store') }}">@csrf @if($editing) @method('PUT') @endif
<div class="mb-3"><label class="form-label">Nama produk</label><input class="form-control @error('name') is-invalid @enderror" name="name" value="{{ old('name', $product->name) }}" required>@error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror</div>
<div class="mb-3"><label class="form-label">Kategori</label><input class="form-control" name="category" value="{{ old('category', $product->category) }}"></div>
<div class="mb-3"><label class="form-label">Deskripsi</label><textarea class="form-control @error('description') is-invalid @enderror" name="description" rows="5" required>{{ old('description', $product->description) }}</textarea>@error('description')<div class="invalid-feedback">{{ $message }}</div>@enderror</div>
@php
    $selectedArtisans = old('artisan_ids', $product->exists ? $product->artisans->modelKeys() : []);
@endphp
<div class="mb-3">
    <label class="form-label">Pengrajin pembuat</label>
    <select class="form-select @error('artisan_ids') is-invalid @enderror" name="artisan_ids[]" multiple size="5">
        @foreach ($artisans as $artisan)
            <option value="{{ $artisan->id }}"
                @if (in_array($artisan->id, $selectedArtisans)) selected @endif>{{ $artisan->name }}</option>
        @endforeach
    </select>
    <div class="form-text">Pilih pengrajin yang membuat produk ini. Tahan Ctrl (Windows) atau Command (Mac) untuk memilih lebih dari satu.</div>
    @error('artisan_ids')
        <div class="invalid-feedback">{{ $message }}</div>
    @enderror
</div>
<div class="mb-3">
    <label class="form-label">Unggah foto (maks. 5 MB)</label>
    <input type="file" class="form-control @error('image') is-invalid @enderror" name="image" accept="image/*">
    @error('image')
        <div class="invalid-feedback">{{ $message }}</div>
    @enderror
    @if ($product->image_path)
        <div class="form-text">Foto saat ini tersimpan. Unggah foto baru untuk menggantinya.</div>
    @endif
</div>
<div class="mb-3"><label class="form-label">Kredit foto</label><input class="form-control" name="image_credit" value="{{ old('image_credit', $product->image_credit) }}"></div>
@php
    $activeValue = (string) old('is_active', $editing ? (int) $product->is_active : 1);
@endphp
<div class="mb-4">
    <label class="form-label">Status</label>
    <select class="form-select" name="is_active">
        <option value="1" @if ($activeValue === '1') selected @endif>Aktif, tampil di katalog</option>
        <option value="0" @if ($activeValue === '0') selected @endif>Nonaktif, sembunyikan</option>
    </select>
</div>
<button class="btn btn-primary">Simpan</button> <a class="btn btn-outline-secondary" href="{{ route('admin.kerawang.products.index') }}">Batal</a>
</form></div></div></div>
@endsection
